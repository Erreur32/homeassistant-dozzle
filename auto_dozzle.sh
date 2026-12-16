#!/bin/bash
# auto_dozzle.sh : mise a jour automatique du binaire Dozzle upstream (patch et mineure).
#
# Usage : ./auto_dozzle.sh [--dry-run]
#   Lance par cron sur Dev (via cron-quiet.sh). Si tous les controles passent,
#   appelle ./update_version.sh --dozzle (app +1, CHANGELOG, commit, tag, push).
#
# Controles, dans l'ordre :
#   1. depot propre, sur main, a jour avec origin
#   2. nouvelle release Dozzle, pas une preversion, publiee depuis au moins MIN_AGE_HOURS
#   3. meme version majeure (v11.x -> v11.y) ; sinon alerte seulement
#   4. notes de version sans "breaking" ni "deprecat" ; sinon alerte seulement
#   5. image amir20/dozzle:<tag> publiee pour amd64 et arm64
#   6. docker build local de dozzle/ avec ce tag, et le binaire repond
#
# Alertes : mail a $MAILTO (variable du crontab) pour une release publiee ou bloquee,
#   une seule fois par tag (etat dans ~/.local/state/auto-dozzle). Une erreur technique
#   sort en code 1 : cron-quiet.sh envoie alors le mail.
#
# Variables : MIN_AGE_HOURS (48), MAILTO (celle du crontab, sinon root).
# Test : AUTO_DOZZLE_FAKE_CURRENT=v11.6.2 ./auto_dozzle.sh --dry-run

set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCKERFILE="$REPO_ROOT/dozzle/Dockerfile"
MIN_AGE_HOURS="${MIN_AGE_HOURS:-48}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/auto-dozzle"
DRY_RUN=""
[ "${1:-}" = "--dry-run" ] && DRY_RUN="1"

log() { echo "[$(date '+%F %T')] $*"; }
fail() { log "ERROR: $*"; exit 1; }

# Mail une seule fois par (sujet, tag) pour ne pas relancer chaque jour la meme alerte.
notify() {
  local key="$1" subject="$2" body="$3"
  if [ -n "$DRY_RUN" ]; then
    log "(dry-run) mail : $subject"
    return 0
  fi
  mkdir -p "$STATE_DIR"
  if [ -f "$STATE_DIR/$key" ]; then
    log "alerte deja envoyee ($key)"
    return 0
  fi
  printf '%s\n' "$body" | mail -s "[HA_dozzle] $subject" "${MAILTO:-root}" && touch "$STATE_DIR/$key"
}

exec 9>"/tmp/auto-dozzle.lock"
flock -n 9 || { log "deja en cours, sortie"; exit 0; }

cd "$REPO_ROOT" || fail "dossier introuvable : $REPO_ROOT"
for cmd in git gh jq docker; do
  command -v "$cmd" >/dev/null 2>&1 || fail "commande manquante : $cmd"
done

# ── 1. Depot ────────────────────────────────────────────────────────────────
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { log "pas sur main, rien a faire"; exit 0; }
if [ -n "$(git status --porcelain)" ]; then
  [ -n "$DRY_RUN" ] || { log "depot non propre (travail en cours ?), rien a faire"; exit 0; }
  log "(dry-run) depot non propre, on continue quand meme"
fi
git fetch -q origin main || fail "git fetch impossible"
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
  git merge-base --is-ancestor HEAD origin/main || { log "main local diverge d'origin, rien a faire"; exit 0; }
  [ -n "$DRY_RUN" ] || git merge -q --ff-only origin/main || fail "fast-forward impossible"
fi

# ── 2. Release ──────────────────────────────────────────────────────────────
CURRENT=$(grep -E '^ARG DOZZLE_VERSION=' "$DOCKERFILE" | head -1 | cut -d= -f2)
# Test seulement : simuler une version installee plus ancienne (dry-run obligatoire)
if [ -n "${AUTO_DOZZLE_FAKE_CURRENT:-}" ]; then
  [ -n "$DRY_RUN" ] || fail "AUTO_DOZZLE_FAKE_CURRENT exige --dry-run"
  CURRENT="$AUTO_DOZZLE_FAKE_CURRENT"
fi
[ -n "$CURRENT" ] || fail "ARG DOZZLE_VERSION introuvable dans le Dockerfile"
REL=$(gh api repos/amir20/dozzle/releases/latest 2>/dev/null) || fail "gh api : releases/latest"
LATEST=$(jq -r '.tag_name' <<<"$REL")
PRERELEASE=$(jq -r '.prerelease' <<<"$REL")
PUBLISHED=$(jq -r '.published_at' <<<"$REL")
BODY=$(jq -r '.body // ""' <<<"$REL")
URL=$(jq -r '.html_url' <<<"$REL")

if [ "$LATEST" = "$CURRENT" ]; then
  log "Dozzle $CURRENT a jour"
  exit 0
