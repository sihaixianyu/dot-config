# Agent Guidelines for `~/.config`

This dotfiles repository is shared across **macOS** (e.g., Ghostty) and **Linux / WSL2** (e.g., Windows Terminal, Ubuntu). Every configuration change must remain cross-platform compatible.

## Cross-Platform Compatibility Rules

1. **No hardcoded OS-specific home paths**
   - Never hardcode `/Users/<name>` or `/home/<name>`.
   - Use `~` or `$HOME` (e.g., `~/.config/yazi/themes/fleet_transparent.tmTheme`).

2. **POSIX-compatible shell snippets**
   - Linux `/bin/sh` is often `dash`, while macOS `/bin/sh` is `bash`/POSIX sh.
   - Keep inline shell commands in configs (e.g., Helix `:insert-output`, `%sh{...}`, Lazygit `os.edit`) strictly POSIX-compliant and compatible with both BSD and GNU coreutils (`stty`, `sed`, `printf`, etc.).

3. **Terminal & TUI escape-sequence hygiene**
   - When embedding TUIs inside Helix (e.g., Lazygit, Yazi, Leaf), account for differences across macOS terminals and Windows Terminal / WSL2.
   - Always reset terminal modes that may be left active on exit — including Windows Terminal's Win32 Input Mode (`\033[?9001l`) and synchronized output (`\033[?2026l`), which are safely ignored on macOS terminals.

4. **Minimize external tool dependencies**
   - Avoid relying on extra tools or unbuilt caches (e.g., `bat cache --build` for `delta`) unless explicitly requested; prefer built-in options that work out of the box on a fresh machine.
