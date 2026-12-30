(require (only-in "helix/keymaps.scm" add-global-keybinding))
(require "copy-location.scm")
(require "tui.scm")

(add-global-keybinding
 (hash "normal" (hash "C-g" lazygit
                      "C-e" yazi
                      "C-m" leaf
                      "C-l" ":copy-location")
       "select" (hash "C-l" ":copy-location")))
