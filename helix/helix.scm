(require (only-in "steel/result" ok-and-then unwrap-or))
(require (only-in "helix/configuration.scm" get-config-option-value))
(require (only-in "helix/editor.scm" editor-focus editor->doc-id editor-document->path set-register!))
(require (prefix-in hx. "helix/commands.scm"))

(provide tui-prepare tui-finish)

(define (non-empty-string? s) (> (string-length s) 0))

(define session #false)
(define saved-mouse #false)

(define (shell-quote path)
  (string-append "'" (string-replace path "'" "'\\''") "'"))

(define (cleanup-session!)
  (when (and session (non-empty-string? session))
    (when (path-exists? session) (delete-directory! session))
    (set! session #false)))

;;@doc
;; Internal helper: prepare a temporary session directory and stash shell-quoted args in register ♢.
(define (tui-prepare)
  (set-register! #\♢ (list "exit 1"))
  (set! saved-mouse (get-config-option-value "mouse"))
  (cleanup-session!)
  (define path (editor-document->path (editor->doc-id (editor-focus))))
  (define file (if (and path (is-file? path)) path "."))
  (define dir-res
    (ok-and-then (~> (command "sh"
                              (list "-c" "t=${TMPDIR:-/tmp}; mktemp -d \"${t%/}/hx-tui.XXXXXXXX\""))
                     with-stdout-piped
                     spawn-process)
                 wait->stdout))
  (define dir (trim-end-matches (unwrap-or dir-res "") "\n"))
  (when (non-empty-string? dir)
    (set! session dir)
    (set-register! #\♢
                   (list (string-append "dir=" (shell-quote session)
                                        "; file=" (shell-quote file))))))

(define (result name)
  (define path (string-append session "/" name))
  (if (is-file? path)
      (let* ([port (open-input-file path)]
             [value (read-port-to-string port)])
        (close-input-port port)
        (trim-end-matches value "\n"))
      ""))

;;@doc
;; Internal helper: restore mouse state, clean up the TUI session directory, and open any selected files.
(define (tui-finish)
  (set-register! #\♢ (list ""))
  (when saved-mouse
    (hx.set-option "mouse" "true")
    (set! saved-mouse #false))
  (when (and session (non-empty-string? session))
    (define root (result "root"))
    (define selected (result "chosen"))
    (cleanup-session!)
    (when (non-empty-string? root) (hx.change-current-directory root))
    (when (non-empty-string? selected)
      (for-each hx.open (split-many selected "\n")))))
