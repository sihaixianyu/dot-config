(require (only-in "helix/keymaps.scm" add-global-keybinding))
(require "tui.scm")

(add-global-keybinding
 (hash "normal" (hash "C-g" lazygit
                      "C-e" yazi
                      "C-m" leaf)))
