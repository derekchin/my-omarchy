# PhotoCraft and VectorCraft

`bin/update-crafting-apps` installs and updates [PhotoCraft](https://github.com/storytold/photocraft) and [VectorCraft](https://github.com/storytold/vectorcraft) from the latest GitHub release. It needs `curl` and `python3`. It does not need root.

The MCP server is the CLI in that same release. After an update the commands stay at:

```
~/.local/bin/photocraft-cli mcp
~/.local/bin/vectorcraft-cli mcp
```

Run the script again to pick up a newer release. It skips an app whose CLI already reports that version. `--force` reinstalls anyway.

Checked on this Omarchy PC on 2026-10-11: PhotoCraft 0.7.0, VectorCraft 0.9.0.

## Omarchy

The Linux button on [getartcraft.com](https://getartcraft.com/) is an AppImage. Omarchy does not ship FUSE 2 (`libfuse.so.2`), so that file does not start. The `.deb` and `.rpm` are the wrong package format. The script installs the `linux-x86_64` tarball, or `aarch64` on ARM, into `~/.local/opt/`, links both binaries into `~/.local/bin`, and copies the desktop file, icons, and MIME package into `~/.local/share/`.

The new build is unpacked beside the current one and run with `--version` before anything is replaced. Older `~/.local/opt` trees are deleted only after that check succeeds. A run that finds the current release already installed does the same cleanup. If the new build does not run, the previous tree and the `~/.local/bin` links stay.

```bash
install -m 755 bin/update-crafting-apps ~/.local/bin/update-crafting-apps
update-crafting-apps
```

The binaries need glibc 2.35 or newer. Omarchy is past that. They composite with Vulkan. `vulkan-intel` covers the Intel GPU on these PCs.

Under Hyprland, a file dropped on the VectorCraft window does not open. Use File → Open, or paste. A drawing tablet's pen does not reach VectorCraft on Wayland. Start that session under XWayland with `WAYLAND_DISPLAY= vectorcraft`.

## macOS

Copy `bin/update-crafting-apps` onto the Mac and run it with `bash`. The script installs the universal DMG. If `/Applications/PhotoCraft.app` or `/Applications/VectorCraft.app` is already there and writable, that is the copy it updates. Otherwise the app goes in `~/Applications`. The new app and CLI are checked with `--version` before they replace the previous copy, and the previous copy is removed only after that check. The CLI zip goes to `~/.local/bin`.

```bash
bash update-crafting-apps
```

Add `~/.local/bin` to `PATH` if the shell cannot find `photocraft-cli`. The CLI is signed and notarized, and a bare binary cannot carry a stapled ticket, so the first run checks that ticket online.

## MCP

Register once per machine. The path does not change on later updates.

```bash
update-crafting-apps --register
```

`--register` runs these when `grok` or `claude` is on `PATH`:

```bash
grok mcp add photocraft -- ~/.local/bin/photocraft-cli mcp
grok mcp add vectorcraft -- ~/.local/bin/vectorcraft-cli mcp
claude mcp add --scope user photocraft -- ~/.local/bin/photocraft-cli mcp
claude mcp add --scope user vectorcraft -- ~/.local/bin/vectorcraft-cli mcp
```

## Remove

On Linux:

```bash
rm -rf ~/.local/opt/vectorcraft-* ~/.local/opt/photocraft-*
rm -f ~/.local/bin/{vectorcraft,vectorcraft-cli,photocraft,photocraft-cli}
rm -f ~/.local/share/applications/ai.storyteller.{vectorcraft,photocraft}.desktop
rm -f ~/.local/share/mime/packages/ai.storyteller.{vectorcraft,photocraft}.xml
find ~/.local/share/icons/hicolor -name 'ai.storyteller.vectorcraft.*' -delete
find ~/.local/share/icons/hicolor -name 'ai.storyteller.photocraft.*' -delete
```

On macOS, delete `PhotoCraft.app` and `VectorCraft.app` from `/Applications` or `~/Applications`, and delete `~/.local/bin/photocraft-cli` and `~/.local/bin/vectorcraft-cli`.
