# dot-config

My `~/.config` — themes are tuned for transparent, low-saturation backgrounds.

| Path | App | Notes |
| --- | --- | --- |
| `ghostty/config` | [Ghostty](https://ghostty.org) | font, transparency + blur, cursor |
| `helix/` | [Helix](https://github.com/helix-editor/helix) (Steel build) | editor, LSPs, `C-g`/`C-e`/`C-m` → lazygit/yazi/leaf |
| `leaf/` | leaf | theme + UI options |
| `herdr/config.toml` | herdr | theme, sidebar width, prefix keys |
| `lazygit/config.yml` | [lazygit](https://github.com/jesseduffield/lazygit) | theme |
| `sheldon/plugins.toml` | [sheldon](https://github.com/rossmacarthur/sheldon) | zsh plugin manager |
| `starship.toml` | [Starship](https://starship.rs) | prompt format, palette |
| `yazi/` | [Yazi](https://yazi-rs.github.io) | fleet_transparent theme, Helix opener |

## Themes

- Helix uses [`fleet_transparent`](helix/themes/fleet_transparent.toml).
- Leaf uses [`fleet_transparent`](leaf/themes/fleet_transparent.toml) with transparent panels.
- Lazygit uses `fleet_transparent` (aligned with Helix) with the terminal's transparent background.
- Yazi uses `fleet_transparent` (aligned with Helix) with the terminal's transparent background.

## Not tracked

Runtime state is ignored on purpose (`.gitignore`): herdr session snapshots,
sockets, logs, plugin checkouts, and local `*.bak` / `*.bak.*` files.
