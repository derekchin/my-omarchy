# Key remap toggle (Cmd/Super ↔ normal keys)

A toggle that switches the keyboard between two modes:

- **On ("CMD")**: keyd remaps the thumb keys and Caps Lock to a Cmd layer, so Command shortcuts work like macOS (Cmd+C/V/X/Z/A/S/F/W/T/Q, Cmd+Left/Right for line start/end). Super+letter combos are also translated for Hyprland.
- **Off ("NRM")**: keyd is stopped, so keys behave normally.

Tested on Omarchy 4.0.4, Hyprland 0.56.2, keyd 2.6.0.

## How to toggle

- **Omarchy menu**: "Key Remap" (checked ✓ when the remap is on).
- **Top bar**: a module that shows `CMD` or `NRM`. Click it to toggle.
- **Terminal**: `~/.local/bin/keyd-remap-toggle [status|on|off|toggle]` (default: toggle).

Each toggle sends a desktop notification ("Key remap on" / "Key remap off").

## Components

| Path | Role |
| --- | --- |
| `bin/keyd-remap-toggle` (installs to `~/.local/bin/`) | Script. `on` starts services, `off` stops them, `bar` prints JSON for the bar, `status` prints `on`/`off`. |
| `omarchy-config/omarchy-menu.jsonc` (live: `~/.config/omarchy/extensions/`) | Adds the "Key Remap" row (`system.keyd-remap`) to the Omarchy menu. |
| `omarchy-config/shell-keyd-remap.json` (live: `~/.config/omarchy/shell.json`) | Bar module `keyd-remap`: polls `keyd-remap-toggle bar` every 5s, click runs `toggle`. |
| `/etc/keyd/default.conf` | The keyd mapping (Cmd layer, Super translations). Copy of `keyd/default.conf` in `~/Documents/my-omarchy`. |
| `~/.config/keyd/app.conf` | Per-app overrides (Alacritty and Ghostty get Ctrl+Shift for copy/paste, Ghostty tab keys). |
| `keyd.service` (system) | The remap daemon. Its state is the toggle state. |
| `keyd-application-mapper.service` (user) | Companion user service. Started and stopped with the system unit. |
| sudoers rule | Lets the current user run `systemctl start keyd.service` and `systemctl stop keyd.service` without a password (`NOPASSWD`). |

## Behavior to know

- The toggle works by stopping or starting `keyd.service`. It does not edit any config file. Turning it off removes all keyd remaps at once.
- If the sudoers rule is missing, `on`/`off` fail with the notification "sudo needs a passwordless rule for systemctl …". The script calls `sudo -n`, so it never prompts.
- Status is read from `systemctl is-active keyd.service`. The bar and menu check come from that.

## Setting up on another machine

1. Install keyd and copy the mapping: `sudo cp keyd/default.conf /etc/keyd/default.conf`, then `sudo systemctl enable --now keyd`. See `~/Documents/my-omarchy/README.md`.
2. Copy `~/.config/keyd/app.conf`.
3. Install the script: `install -m 755 bin/keyd-remap-toggle ~/.local/bin/keyd-remap-toggle`.
4. Add the sudoers line, using `visudo` (replace `USER` with the login name):
   ```
   USER ALL=(root) NOPASSWD: /usr/bin/systemctl start keyd.service, /usr/bin/systemctl stop keyd.service
   ```
5. Add the `system.keyd-remap` row from `omarchy-config/omarchy-menu.jsonc` to `~/.config/omarchy/extensions/omarchy-menu.jsonc`.
6. Add `omarchy-config/shell-keyd-remap.json` to the bar's module list in `~/.config/omarchy/shell.json`, then restart the shell.
7. Test: `~/.local/bin/keyd-remap-toggle status`, then `toggle` twice.

## Open items

- The sudoers rule's source file was not found on this machine. `sudo -l` shows it, but `grep` of `/etc/sudoers` and `/etc/sudoers.d` returned nothing for keyd (those files may be unreadable without root). Check with `sudo grep -rn keyd /etc/sudoers /etc/sudoers.d`.
- `~/Documents/my-omarchy` has uncommitted changes to `README.md`, `hypr/autostart.lua`, `hypr/bindings.lua`, and `keyd/default.conf`. None of these commits the toggle script or menu row.
