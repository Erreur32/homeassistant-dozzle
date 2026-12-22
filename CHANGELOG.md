# Changelog

All notable changes to this repository ([homeassistant-dozzle](https://github.com/Erreur32/homeassistant-dozzle)) are documented here. Older **0.2.x** packaging lines are not carried over.

A copy also lives at the repository root: [`CHANGELOG.md`](../CHANGELOG.md).

---

## 0.3.33 - 2026-12-22

- **Dozzle binary:** upgraded from `v11.6.3` → `v11.6.4` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.6.4), a relire/nettoyer -->
  - **Features:**
    - **i18n**: Add Swedish (sv) translation
  - **Bug Fixes:**
    - Add aliases for more services
    - Skip free-space readings for file and socket mounts
    - **agent**:
      - Resend notification config when an agent reconnects
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update dependency strip-ansi to v8
      - Update all non-major dependencies
    - **docker**:
      - Connect extra container networks after ContainerCreate
    - **histogram**:
      - Count PANIC and spaced JSON levels as errors
    - **logs**:
      - Skip extra spaces before logfmt keys
      - Separate logfmt fields on tabs outside quoted values
    - **releases**:
      - Time out the GitHub releases request
    - **ui**:
      - Pick the relative time unit before rounding

---

## 0.3.32 - 2026-12-16

- **No functional change:** same Dozzle binary as 0.3.31 (`v11.6.3`). This release was published by mistake while testing the new automatic update script.
- **Tooling:** `auto_dozzle.sh` now bumps upstream Dozzle patch/minor releases automatically after checks (major version, breaking notes, 48 h age, multi-arch image, local build); `update_version.sh` queries GitHub through `gh api`.

---

## 0.3.31 - 2026-12-14

- **Dozzle binary:** upgraded from `v11.6.2` → `v11.6.3` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.6.3), a relire/nettoyer -->
  - **Features:**
    - **icons**:
      - Add icons for sftpgo
      - Add icons for more services
    - **ui**:
      - Squircle corners everywhere
    - **updates**:
      - Wait for slow healthchecks during updates
  - **Bug Fixes:**
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **notifications**:
      - Copy event attributes before adding healthStatus
    - **setup**:
      - Detect Podman and Kubernetes containers when checking /data persistence

---

## 0.3.30 - 2026-12-11

- **Dozzle binary:** upgraded from `v11.6.1` → `v11.6.2` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.6.2), a relire/nettoyer -->
  - **Features:**
    - **auth**:
      - Action_filters to limit where a user&#39;s actions apply
    - **cloud**:
      - Let the Cloud chat change and delete alert rules
      - Show a Hosts meter when Dozzle Cloud caps covered hosts
    - **nav**:
      - Show stopped containers toggle in the Services menu
    - **show**:
      - Support hostname in /show
    - **ui**:
      - Confirm before stopping or restarting a single container
  - **Bug Fixes:**
    - **cloud**:
      - A hub no longer streams its agents&#39; logs and stats to Dozzle Cloud
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies

---

## 0.3.29 - 2026-12-05

- **Dozzle binary:** upgraded from `v11.6.0` → `v11.6.1` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.6.1), a relire/nettoyer -->
  - **Features:**
    - Log which user ran a container action
    - Hide hosts a filtered user has no containers on
    - **auth**:
      - Cleanup role to gate host clean up separately from actions
    - **i18n**:
      - Add Arabic translation
      - Right-to-left layout for Arabic
      - Add Persian (Farsi) translation, center wordmark under RTL
    - **nav**:
      - Pin hosts and host groups
    - **web**:
      - Allow the no-auth shell on .ts.net and listed hosts
  - **Bug Fixes:**
    - Include host names in log ZIPs for containers with the same name
    - Send cloud metrics for containers removed within one stats window
    - **cloud**:
      - Removed and stopped containers read like live ones
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **nav**:
      - Keep container pins across redeploys
    - **notifications**:
      - Normalize CPU in the metric alert preview
    - **profile**:
      - Persist collapsed host groups
    - **ui**:
      - Keep surrounding whitespace in Find similar for JSON fields
      - Load older logs on a filtered view of a quiet container
      - Use one icon per action across the app
    - **web**:
      - Follow-ups to filtered-user hosts

---

## 0.3.28 - 2026-12-03

