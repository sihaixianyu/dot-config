(require-builtin helix/core/text as text.)
(require (only-in "helix/editor.scm" editor-focus editor->doc-id editor-document->path editor->text set-register!))
(require (only-in "helix/static.scm" current-selection-object selection->ranges range->from range->to get-helix-cwd))
(require (only-in "helix/misc.scm" set-status! set-warning!))

(provide copy-location)

(define (relative-path path cwd)
  (define (parts p) (split-many (trim-start-matches p "/") "/"))
  (let loop ([file (parts path)] [dir (if (equal? cwd "/") '() (parts cwd))])
    (if (and (pair? dir) (pair? (cdr file)) (equal? (car dir) (car file)))
        (loop (cdr file) (cdr dir))
        (string-join (append (map (lambda (_) "..") dir) file) "/"))))

(define (location path doc range)
  (define (line pos) (+ 1 (text.rope-char->line doc pos)))
  (define start (range->from range))
  (define first (line start))
  ;; The end is exclusive, including when a whole line is selected.
  (define last (line (max start (- (range->to range) 1))))
  (string-append path ":" (number->string first)
                 (if (= first last) "" (string-append "~" (number->string last)))))

(define (copy-location)
  (define id (editor->doc-id (editor-focus)))
  (define path (editor-document->path id))
  (if path
      (let* ([relative (relative-path path (get-helix-cwd))]
             [doc (editor->text id)]
             [ranges (selection->ranges (current-selection-object))]
             [lines (map (lambda (r) (location relative doc r)) ranges)])
        (set-register! #\+ lines)
        (set-status! (string-append "Copied " (car lines)
                                   (if (null? (cdr lines)) "" " …"))))
      (set-warning! "Buffer has no file path")))
