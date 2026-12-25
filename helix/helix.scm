(require (only-in "steel/result" unwrap-ok))
(require (only-in "helix/editor.scm" editor-focus editor->doc-id editor-document->path set-register!))
(require (prefix-in hx. "helix/commands.scm"))

(provide tui-prepare tui-finish)

(define (non-empty-string? s) (> (string-length s) 0))

(define session #false)

(define (shell-quote path)
  (string-append "'" (string-replace path "'" "'\\''") "'"))

;; Reserve ♢ for shell-quoted arguments to the following native command.
(define (tui-prepare)
  (set-register! #\♢ (list "exit 1"))
  (set! session #false)
  (define path (editor-document->path (editor->doc-id (editor-focus))))
  (define file (if (and path (is-file? path)) path "."))
  (define dir (~> (command "mktemp" (list "-d" "/tmp/hx-tui.XXXXXXXX"))
                  with-stdout-piped spawn-process unwrap-ok wait->stdout unwrap-ok))
  (set! session (trim-end-matches dir "\n"))
  (when (non-empty-string? session)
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

(define (tui-finish)
  (set-register! #\♢ (list ""))
  (when (and session (non-empty-string? session))
    (define root (result "root"))
    (define selected (result "chosen"))
    (delete-directory! session)
    (set! session #false)
    (when (non-empty-string? root) (hx.change-current-directory root))
    (when (non-empty-string? selected)
      (for-each hx.open (split-many selected "\n")))))