- **Dozzle binary:** upgraded from `v11.5.0` → `v11.6.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.6.0), a relire/nettoyer -->
  - **Highlights:**
    - *Removed containers keep their logs.** A removed container now stays in the sidebar for 24 hours (with Show all containers on), with how it ended: exit code or out of memory. With Dozzle Cloud linked, opening it shows its logs read-only at the same URL it had, with download, copy and older pages as you scroll up. It survives a Dozzle restart, and redeploys don't leave ghost rows.
    - *Dozzle Cloud for iPhone is in public beta.** No waitlist anymore. Open https://cloud.dozzle.dev/ios on your iPhone to install it from TestFlight. Push alerts with Restart and Mute on them, live logs, findings, updates with roll back, and Ask Dozzle Cloud.
    - *Readable log lines.** Settings > Logs has two new options, both off by default: a Readable line style that leads JSON lines with their message and shows requests as `POST /api/orders 201 35ms`, and folding of repeated lines into one row with ×N.
    - Also: filter the sidebar, scale a Swarm service from its merged view, one icon rail on desktop, OIDC goes straight to the provider, Hindi.
    - Full write-up: https://dozzle.dev/guide/whats-new
  - **Upgrading:**
    - Without an auth provider, the shell only answers on an IP, `localhost`, a single-label name or a local TLD (`.local`, `.lan`, `.home.arpa`, `.internal`). A no-auth install behind a public domain needs Dozzle's own auth to get the shell back.
    - Scripts that `curl -X POST` an action route need `-H 'Content-Type: application/json'` now, or they get 415.
    - OIDC skips the login page. `/login?direct=1` still reaches it.
    - With `--base`, pprof moves to `<base>/debug/pprof`.
    - --
  - **Features:**
    - Readable line style and folding repeated lines
    - **auth**:
      - Skip the login page under oidc and go straight to the provider
    - **cloud**:
      - Draw network and host usage in the chat pane
      - Send a persisted install id to Dozzle Cloud
      - Open a removed container&#39;s logs from Dozzle Cloud
    - **i18n**:
      - Add Hindi translation
    - **icons**:
      - Fix dark/light variants
      - Alias getarcaneapp to the arcane icon
      - Add more distro icons
      - Yet another batch of icons
      - Add icon for rutorrent
    - **logparse**:
      - Map Monolog numeric levels
    - **nav**:
      - Filter the sidebar list
    - **swarm**:
      - Scale a replicated service from its merged view
    - **ui**:
      - Make the right rail the app&#39;s icon nav on desktop
  - **Bug Fixes:**
    - Drop removed Podman containers and follow a container after an update
    - Respect &quot;Show stopped containers&quot; setting in Swarm stacks, services and groups
    - Keep stats, listings and notification sends bounded under load
    - **agent**:
      - Reopen agent streams after they drop, stop stale stats streams
    - **cloud**:
      - Put the time on the chat&#39;s cpu and memory charts
      - Redial agents and swarm peers when cloud settings change
      - Clear in the assistant pane starts a new thread in Dozzle Cloud
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **i18n**:
      - Add missing setup cloud keys and drop stale updates-* keys
    - **icons**:
      - Make container icon decorative so it doesn&#39;t change link names
    - **imagecheck**:
      - Run the shared digest lookup detached from the first caller
    - **logs**:
      - Keep the reader&#39;s place and keep loading older lines
      - Keep the reader&#39;s place when folding redraws the top row
      - Stop loading older lines forever when repeats are folded
    - **notifications**:
      - Stop config saves from losing rules and webhooks
      - Keep a webhook that fails validation instead of dropping it
      - Block every NAT64 well-known prefix length in the webhook guard
    - **security**:
      - Block IPv4-translated and ISATAP addresses in webhook SSRF guard
    - **swarm**:
      - Drop peers that left the service and stop them starving remote agents
      - Don&#39;t exit when the tasks.&lt;service&gt; lookup fails
    - **ui**:
      - Keep settings refs live across tabs, fix cloud search highlight escaping
      - Keep hover menus open after a tap on touchscreens
      - Show Ctrl instead of ⌘ off a Mac in every shortcut hint
    - **update**:
      - Keep the SELinux level when Podman recreates a container
      - Keep a Podman --cpus limit and refuse containers in a pod
    - **web**:
      - Http hardening (JSON-only writes, self-update filter, pprof auth, login timing)
      - Require JSON on body-less write routes
      - Refuse the shell on a hostname when there is no login
      - Record the setup window so a restart cannot reopen it

---

## 0.3.27 - 2026-11-28

- **Dozzle binary:** upgraded from `v11.4.3` → `v11.5.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.5.0), a relire/nettoyer -->
  - **Features:**
    - **cloud**:
      - Draw the assistant&#39;s pictures in the chat pane
      - Resume log streaming where Cloud&#39;s stored lines end after a reconnect
      - Show every chat progress step in the viewer&#39;s language
      - Draw a container&#39;s CPU over time in the chat pane
      - Read per-host metrics back from Cloud
      - Open the cloud panels in the drawer
      - Ask Dozzle from every page
      - Every host&#39;s history in the metrics tab
      - Findings API for the containers on screen
      - The rail is the drawer&#39;s edge, with findings, alert history and the account in it
      - The alerts panel as one timeline with a frequency chart
      - Show deploys in the alerts timeline, outside ones included
    - **i18n**:
      - Add Japanese translation
    - **icons**:
      - Add icons for arcane
    - **updates**:
      - Neutral look for updates Dozzle Cloud does not judge
  - **Bug Fixes:**
    - **cloud**:
      - Keep the chat composer focused after an answer
      - Don&#39;t draw a CPU picture that came without its series
      - Review fixes since v11.4.3
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **swarm**:
      - Don&#39;t start or restart a swarm task container
    - **ui**:
      - Layout fixes for the iPhone Duo and other narrow desktops
      - Show the host in the container dropdown when names collide
    - **update**:
      - Keep a pinned MAC beside a static IP when recreating
      - Drop Podman&#39;s zero memory swappiness when recreating a container
    - **updates**:
      - Keep the host name on rows while an update runs

---

## 0.3.26 - 2026-11-17

- **Dozzle binary:** upgraded from `v11.4.0` → `v11.4.3` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.4.3), a relire/nettoyer -->
  - **Features:**
    - **agent**:
      - Let an agent refuse actions and shell
    - **cloud**:
      - Mark deploys and alerts on the metrics timeline
      - Click a metrics bar or deploy to open the logs at that moment
      - Metrics panel draws memory against its limit, with averages and window ends
    - **icons**:
      - Add Music Assistant icon
    - **notifications**:
      - Let an alert rule send immediately through Dozzle Cloud
      - Make the image update check interval configurable
      - Show send immediately on the alert card
      - Add cooldowns to log alerts
    - **remote-hosts**:
      - Keep retrying remote hosts that were unreachable at startup
  - **Bug Fixes:**
    - **agent**:
      - Keep retrying agents that were unreachable at startup
    - **auth**:
      - Keep users with a filter out of setup
    - **cloud**:
      - Welcome modal says first findings arrive within minutes
      - Metrics peak reads the highest sample, plus network and disk
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **notifications**:
      - Tidy the send-immediately cooldown and log save timing
      - Open on the alerts tab by default
    - **swarm**:
      - Keep retrying configured agents that were unreachable at startup

