(provide lazygit yazi leaf)

;; Run the interactive part as a native keymap step so Steel's interrupt
;; listener is idle while the child owns the terminal.
(define (tui command)
  (list ":tui-prepare"
        ":set mouse false"
        (string-append
         ":insert-output exec 2>/dev/null </dev/tty >/dev/tty 2>&1; "
         "%reg{♢}; tty_state=$(stty -g) || exit 1; "
         "restore_tty() { "
         "stty \"$tty_state\"; "
         "printf '\\033[?9001l\\033[?2026l\\033[?1049h\\033[?2004h\\033[?1004h'; }; "
         "trap restore_tty 0; trap 'exit 0' HUP INT TERM; "
         ;; Helix applies :set mouse only after the key sequence completes.
         "printf '\\033[?1000l\\033[?1002l\\033[?1003l\\033[?1015l\\033[?1006l\\033[?1004l\\033[?2004l'; "
         command "; :")
        ":set mouse true"
        ":redraw"))

(define lazygit
  (append
   (list ":write-all")
   (tui (string-append
         "if [ -z \"$IN_LAZYGIT\" ]; then "
         "IN_HELIX=1 GIT_EDITOR='env IN_LAZYGIT=1 hx' HX_CHOOSER=\"$dir/chosen\" "
         "lazygit --override-config-file \"${HELIX_STEEL_CONFIG:-$HOME/.config/helix}/lazygit.yml\"; fi"))
   (list ":reload-all" ":tui-finish")))

(define yazi
  (append
   (tui (string-append
         "if [ -z \"$YAZI_LEVEL\" ]; then "
         "IN_HELIX=1 yazi \"$file\" --chooser-file=\"$dir/chosen\" --cwd-file=\"$dir/cwd\"; "
         "d=$(cat \"$dir/chosen\" 2>/dev/null); "
         "[ -d \"$d\" ] || d=$(cat \"$dir/cwd\" 2>/dev/null); "
         "[ -d \"$d\" ] && git -C \"$d\" rev-parse --show-toplevel > \"$dir/root\" 2>/dev/null; fi"))
   (list ":tui-finish" ":echo \"\"")))

(define leaf
  (append (tui "if [ -f \"$file\" ]; then leaf \"$file\"; fi")
          (list ":tui-finish")))
