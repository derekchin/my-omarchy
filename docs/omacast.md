# omacast as the launcher

[omacast](https://github.com/typecraft-dev/oma-cast) replaces the Omarchy menu on the launcher key. It is the `typecraft.omacast` shell plugin. It searches apps and Omarchy actions, does math, and keeps clipboard history.

Tested on Omarchy 4 with Hyprland 0.56 and keyd 2.6, with the Cmd layer from this bundle already installed.

## Which key opens it

The thumb key in the Command position is keyd's `cmd` layer. Holding it and pressing `/` arrives at Hyprland as Ctrl+/. That is the key to bind. A Hyprland `SUPER + SLASH` bind never sees that press.

| Press | What Hyprland receives | Opens |
| --- | --- | --- |
| Thumb key + `/`, or Caps Lock + `/` | Ctrl+/ | omacast |
| Ctrl+Alt+Shift+/ | Super+/ | omacast |
| Ctrl+Alt+Shift+Space | Super+Space | omacast |
| Thumb key + Space | Ctrl+Space | Terminal input-method prefix. This is not the launcher. |
| Alt+Space | Alt+Space | Dictation, when a dictation backend is installed. |
| Alt+/ | Alt+/ | Zoom out, then flip the split. |

The same key closes omacast. The Omarchy root menu has no key of its own. Type "Omarchy Menu" inside omacast. The system menu stays on Ctrl+Alt+Shift+Escape.

Super+/ used to raise the monitor scale. Scale down is still Super+Alt+/. Change scale with `omarchy hyprland monitor scaling`.

## Do not run setup

`omacast setup hyprland` writes an Alt+Space bind and stops if Alt+Space is already taken. On this setup Alt+Space is dictation. Write `~/.config/hypr/omacast.lua` yourself. Once that file exists, setup leaves it alone.

## Setting up on another machine

The keyd Cmd layer from [the README](../README.md) has to be in place first. Meta+/ is only Ctrl+/ because of that layer.

1. Install and enable the plugin, and link the CLI:

   ```bash
   omarchy plugin add https://github.com/typecraft-dev/oma-cast --enable
   ~/.config/omarchy/plugins/typecraft.omacast/bin/omacast install
   ```

   `omacast` should resolve to `~/.local/bin/omacast`.

2. Copy the hotkey file from this bundle:

   ```bash
   cp hypr/omacast.lua ~/.config/hypr/omacast.lua
   ```

3. Load it after your bindings. In `~/.config/hypr/hyprland.lua`, directly under `require("hypr.bindings")`:

   ```lua
   require("hypr.omacast")
   ```

4. Take the launcher chords away from the Omarchy menu in `~/.config/hypr/bindings.lua`. Delete these if they are present:

   ```lua
   hl.unbind("SUPER + SLASH")
   o.bind("SUPER + SLASH", "Omarchy menu", "omarchy-menu toggle")
   o.bind("CTRL + SLASH", "Omarchy menu", "omarchy-menu toggle")
   o.bind("CTRL + ALT + SHIFT + SPACE", "Omarchy menu", "omarchy-menu toggle")
   o.bind("CTRL + ALT + SHIFT + SLASH", "Omarchy menu", "omarchy-menu toggle")
   ```

   The copy of `hypr/bindings.lua` in this bundle already has those lines removed. `o.rebind` in `omacast.lua` also replaces a leftover bind, so a chord cannot open the menu and omacast together.

5. Reload and check:

   ```bash
   hyprctl reload
   hyprctl configerrors
   omacast doctor
   ```

   `hyprctl configerrors` should print nothing. `omacast doctor` should report the plugin, the shell, and `~/.config/hypr/omacast.lua` as ok.

6. Press the thumb key and `/`. omacast should open. Press it again to close.

Leave `~/.config/omacast`, `~/.local/share/omacast`, `~/.cache/omacast`, and `~/.local/state/omacast` on each machine. Those are search history, clipboard history, and learned rankings. Do not copy them across.

## Optional search helper

`omacast build-search` builds the flea-search helper with `cargo`. Without it, omacast uses its built-in matcher. Rebuild the helper after `omarchy plugin update typecraft.omacast`.