---

## 0.3.25 - 2026-11-04

- **Fix (release script):** `update_version.sh` no longer stacks every previous release message in `commit-message.txt`. Old `release: v...` blocks are dropped before the new header is added; notes written above them are kept.
- **Docs:** 0.3.24 changelog entry rewritten.

---

## 0.3.24 - 2026-11-01

- **Dozzle binary:** upgraded from `v11.3.4` to `v11.4.0` (upstream release).
  - **Image updates:** shows the current and new version, links to the release notes before updating, and the `dev.dozzle.update=check` label checks without updating. New `update_available` alert event and a new `update` role to restrict who can update images.
  - **Fixes:** Asterisk log levels are now read, notification drawer closes on the first Discard click, ring buffer snapshot fixes, MCP logging improvements, more icons, dependency updates.

---

## 0.3.23 - 2026-10-22

- **Feature (sidebar icon):** new `sidebar_panel` option (`auto` | `show` | `hide`, default `auto`). In `auto`, the Dozzle icon is removed from the HA sidebar in agent-only mode (no UI behind it) and restored when the master UI is enabled again, only if the app hid it itself (a manual "Show in sidebar" choice is never overridden). `show` / `hide` force the state on every start. Uses the Supervisor API through `bashio::app.ingress_panel`; a failure only logs a warning.
- **Docs:** option documented in EN/FR translations, DOCS.md and README.md.

## 0.3.22 - 2026-10-21

- **Fix (agent-only mode):** the Supervisor watchdog probes `:8080/`, but nginx was not started when `enable_master` is `false`, so the check failed forever and the app was restarted every ~4 minutes (`Watchdog found a problem with ... application!`). nginx now serves a static `200` health stub on `:8080` in agent-only mode (no UI behind it).
- **Fix:** startup banner showed `Dozzle binary: unknown`; the global `ARG DOZZLE_VERSION` is now re-declared in the final build stage so `HA_DOZZLE_BIN_VERSION` is set.
- **Chore:** `bashio::addon.ingress_entry` replaced by `bashio::app.ingress_entry` (removes the deprecation warning at startup).
- **Docs:** agent-only descriptions (EN/FR options, DOCS.md) updated for the watchdog stub.

## 0.3.21 - 2026-10-13

- **Dozzle binary:** upgraded from `v11.3.0` → `v11.3.2` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.3.2), a relire/nettoyer -->
  - **Features:**
    - Flat, modern Dozzle logo and mobile bar polish
    - **analytics**:
      - Label the SQL chart so the histogram reads on its own
      - Query logs across older containers with the same name
    - **containers**:
      - Align mobile container rows
      - Network column, drop status column, hide host on single host
      - Show the image under the container name in the table
    - **hosts**:
      - Reclaim space from the reclaimable popover
    - **icons**:
      - Add icons for OpenObserve, Browserless, NetAlertX, Pastatool, Fluent Bit, NUT
    - **inspect**:
      - Lay out the overview as a fact grid
    - **logs**:
      - Move streams and levels into the time chip, actions behind ⋮
      - Single-letter shortcuts for the log view menus
      - Copy from merged views, one endpoint for copy and download
      - Restart, stop and start every container in a merged view
      - SQL analytics in merged views, loaded in one request
      - Merge containers across hosts, one stream endpoint
      - Load older lines for a merged view in one request
      - Send container log requests as POST
    - **search**:
      - Merge a container into the stream from the command palette
  - **Bug Fixes:**
    - **chat**:
      - Send grouped log lines to the assistant as text, not HTML
    - **config**:
      - Save dozzle.yml when it is a single-file bind mount
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **docker**:
      - Start stats for containers started while the event stream was down
    - **host**:
      - Measure Docker&#39;s disk via /etc/hostname, not /data
    - **logs**:
      - Bugs from the v11.3.1 review
      - Earlier mid-line level wins, upper-case LOG/PANIC; icons for coolify, beszel, nextcloud aio
    - **pinned**:
      - Don&#39;t show a container twice
    - **search**:
      - Keep the palette footer hints on one line
    - **swarm**:
      - Cancel agent host lookup timeout right away
  - **Performance:**
    - **logs**: Copy an unfiltered log from the raw stream
    - **search**: Read older logs once instead of in doubling windows

---

## 0.3.20 - 2026-10-08

