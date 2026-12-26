# Changelog

All notable changes to this flake are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the flake uses its own [semantic versioning](https://semver.org/spec/v2.0.0.html), independent of Emoncms's version number. Each release names the Emoncms version it pins.

From 1.0.0, only a major release (1.x → 2.0) changes module options or defaults in a way that needs your configuration to change, or moves to a new Emoncms major version. Minor releases add options or move to a new Emoncms minor version; patch releases fix things. Before 1.0.0, a minor release (0.1 → 0.2) could also need configuration changes.

## [Unreleased]

## [1.1.1] - 2026-12-26

Pins **Emoncms 12.2.7**, PHP 8.4.28, nixos-26.11.

### Changed

- **Emoncms moves from 12.2.1 to 12.2.7.** No configuration change is needed. The one schema change is a new index on the My Heatpump app's daily stats table, added when `emoncms-setup` runs. Take a database dump (`mysqldump emoncms`) before switching anyway: a NixOS rollback does not roll back the database.
- Modules move with it: graph 3.5.0 → 3.5.1, app 3.8.4 → 3.8.7, device 2.6.2 → 2.6.4, sync 3.6.0 → 3.6.2, postprocess 2.8.0 → 2.8.2, backup 2.6.0 → 2.6.1. Dashboard stays at 4.2.1.
- The My Heatpump app has totals by mode (space heating, water heating, cooling) for the last year or all time, period buttons on its charts, and much faster daily stats processing.
- Postprocess has a new `backfillfeed` process, which extends a stopped feed from another feed.
- The Backup page shows the size of the export archive next to its download link.
- `user/auth.json` only returns the write API key to accounts with write access.
- The mobile app panel is gone from the account page.

### Fixed

- The Redis flush and disk stats reset buttons on the admin system information page work again.
- Process lists that keep state in Redis ignore null inputs and non-numeric stored state.
- The postprocess `exportcalc` process reads the settings it declares.

### Security

- Input and feed process lists can only be set by the owner of the input or feed, and process list badges are escaped.
- Email verification keys only work for the address they were sent to.
- Apps no longer read other users' private feeds on the server, device templates can only use your own inputs and feeds, and basic_formula postprocess jobs check access to the feeds they read.
- Remote API keys are no longer sent to the browser by the Sync page, nor device keys by `device/list` with read-only access. Graph views validate their URL parameters.

## [1.1.0] - 2026-12-12

Pins **Emoncms 12.2.1**, PHP 8.4.28, nixos-26.11.

### Changed

- The flake's own nixpkgs moves from nixos-26.05 to nixos-26.11 (PHP 8.4.27 → 8.4.28). This affects the flake's `packages` outputs, the VM tests and the macOS test VM. The NixOS module uses your system's nixpkgs either way, so if you only import `nixosModules.default`, nothing changes.

### Fixed

- No more ``Using a string for `services.phpfpm.pools.emoncms.phpOptions` is deprecated`` warning on nixpkgs 26.11 and later. Earlier nixpkgs, which only accept the string, still get it.

### Removed

- The macOS test VM (`nix run .#vm`) no longer supports Intel Macs, and `nixosConfigurations.vfkit-x86_64` is gone, because nixpkgs 26.11 dropped x86_64-darwin. Apple Silicon Macs are unaffected.

## [1.0.1] - 2026-12-12

Pins **Emoncms 12.2.1**, PHP 8.4.27, nixos-26.05.

### Fixed

- `service-runner` no longer crashes and restarts about every 70 seconds while no job is queued when your nixpkgs has redis-py 8 (nixos-26.11 and later). redis-py 8 added a default 5-second socket timeout that broke its blocking wait for jobs, so web UI jobs (backup export/import, sync, postprocess) could be delayed or lost.

## [1.0.0] - 2026-11-23

Pins **Emoncms 12.2.1**, PHP 8.4.27, nixos-26.05.

The first stable release: from here on, module options only change incompatibly in a major release.

### Changed

- **Emoncms moves from 11.19.8 to 12.2.1.** Emoncms 12 moves every page in core and the modules from Bootstrap 2 to Bootstrap 5, with one theme in light and dark. Neither the database schema nor the `settings.ini` keys change from 11.19.8, so no configuration change is needed. Take a database dump (`mysqldump emoncms`) before switching anyway: a NixOS rollback does not roll back the database.
- Modules move with it, to the versions released for Emoncms 12: graph 3.4.4 → 3.5.0, dashboard 4.1.4 → 4.2.1, app 3.5.0 → 3.8.4, device 2.5.0 → 2.6.2, sync 3.5.1 → 3.6.0, postprocess 2.7.1 → 2.8.0, backup 2.5.0 → 2.6.0. These only work with a 12.x core, and third-party modules or custom pages written for Bootstrap 2 need updating.
- The Sync page now has Upload and Download tabs, and its Sync Inputs and Sync Dashboards sections are removed.
- Creating a new API key and changing your username now only work by POST, so scripts that did either with a GET request need changing.
- The time module is back in core.

### Fixed

- The sync uploader fix from 0.2.1 now comes from upstream sync, so the flake no longer patches it. Behaviour is the same, except that when a reload after changing the Sync settings fails, `emoncms_sync` now keeps its feed list and retries every 60 seconds instead of exiting.

### Security

- Emoncms 12.2.1 drops a cached API key session when the key is rotated, so an old key stops working at once, and validates the MySQL timeseries type when a feed is created. Sync 3.6.0 fixes an XSS in its feed engine badge.

## [0.2.1] - 2026-11-23

Pins **Emoncms 11.19.8**, PHP 8.4.27, nixos-26.05.

### Fixed

- `emoncms_sync` no longer runs on without uploading anything when the remote Emoncms doesn't answer at startup, for example at boot before DNS is up. It used to log `Error: could not load feeds` once, then "Nothing to upload" until something restarted it. It now exits, and systemd retries every 60 seconds until the remote answers. A failed reload after changing the Sync settings is handled the same way. An install with no remote configured behaves as before.

## [0.2.0] - 2026-11-11

Pins **Emoncms 11.19.8**, PHP 8.4.27, nixos-26.05.

### Added

- `services.emoncms.gravatar.enable` (default off) turns on Emoncms's server-side gravatar avatars, cached in `/var/cache/emoncms/gravatar`. Emoncms only fetches from gravatar.com when that directory exists.
- README guide to migrating an existing installation from the Open-Building-Management Docker container, by Backup module export/import or by copying the database and timeseries files.

### Changed

- README notes that the flake is in real use and drops wording that assumed the repository was still private.
- **Emoncms moves from 11.9.10 to 11.19.8**, the last 11.x release. Take a database dump (`mysqldump emoncms`) before switching: `emoncms-setup` applies the schema migrations on first start, and from then on each user's password is rehashed to bcrypt when they log in, so rolling back to 11.9.10 without the dump locks those users out. A NixOS rollback does not roll back the database.
- Modules move with it: graph 2.2.7 → 3.4.4, dashboard 2.4.3 → 4.1.4, app 3.1.5 → 3.5.0, device 2.3.5 → 2.5.0, sync 3.2.2 → 3.5.1, postprocess 2.4.9 → 2.7.1, backup 2.3.5 → 2.5.0. These are each module's last versions before the Bootstrap 5 rewrite that belongs to Emoncms 12. 11.19.8 removes the vis and time modules and the old Flot charts, so custom pages or dashboards that loaded `vis/...` or `Lib/flot/` stop working.
- service-runner only runs jobs from its built-in whitelist (backup, sync, postprocess and a few admin actions), so anything else pushed onto its Redis queue is now rejected. The module passes it `EMONCMS_DIR` and `EMONCMS_LOG_DIR`.
- The nginx vhost no longer adds `X-Frame-Options: SAMEORIGIN` and `Referrer-Policy: same-origin`. Emoncms now sends these itself, set by the new `interface.frame_ancestors`, `embed_frame_ancestors` and `referrer_policy` settings. With the defaults, public dashboards, apps and `graph/embed` opened with a readkey can be framed by other sites, and the referrer policy is `strict-origin-when-cross-origin`. A page loaded with an Emoncms session cookie is always sent `frame_ancestors` (default `"self"`), so if you embed Emoncms in another site, such as Home Assistant, from a browser that is also logged in to Emoncms, the frame is blocked. List that site in `services.emoncms.settings.interface.frame_ancestors`, e.g. `"self https://ha.example.org"`. To block embedding entirely, set `interface.embed_frame_ancestors = "self"`.
- The backup module's generated `config.cfg` sets `drive_backup_enabled="no"`. The new attached-drive backup needs root, which service-runner does not have here.

### Deprecated

- Upstream moved the mail settings `smtp.from_email`, `smtp.from_name`, `smtp.default_emailto` and `smtp.sendmail` to a new `[email]` section (`email.from_email`, `email.from_name`, `email.default_to`, `email.transport`). The old names still work in 11.19.8; if you set them through `services.emoncms.settings`, move them when convenient.

### Removed

- The module no longer writes `interface.enable_update_ui`, which 11.19.8 dropped. The admin Update page is always shown now; its buttons do nothing on NixOS, as updates come from the flake pins.

### Security

- The locked nixpkgs (nixos-26.05) moves to `da6dc0e`, which ships PHP 8.4.27, fixing the critical PHP remote code execution flaws CVE-2026-109618 and CVE-2026-109619 (PHP 8.4.26 and earlier are affected). The module builds PHP from your system's nixpkgs, so to get the fix on a host, update that host's nixpkgs to a nixos-26.05 that has PHP 8.4.27 (for example `nix flake update nixpkgs`) and rebuild; updating this flake alone does not change the PHP your server runs.

## [0.1.0] - 2026-10-19

Pins **Emoncms 11.9.10**, PHP 8.4, nixos-26.05.

### Added

- Emoncms 11.9.10 packaged from upstream `emoncms/emoncms`, with modules graph 2.2.7, dashboard 2.4.3, app 3.1.5 and device 2.3.5 in `Modules/`, and sync 3.2.2, postprocess 2.4.9 and backup 2.3.5 as linked modules.
- Mosquitto PHP extension 0.5.1 (OpenEnergyMonitor's PHP 8 fork) built against the same PHP 8.4 as php-fpm and the workers.
- NixOS module `services.emoncms` running Emoncms as separate systemd units: MariaDB, Redis, optional local Mosquitto, a setup oneshot that renders `settings.ini` and applies schema migrations, php-fpm with nginx, and the `emoncms_mqtt`, `feedwriter`, `service-runner` and `emoncms_sync` workers.
- Secrets passed through `*File` options and systemd credentials, never the Nix store.
- NixOS VM tests for x86_64-linux and aarch64-linux, covering MQTT input, feeds, postprocess, sync and a backup export/import round trip.
- `nix run .#vm`, a vfkit test VM for macOS.

[Unreleased]: https://github.com/adamlc/emoncms-nix/compare/v1.1.1...HEAD
[1.1.1]: https://github.com/adamlc/emoncms-nix/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/adamlc/emoncms-nix/compare/v1.0.1...v1.1.0
[1.0.1]: https://github.com/adamlc/emoncms-nix/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/adamlc/emoncms-nix/compare/v0.2.1...v1.0.0
[0.2.1]: https://github.com/adamlc/emoncms-nix/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/adamlc/emoncms-nix/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/adamlc/emoncms-nix/releases/tag/v0.1.0