fi
[ "$PRERELEASE" = "true" ] && { log "$LATEST est une preversion, ignoree"; exit 0; }
# Jamais de retour en arriere
if [ "$(printf '%s\n%s\n' "${CURRENT#v}" "${LATEST#v}" | sort -V | tail -1)" != "${LATEST#v}" ]; then
  log "$LATEST plus ancien que $CURRENT, ignore"
  exit 0
fi
AGE_H=$(( ($(date +%s) - $(date -d "$PUBLISHED" +%s)) / 3600 ))
if [ "$AGE_H" -lt "$MIN_AGE_HOURS" ]; then
  log "$LATEST publiee il y a ${AGE_H} h (< ${MIN_AGE_HOURS} h), on attend"
  exit 0
fi
log "candidat : $CURRENT -> $LATEST (publiee il y a ${AGE_H} h)"

# ── 3. Majeure ──────────────────────────────────────────────────────────────
MAJ_CUR=$(cut -d. -f1 <<<"${CURRENT#v}")
MAJ_NEW=$(cut -d. -f1 <<<"${LATEST#v}")
if [ "$MAJ_CUR" != "$MAJ_NEW" ]; then
  log "version majeure ($CURRENT -> $LATEST) : pas de MAJ auto"
  notify "major-$LATEST" "Dozzle $LATEST (majeure) disponible, MAJ manuelle" \
    "Dozzle $CURRENT -> $LATEST : changement de version majeure, rien n'a ete publie.
Notes : $URL
MAJ a la main : cd $REPO_ROOT && ./update_version.sh --dozzle"
  exit 0
fi

# ── 4. Notes de version ─────────────────────────────────────────────────────
HITS=$(grep -inE 'breaking|deprecat' <<<"$BODY" | head -10 || true)
if [ -n "$HITS" ]; then
  log "notes de version suspectes : pas de MAJ auto"
  notify "breaking-$LATEST" "Dozzle $LATEST : changement cassant possible, MAJ manuelle" \
    "Dozzle $CURRENT -> $LATEST : les notes contiennent :
$HITS

Notes : $URL
Si c'est sans risque : cd $REPO_ROOT && ./update_version.sh --dozzle"
  exit 0
fi

# ── 5. Image upstream multi-arch ────────────────────────────────────────────
MANIFEST=$(docker manifest inspect "amir20/dozzle:$LATEST" 2>/dev/null) || {
  log "image amir20/dozzle:$LATEST pas encore publiee, on attend"
  exit 0
}
for arch in amd64 arm64; do
  jq -e --arg a "$arch" '.manifests[]? | select(.platform.architecture == $a)' <<<"$MANIFEST" >/dev/null || {
    log "image amir20/dozzle:$LATEST sans $arch, on attend"
    exit 0
  }
done

# ── 6. Build local ──────────────────────────────────────────────────────────
IMG="local/ha-dozzle-autotest:$LATEST"
log "docker build de dozzle/ avec $LATEST"
if ! BUILD_OUT=$(docker build -q --pull --build-arg "DOZZLE_VERSION=$LATEST" -t "$IMG" "$REPO_ROOT/dozzle" 2>&1); then
  log "$BUILD_OUT"
  notify "build-$LATEST" "Dozzle $LATEST : build local en echec, rien publie" \
    "docker build de dozzle/ avec $LATEST a echoue :
$(tail -20 <<<"$BUILD_OUT")"
  fail "build local en echec"
fi
BIN_OUT=$(docker run --rm --entrypoint /usr/local/bin/dozzle "$IMG" --version 2>&1) || {
  docker rmi -f "$IMG" >/dev/null 2>&1
  fail "le binaire dozzle ne demarre pas : $BIN_OUT"
}
docker rmi -f "$IMG" >/dev/null 2>&1
log "build OK, dozzle --version : $BIN_OUT"

# ── Publication ─────────────────────────────────────────────────────────────
if [ -n "$DRY_RUN" ]; then
  log "(dry-run) tous les controles passent : ./update_version.sh --dozzle serait lance"
  exit 0
fi
OUT=$(DOZZLE_TARGET_VERSION="$LATEST" "$REPO_ROOT/update_version.sh" --dozzle 2>&1)
RC=$?
OUT=$(sed 's/\x1b\[[0-9;]*m//g' <<<"$OUT")
echo "$OUT"
[ "$RC" = 0 ] || fail "update_version.sh --dozzle a echoue (code $RC)"
APP=$(grep -E '^version:' "$REPO_ROOT/dozzle/config.yaml" | cut -d'"' -f2)
notify "published-$LATEST" "v$APP publiee (Dozzle $LATEST)" \
  "Dozzle $CURRENT -> $LATEST, app v$APP : commit, tag et push faits.
Notes Dozzle : $URL
CHANGELOG auto a relire : dozzle/CHANGELOG.md
Builder : https://github.com/Erreur32/homeassistant-dozzle/actions"
log "publie : v$APP"