- **Dozzle binary:** upgraded from `v11.2.0` → `v11.3.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.3.0), a relire/nettoyer -->
  - **Features:**
    - **cloud**:
      - Check_image_updates tool, sharing one fleet check
      - ContainerUpdate and ImageSnapshot pushes in cloud.proto
    - **containers**:
      - Show writable-layer disk size per container
      - Add Docker volume sizes to the Disk column
    - **hosts**:
      - Show reclaimable space on the host card
    - **settings**:
      - Split settings into pages, and every setup step in Settings
    - **updates**:
      - Safe updates with rollback, auto-update modes, and reporting to Dozzle Cloud
  - **Bug Fixes:**
    - **cloud**:
      - Require a one-time state on the cloud link callback
      - Only ask error memory about printed log lines
    - **deps**:
      - Update all non-major dependencies
    - **logs**:
      - Detect Fail2ban log levels correctly
    - **settings**:
      - DOZZLE_UPDATE_CONTAINERS, and read-only server settings that read as text
    - **updates**:
      - Reliable update records and rollbacks, trim post-11.2 code

---

## 0.3.19 - 2026-10-03

- **Dozzle binary:** upgraded from `v11.1.3` → `v11.2.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.2.0), a relire/nettoyer -->
  - **Features:**
    - **cloud**:
      - Add GetPatternContext RPC for error memory
      - Show the assistant&#39;s progress as a step trail
      - Retro_scan, cancellable tool calls, and container run facts
      - Mark error lines that are new for their container
      - Open where a new error started from its memory chip
    - **host**:
      - Host metrics on the host card (load, disk, uptime)
      - Watch extra drives and color load against core count
      - Host metrics for agents
    - **hosts**:
      - Disk meter and host footer on mobile
    - **icons**:
      - Add icons for rallly
    - **k8s**:
      - Rollout restart for deployments, statefulsets and daemonsets
      - Check for newer images in kubernetes mode
      - Honor dev.dozzle.name and dev.dozzle.group on pods
    - **logs**:
      - Filter a container&#39;s logs by time range
    - **mobile**:
      - Native-feeling shell with a floating tab bar
  - **Bug Fixes:**
    - Keep the login page out of history after signing in
    - Drop health once a container stops
    - **deps**:
      - Update all non-major dependencies
    - **k8s**:
      - Hide the update action in kubernetes mode
      - Rollout restart for workloads under a custom resource
    - **logs**:
      - Don&#39;t label a stopped container&#39;s view as live
      - Hide the stream bar for a stopped container
      - Stop treating stopped containers as live everywhere
      - Keep multi-container views alive and stop offering actions that fail
    - **mobile**:
      - Stack toasts above the floating tab bar
    - **store**:
      - Keep open views mounted when the events stream reconnects
    - **ui**:
      - Don&#39;t redirect away from a container opened while already stopped
    - **update**:
      - Recreate containers that share the updated container&#39;s network
    - **updates**:
      - Skip exited swarm tasks in update checks

---

## 0.3.18 - 2026-10-02

- **Dozzle binary:** upgraded from `v11.1.1` → `v11.1.3` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.1.3), a relire/nettoyer -->
  - **Features:**
    - Add docling icon
    - Add dockhand icon
    - Update many containers at once, and auto-update labelled containers
    - **analytics**:
      - Report setup facts on every beacon and a daily usage beacon
    - **cloud**:
      - Count chat opens in the usage beacon
    - **hosts**:
      - Add agents from the UI, with an optional private certificate
    - **icons**:
      - Add icons for Moodle, Anubis, RainLoop, Postfix, phpMyAdmin, Metabase, Matomo and LiteSpeed
    - **logs**:
      - Chart numeric JSON fields in SQL Analytics
      - Chart numeric results in SQL Analytics as a histogram
      - Serve DuckDB from Dozzle instead of jsDelivr
  - **Bug Fixes:**
    - Bugs, perf and cleanups since v11.1.2
    - Second review pass since v11.1.2
    - Update keeps new image defaults, and smoke test fixes
    - Detect the level in Serilog&#39;s bracketed &quot;[timestamp LVL]&quot; header
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **hosts**:
      - Total host card CPU against the host&#39;s cores
    - **icons**:
      - Swap 49KB docling svg for 64px webp
    - **logs**:
      - Keep the view when the log stream reconnects

---

## 0.3.17 - 2026-09-24

- **Dozzle binary:** upgraded from `v11.0.1` → `v11.1.1` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.1.1), a relire/nettoyer -->
  - **Features:**
    - Add &#39;fail&#39; level to level_guesser.go
    - **auth**:
      - Add DOZZLE_AUTH_OIDC_SCOPES to request extra OIDC scopes
    - **charts**:
      - Read out the hovered bar on host and container stat charts
    - **icons**:
      - Add icons for social services, i2p
      - Add icons for kuvasz
      - Add icons for mediawiki, tor, asf
      - Add icons for flipt
      - Accept a data URI in dev.dozzle.icon
    - **logs**:
      - Parse text-prefixed JSON log lines
    - **pwa**:
      - Show something when a launch cannot reach the server
    - **show**:
      - Support multiple names in /show
    - **ui**:
      - Settings page on daisyUI, not-found redesign, history-mode nav
  - **Bug Fixes:**
    - **auth**:
      - Stop an expired session leaving the app on a black page
    - **charts**:
      - Follow-ups from the hover readout review
      - Stop the svg sizing the cell it is measured from
    - **cloud**:
      - Re-establish the connection on any paid plan, not just Pro
      - Fetch the alert history once per page
    - **container**:
      - Harden container store, fix closed-channel panic and stats collector leak
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update vueuse monorepo to v15
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **events**:
      - Discard a stale host refresh that finished after a newer one
      - Read Podman&#39;s health status off the wire
    - **k8s**:
      - Keep finished jobs listed and drop duplicate ReplicaSets
      - Harden kubernetes mode and remove panics
      - Alert on CronJob pods and show finished Job logs
    - **logs**:
      - Keep an opening burst that overflows maxLogs
    - **notification**:
      - Alert on logs from short-lived containers
    - **pwa**:
      - Stop iOS blurring the top of the installed app
    - **settings**:
      - Only highlight the active section in the settings nav
      - Report setup state, and show auto-update in About
      - Offer the update the tag would actually bring
    - **store**:
      - Drop containers a host no longer lists
    - **ui**:
      - Stop network and disk rates shifting left and right
      - Narrow the IO card back down
  - **Performance:**
    - **charts**: Draw a chart as one path instead of a div per bar
    - **cloud**: Stop the page fetching config it was already given
    - **nav**: Mount nav popup contents on first open
    - **stats**: Keep the stats window out of deep reactivity

