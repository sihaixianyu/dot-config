# dot-config

My `~/.config` — themes are tuned for transparent, low-saturation backgrounds.

| Path | App | Notes |
| --- | --- | --- |
| `ghostty/config` | [Ghostty](https://ghostty.org) | font, transparency + blur, cursor |
| `helix/` | [Helix](https://github.com/helix-editor/helix) | see [`helix/README.md`](helix/README.md) |
| `leaf/` | leaf | theme + UI options |
| `herdr/config.toml` | herdr | theme, sidebar width, prefix keys |
| `lazygit/config.yml` | [lazygit](https://github.com/jesseduffield/lazygit) | theme |
| `sheldon/plugins.toml` | [sheldon](https://github.com/rossmacarthur/sheldon) | zsh plugin manager |
| `starship.toml` | [Starship](https://starship.rs) | prompt format, palette |
| `yazi/` | [Yazi](https://yazi-rs.github.io) | Catppuccin Mocha theme, Helix opener |

## Themes

- Helix uses [`fleet_transparent`](helix/themes/fleet_transparent.toml).
- Leaf uses [`Catppuccin Mocha`](leaf/themes/catppuccin-mocha.toml) with transparent panels.
- Lazygit uses Catppuccin Mocha (mauve) with the terminal's transparent background.
- Yazi uses Catppuccin Mocha (mauve) with the terminal's transparent background.

## Not tracked

Runtime state is ignored on purpose (`.gitignore`): herdr session snapshots,
sockets, logs, plugin checkouts, and local `*.bak.*` files.