---

## 0.3.16 - 2026-09-12

- **Dozzle binary:** upgraded from `v10.10.0` → `v11.0.1` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v11.0.1), a relire/nettoyer -->
  - **Features:**
    - Add rustfs icon
    - **dev**: Let several worktrees run the dev server at once
    - **icons**: Add icons for more services
  - **Bug Fixes:**
    - **auth**:
      - Reject sha256 hashes at startup
    - **cloud**:
      - Stop long alert headlines spilling out of the popover
      - Scope the rail&#39;s alert dot, and forget alerts when unlinked
    - **deps**:
      - Update all non-major dependencies
    - **events**:
      - Stop a dead SSE client from wedging container events
    - **hosts**:
      - Reconcile agent ids when the events stream connects
    - **podman**:
      - Derive a stable host id instead of trusting /info
    - **ui**:
      - Redesign the log search surfaces
      - Make copy work over http, and say so when it cannot
      - Give host cards one shape regardless of hostname
      - Keep the stream up while a regex is half typed
      - Move log severity off the row and onto the rail
      - Keep toasts clear of the rail, hide the activity tab until cloud is linked
    - **web**:
      - Remove data race on the releases cache

---

## 0.3.15 - 2026-09-09

- **Dozzle binary:** upgraded from `v10.8.0` → `v10.10.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.10.0), a relire/nettoyer -->
  - **Features:**
    - **icons**:
      - Bundle rspamd app icon
      - Bundle powerdns app icon
      - Add icons for more services
      - Bundle web framework app icons
    - **logs**:
      - Add download JSON button to log details
    - **notifications**:
      - Rebuild the alert and destination workflows
    - **ui**:
      - Dev.dozzle.url label to link a container to its own web UI
      - Suggest dev.dozzle.url from traefik router labels
      - Pro badge, icon button animations, splitpanes nav fixes
      - Show link hint on the dashboard too
      - Make the same-name container dropdown readable
  - **Bug Fixes:**
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **docker**:
      - Skip pnpm version switch during offline install
    - **events**:
      - Stop containers from getting stuck after a restart
    - **notifications**:
      - Polish the alert and destination cards
    - **ui**:
      - Stop truncating container names that fit
      - Unwrap the link hint popover and unify the mono font
      - Tint the notification bell with the log level
      - Stop the alert form from jumping while previews load
    - **web**:
      - Link every stylesheet the entry chunk depends on
  - **Performance:**
    - Cut first-load cost and precompress assets at build time
    - **ui**:
      - Prefetch route chunks once the app is idle
      - Stop refetching dispatchers per alert card
      - Stop duplicating the cloud config and status requests

---

## 0.3.14 - 2026-08-31

- **Dozzle binary:** upgraded from `v10.7.5` → `v10.8.0` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.8.0), a relire/nettoyer -->
  - **Features:**
    - **ui**:
      - Move status icon next to container name
      - Show stopped containers on dashboard
      - Single status icon in sidebar container list
      - Rebuild cloud welcome modal around the daily scan
  - **Bug Fixes:**
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies

---

## 0.3.13 - 2026-08-30

- **Dozzle binary:** upgraded from `v10.7.1` → `v10.7.5` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.7.5), a relire/nettoyer -->
  - **Breaking Changes:**
    - **security**: Scope cloud search, alerts and debug to user labels, add notifications role
  - **Features:**
    - **auth**: Support excluding roles with ^ prefix
    - **ui**: Show health status in container table
  - **Bug Fixes:**
    - **cloud**:
      - Gate cloud endpoints behind a new cloud role
    - **deps**:
      - Update all non-major dependencies
      - Update module github.com/yuin/goldmark to v2
    - **security**:
      - Apply user label filter to notification preview
    - **ui**:
      - Prevent mobile search from jumping

---

## 0.3.12 - 2026-08-15

- **Fix:** mount the Home Assistant SSL directory (read-only) so the `agent_cert`/`agent_key` options can actually find the certificate files. Thanks to [@maxexcloo](https://github.com/maxexcloo) ([#5](https://github.com/Erreur32/homeassistant-dozzle/pull/5)).
- **Dozzle binary:** upgraded from `v10.6.13` → `v10.7.1` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.7.1), a relire/nettoyer -->
  - **Bug Fixes:**
    - Stop alpine build from overwriting the latest tag

---

## 0.3.11 - 2026-07-28

- **Dozzle binary:** upgraded from `v10.6.6` → `v10.6.13` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.6.13), a relire/nettoyer -->
  - **Bug Fixes:**
    - Revert sidebar collapse animation from #4862
    - **deps**: Update all non-major dependencies

---

## 0.3.10 - 2026-06-18

- **Dozzle binary:** upgraded from `v10.6.5` → `v10.6.6` (upstream release).
  <!-- auto-genere depuis les notes de release GitHub (v10.6.6), a relire/nettoyer -->
  - **Bug Fixes:**
    - **deps**:
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
      - Update all non-major dependencies
    - **notifications**:
      - Match health_status event alerts
    - **ui**:
      - Null in JSON array crashes ComplexLogItem
      - Highlighted URLs staying clickable

---

## 0.3.9 - 2026-06-14

- **Dozzle binary:** upgraded from `v10.6.2` → `v10.6.5` (upstream releases v10.6.3, v10.6.4, v10.6.5).
  - **Features:**
    - Search progress and completion indicator
  - **Bug Fixes:**
    - Add font-src to CSP headers
    - Live log view stalls on busy containers with rotated logs
    - Expand grouped log lines when copying to clipboard
    - Rank log level guesses by confidence
    - Strip control bytes when copying logs to clipboard
    - Normalize CPU by core count in metric alerts
    - Prevent alert card header overflow on mobile
  - **Cloud:**
    - Resolve read-only container tools in one shot (no extra LLM round-trip)
    - Default exit alert ignores graceful shutdowns (143/137)
  - **Dependencies:** routine non-major dependency updates

---

## 0.3.8 - 2026-05-29

- **Dozzle binary:** upgraded from `v10.6.1` → `v10.6.2` (upstream patch release).
  - **Cloud tools accept name or id:** container-scoped cloud tools now resolve a container by name as well as by id.
  - **Stats charts fix:** per-container stats charts no longer stay stale for a few seconds after switching containers.
  - **Secure JWT cookie:** the auth cookie now sets the `Secure` flag on HTTPS requests.
  - **Mobile container table:** CPU / memory are shown as compact pills on small screens.
  - **Cloud notifications:** the dispatcher backs off on an invalid API key instead of retrying tightly.
  - **Cloud search resiliency:** search timeout raised to 3s and the gRPC deadline mapped to HTTP 504.
  - **Log analytics:** DuckDB MAP inference no longer breaks log analytics; the SQL analytics panel UX is improved.

---

## 0.3.7 - 2026-05-25

- **Dozzle binary:** upgraded from `v10.6.0` → `v10.6.1` (upstream patch release).
  - **Paused container state:** the UI now visually distinguishes paused containers from running / stopped ones. (#4731)
  - **Per-container cloud log filtering:** new `dev.dozzle.cloud.min_level` label lets you filter which log levels a given container forwards to Dozzle Cloud. (#4729)
  - **Level guesser:** recognises Zigbee2MQTT-style log levels (useful for Home Assistant users running the Z2M add-on alongside this one). (#4733)
  - **Misc:** non-major dependency updates.

---

## 0.3.6 - 2026-05-22

- **Dozzle binary:** upgraded from `v10.5.3` → `v10.6.0` (upstream minor release).
  - **OOM / kill event notifications:** Dozzle can now fire alerts when a container is OOM-killed or terminated by the runtime.
  - **Disk I/O stats & volume free-space tracking:** per-container disk I/O metrics and volume usage are exposed in the UI.
  - **New `disk-fill` default rule (`mountUsedPercent`):** ships out of the box to warn when a mounted volume nears full.
  - **Runtime detection:** UI shows a Podman or Docker icon depending on the detected runtime.
  - **Cloud setup redesign:** initial link flow now lets you pick which default signals to enable.
  - **Misc:** clearer error messages on older Docker daemons; search toolbar keeps working when `⌘F` is rebound; dependency / security updates.

---

## 0.3.5 - 2026-05-13

- **Dozzle binary:** upgraded from `v10.5.2` → `v10.5.3` (upstream patch release).
  - **Inverse / exclude filter in log search:** match-by-NOT alongside the existing include filter.
  - **MCP server over Streamable HTTP:** exposed on the existing web server (no extra port).
  - **Notifications:** new "duplicate destination" action; SSE connection-error handling improved.

---

## 0.3.4 - 2026-05-06

- **Dozzle binary:** upgraded from `v10.4.1` → `v10.5.2` (three upstream releases bundled).
  - **v10.5.0:** redesigned settings page; gRPC log streaming to Dozzle Cloud; network stats in container stats; ContainerStore data-race fix; parallelized agent initialization.
  - **v10.5.1:** host-grouping improvements; per-replica cloud connections in Swarm mode.
  - **v10.5.2:** **Cloud Search** (native indexed log search in the UI); SSRF hardening of the webhook dispatcher (blocks `0.0.0.0/8` and broadcast addresses); WebSocket cross-origin upgrades rejected on `attach` / `exec`; Docker event handling fix (cancellable context, proper channel closure).

---

## 0.3.3 - 2026-04-21

- **Dozzle binary:** upgraded from `v10.3.3` → `v10.4.1` (upstream minor + patch).
  - **v10.4.0:** native Docker Compose file deployment from the UI.
  - **v10.4.1:** notification-manager support for Kubernetes cluster services; fix container removal on agents and the queue burst tool-call issue.

---

## 0.3.2 - 2026-04-15

- **Dozzle binary:** upgraded from `v10.3.1` → `v10.3.3` (two upstream patch releases).
  - **v10.3.2:** welcome modal after cloud linking; cloud connection re-established after Pro-plan upgrade; fixed agent healthcheck address-file path; clearer distinction between cloud unavailability and authentication errors.
  - **v10.3.3:** healthcheck validation now passes when only agents are configured (relevant to this add-on's agent-only mode introduced in 0.3.0).

---

## 0.3.0 - 2026-04-13

- **Agent-only mode:** new `enable_master` option (default `true`). Set to `false` with `enable_agent: true` to run only the agent on port 7007 (no web UI, no nginx). Replaces the standalone [dozzle-agent](https://github.com/Erreur32/homeassistant-dozzle-agent) add-on. (#5)
- **Custom TLS certificates:** new `agent_cert` / `agent_key` options. Point to cert/key files in `/ssl/` to restrict agent connections to instances sharing the same key pair. By default, Dozzle uses shared certs embedded in the binary (encrypted but not authenticated). (#5)
- **Docs:** new sections in DOCS.md for agent-only mode, TLS certificate setup, and migration from standalone agent add-on.

---

## 0.2.8 - 2026-04-10

- **Docs: alerts / log filters guide:** added documentation section explaining how the notification system works (dispatcher + rule setup), expression syntax with examples, and case-sensitivity gotchas. (#2)
- **Diagnostic: notification system status at startup:** logs whether `/data/notifications.yml` exists with rule/dispatcher counts. In debug mode, queries the notification API after startup and logs detailed rule state (name, enabled, trigger count, expressions) tagged `[notif-diag]`. (#2)

---

## 0.2.7 - 2026-04-09

- **Fix ingress broken by v0.2.5/v0.2.6:** the WebSocket upgrade headers (`Upgrade`, `Connection $connection_upgrade`) added in v0.2.5 broke the HA Supervisor aiohttp ingress proxy, causing `Cannot write to closing transport` errors on SSE streams and a blank Dozzle panel. Reverted to `Connection ''` (keep-alive without upgrade) which is what Dozzle actually needs - it uses SSE, not WebSocket, for log streaming and alert notifications. The `Accept-Encoding ""` fix for gzip-compressed SSE (#2) is preserved. (#2)

---

## 0.2.6 - 2026-04-09

- **Fix SSE streaming through ingress (alerts, log filters):** strip `Accept-Encoding` in the nginx proxy so Dozzle sends plain-text SSE instead of gzip - the HA Supervisor aiohttp proxy cannot handle gzip-encoded SSE streams. (#2)

---

## 0.2.5 - 2026-04-09

- **WebSocket upgrade headers:** added WebSocket upgrade support to the ingress nginx proxy.

---

## 0.2.4 - 2026-04-09

- **Fix notification/alert persistence:** Dozzle stores data (notifications, webhooks, alerts) using a relative `./data/` path - the working directory was not explicitly set, so data landed outside the persistent `/data` volume and was lost on every restart. Added `cd /` before launch so `./data/` resolves to the Supervisor-managed persistent volume. (#1)

---

## 0.2.3 - 2026-04-08

- **Fix direct access (blank page):** override `DOZZLE_BASE="/"` for the direct-access instance - the global `export DOZZLE_BASE` (ingress token path) was taking priority over the `--base /` CLI flag, causing all asset URLs to embed the ingress prefix on port 8088.
- **Config:** port 8088 now auto-mapped by default (no need to manually enter it in the Network tab).

---

## 0.2.2 - 2026-04-08

- **Icons:** new polygonal Dozzle mascot for `icon.png`, `logo.png` and SVG logo.
- **Docs:** README, DOCS, and addon README now use project SVG logo (`logo.svg`) instead of upstream.

---

## 0.2.1 - 2026-04-08

- **Fix direct access (blank page):** add WebSocket upgrade headers (`Upgrade`, `Connection`) to the direct-access nginx config - Dozzle uses WebSockets for log streaming; without these headers the page loaded but stayed blank because the real-time connection could not be established.
- **Fix direct access startup:** nginx now waits for the direct-access Dozzle instance (`:8082`) to be ready before starting, preventing 502 errors on first load.
- **Icon:** sidebar icon changed from `mdi:text-box-search-outline` to `mdi:docker` (closer to Dozzle's purpose).

---

## 0.2.0 - 2026-04-06

- **New option `enable_direct_access`:** expose Dozzle on port 8088 for direct browser access without the Ingress token prefix. When enabled, a second Dozzle instance starts on `:8082` with `--base /`; nginx serves it on `:8088` without the ingress rewrite. Map port 8088 in the Network tab to use it. Ingress continues to work normally alongside this.
- **Fix direct port (blank page):** root cause documented - the ingress nginx rewrite adds the token prefix, but asset URLs in the HTML already contain the token, so subsequent requests double-prefix and return 404. The new separate-port architecture avoids this entirely.
- **New port `8088/tcp`:** added to manifest and translations (fr/en).

---

## 0.1.9 - 2026-04-06

- **Fix nginx:** restore `user root;` - reverts 0.1.7/0.1.8 attempts; `initgroups(root, 0) failed` is a harmless cosmetic log line (nginx is already root, no privilege drop occurs); the `chown()` fatal error only happens without `user root;`.

---

## 0.1.8 - 2026-04-05

- **Docs:** badges (stars, issues) added to the add-on info page.
- **Cleanup:** replace all em dashes in all project files and scripts.

---

## 0.1.7 - 2026-04-06

- **Fix nginx:** remove `user root;` directive - `initgroups()` is blocked in the HA sandbox; the container already runs as root so the directive is unnecessary.
- **Fix log warning:** rename `DOZZLE_VERSION` env var to `HA_DOZZLE_BIN_VERSION` - Dozzle treats any `DOZZLE_*` env var as its own config and logged a warning.

---

## 0.1.6 - 2026-04-06

- **Restore `agent_hostname`** option (removed by mistake in 0.1.5) - sets the display name for the built-in agent as seen by remote Dozzle UIs.

---

## 0.1.5 - 2026-04-06

- **Fix Ingress (blank page):** use Dozzle's native `--base` flag with the full ingress token path instead of nginx `sub_filter`. Dozzle rewrites all asset and API URLs to include the token; nginx adds the prefix back (Supervisor strips it before forwarding). No HTML patching needed.
- **Fix nginx 502:** add wait loop in nginx startup - nginx now waits for Dozzle (:8081) to accept connections before starting.
- **Simplify agent config:** remove `agent_port` and `agent_hostname` options (port 7007 is hardcoded, hostname label was rarely useful). Updated option descriptions to make the difference between Built-in agent (expose HA outward) and Remote agents (pull in other hosts) explicit.

---

## 0.1.4 - 2026-04-05

- **Fix nginx:** move `client_body_temp_path` / `proxy_temp_path` inside `http {}` block - were incorrectly placed at main context level, causing `directive is not allowed here` fatal error.
- **Logs:** expose `BUILD_VERSION` and `DOZZLE_VERSION` as runtime env vars (`ENV` in Dockerfile); startup banner now shows app version, Dozzle binary version, ingress URL, proxy layout, and all active options.

---

## 0.1.3 - 2026-04-05

- **Fix nginx startup:** redirect all temp files to `/tmp` (avoids `Permission denied` on `/var/lib/nginx/tmp`); add `-e /dev/stderr` flag so the compiled-in early log path is never hit.
- **Fix nginx warning:** remove `sub_filter_types text/html` (duplicate of nginx default).

---

## 0.1.2 - 2026-04-05

- **Fix Ingress blank page:** add nginx reverse proxy in front of Dozzle.
  Dozzle now listens on `:8081` (internal); nginx on `:8080` patches HTML responses:
  - Replaces absolute asset paths (`="/assets/`) with relative ones (`="./assets/`) so the browser resolves them through the Ingress URL instead of the HA root.
  - Injects a small JavaScript shim before `</head>` that rewrites `fetch()`, `XMLHttpRequest`, `WebSocket`, and `history.pushState` calls at runtime so all absolute API paths are transparently prefixed with the Ingress base path.
  - SSE log-streaming endpoints (`/api/*`) bypass buffering (`proxy_buffering off`) to preserve real-time delivery.

---

## 0.1.1 - 2026-04-05

- **Security:** enable AppArmor profile (`apparmor.txt`) - was `false`, now restricts filesystem, capabilities and network access; improves HA security badge score.
- **Fix ingress:** set `--base /` (Supervisor strips ingress prefix before forwarding to container - passing the full token path caused 404).

---

## 0.1.0 - 2026-04-05

- **Fix build:** Dozzle upstream image tag corrected to `v10.2.1` (tags use `v` prefix; `10.0.6` did not exist on Docker Hub).
- **Bundled Dozzle:** upgraded from `10.0.6` → `v10.2.1`.

---

## 0.0.9 - 2026-04-05

- **Fix CI:** replace `actions/checkout@v6.0.2` (non-existent) with `actions/checkout@v4` - init job was silently failing, build/push jobs were never executed.
- **CI:** builder now triggers on `v*` tags in addition to pushes to `main`.

---

## 0.0.8 - 2026-04-05

- **Fix build:** move `ARG BUILD_FROM` before the first `FROM` (global Docker scope) - fixes `base name should not be blank` CI build error.

---

## 0.0.7 - 2026-04-05

- **Fix:** add `icon.png` (128×128) and `logo.png` (250×100) - icon now visible in the HA add-on store.
- **Docs:** `DOCS.md` rewritten - logo at top, cleaner option/port tables, 403 GHCR troubleshooting entry.

---

## 0.0.6 - 2026-04-05

- **HA 2026.4 compliance:** `arch` limited to `amd64` and `aarch64` (only architectures built by CI - armv7/i386 removed to prevent broken installs).
- **HA 2026.4 compliance:** remove `panel_admin` from `config.yaml` (undocumented key in the 2026 spec, ignored/dropped by the Supervisor).

---

## 0.0.5 - 2026-04-05

- **CI fix:** remove unused `.github/workflows/docker-image.yml` that referenced a non-existent `Dockerfile` at the repo root and caused build errors on every push. `builder.yaml` is the only workflow needed.

---

## 0.0.4 - 2026-04-05

- **Documentation (English):** repository [`README.md`](../README.md), [`dozzle/README.md`](README.md), [`DOCS.md`](DOCS.md) - clearer structure (tables, sections), shield badges and My Home Assistant add-repo flow; IMPORTANT block corrected (full Dozzle web UI + Ingress, not the agent-only add-on).
- **Tooling:** [`update_version.sh`](../update_version.sh) updates root `README.md` on each bump: `[release-shield]` / `version-vX.Y.Z-blue`, GitHub `releases/tag/vX.Y.Z` URL, and `` `semver` `` for the packaged app version from `config.yaml`; the **Bundled Dozzle binary** table row is synced from `ARG DOZZLE_VERSION` in `Dockerfile`.
- **Project:** [`CHANGELOG.md`](../CHANGELOG.md) at the repository root; this file updated in parallel for app-folder links.

---

## 0.0.3 - 2026-04-05

- Root **README** refresh: centered logo, shield-style badges, [My Home Assistant](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/) add-repository button, repository tree, configuration summary.
- Changelog and commit message prepared for release **v0.0.3** (workflow with `update_version.sh` / `commit-message.txt`).

---

## 0.0.2 - 2026-04-05

- **Root README:** repository-style layout (centered logo, shield badges, My Home Assistant add-repo button, tree, config excerpts).
- Commit message and changelog prepared for **v0.0.2** (push via `update_version.sh`).

---

## 0.0.1 - 2026-04-05

- **Dozzle** Home Assistant App: Ingress, `ingress_stream`, optional agent, **GHCR** image `ghcr.io/erreur32/homeassistant-dozzle`, **`builder.yaml`** workflow (BuildKit).
- Manifest **`arch`**: **amd64** and **aarch64** only for CI (required by Home Assistant 2026 `prepare-multi-arch-matrix`; **armv7** / **i386** excluded from CI builds).
