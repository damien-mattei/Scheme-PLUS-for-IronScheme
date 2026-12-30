;; run-sweet-testsuite.sps : the test suite of the sweet-expression reader (SRFI 110) of the Readable project
;; (sweet-testsuite.txt : pairs of the expected S-expression , read by the read of IronScheme , and the sweet-expression , read
;; by the reader (SRFI-110 kernel)) , in the strict SRFI 105 mode (as the original reader) , then in the mode of Scheme+
;; (the differences come only from the curly brackets). The exit code is 1 when a test of the strict mode fails.
;; The known differences of the read of IronScheme are counted apart (known-differences) , as in Scheme+ for Chez , Kawa and
;; CHICKEN.
;; Translated from run-sweet-testsuite.ss of Scheme+ for Chez.
;; usage , in the directory of Scheme+ for IronScheme :
;;   IRONSCHEME_LIBRARY_PATH=. ironscheme --program tests/run-sweet-testsuite.sps

(import (rnrs)
	(only (Scheme+ ironscheme-r7rs) open-input-string)
	(SRFI-110 kernel)
	(only (Scheme+ ironscheme-compat) register-port-text!)
	(only (Scheme+ parser-declarations) reset-declarations-for-parser!))

(define (directory-of path) ; the directory of the file path , with its last /
  (let loop ((i (- (string-length path) 1)))
    (cond ((< i 0) "")
	  ((char=? (string-ref path i) #\/) (substring path 0 (+ i 1)))
	  (else (loop (- i 1))))))

(define testsuite-file
  (string-append (directory-of (car (command-line))) "sweet-testsuite.txt")) ; next to this program

;; the file in a string port , whose positions count the characters (for the text of a failed test)
(define testsuite-text (call-with-input-file testsuite-file get-string-all))

(define (print . l) (for-each display l))

;; the tests whose expected result the read of IronScheme reads differently from Racket and Guile (the sweet-expression is
;; read as by Racket and Guile) : none. The read of IronScheme can not read the expected (hi \\) of the test after the 52nd
;; (R6RS : \ only in \x...; , Chez reads it as the symbol \) : it is the expected result not readable by read , and the
;; tests after it are numbered one less than in Chez , which can not read the expected #u8(5 6 7) (read by IronScheme).

;; the text of the next datum of the port , or an eof object : the read of IronScheme reads the whole port , it is given the text
;; of one datum
(define (datum-text port)
  (define acc '())
  (define (next) (let ((c (read-char port))) (unless (eof-object? c) (set! acc (cons c acc))) c))
  (define (until stop) ; a string or a symbol between bars
    (let ((c (next)))
      (cond ((eof-object? c) c) ((char=? c #\\) (next) (until stop)) ((char=? c stop) c) (else (until stop)))))
  (define (delimiter? c) (or (eof-object? c) (char-whitespace? c) (and (memv c '(#\( #\) #\[ #\] #\" #\;)) #t)))
  (define (token) (unless (delimiter? (peek-char port)) (next) (token)))
  (define (datum depth)
    (let ((c (next)))
      (cond ((eof-object? c) c)
	    ((char-whitespace? c) (datum depth))
	    ((char=? c #\;) (get-line port) (set! acc (cons #\newline (cdr acc))) (datum depth))
	    ((memv c '(#\( #\[)) (datum (+ depth 1)))
	    ((memv c '(#\) #\])) (if (> depth 1) (datum (- depth 1)) c))
	    ((memv c '(#\' #\` #\,)) (when (eqv? (peek-char port) #\@) (next)) (datum depth))
	    ((and (char=? c #\#) (memv (peek-char port) '(#\( #\' #\` #\,))) (datum depth))
	    (else
	     (cond ((memv c '(#\" #\|)) (until c))
		   ((and (char=? c #\#) (eqv? (peek-char port) #\\)) (next) (next) (token))
		   ((and (char=? c #\#) (memv (peek-char port) '(#\v #\u)))
		    (token)
		    (when (eqv? (peek-char port) #\() (datum 0)))
		   (else (token)))
	     (if (> depth 0) (datum depth) c)))))
  (let ((end (datum 0)))
    (if (and (eof-object? end) (for-all char-whitespace? acc)) end (list->string (reverse acc)))))

(define known-differences
  '())

(define (skip-to-empty-line port)
  (let loop ()
    (let ((l (get-line port)))
      (unless (or (eof-object? l)
		  (string=? l ""))
	(loop)))))

(define (run-testsuite title)
  (define port (open-input-string testsuite-text))
  (define n 0) ; tests
  (define ok 0)
  (define bad 0)
  (define unreadable 0) ; expected result not readable by read
  (define known 0) ; known differences of the read of IronScheme
  (register-port-text! port testsuite-text) ; the line and the column of the positions , for the messages of the reader
  (reset-declarations-for-parser!) ; the procedures defined by the previous run are forgotten
  (display title) (newline)
  (let loop ()
    (let ((expected (guard (e (#t (get-line port) 'unreadable)) (let ((text (datum-text port))) (if (eof-object? text) text (read (open-string-input-port text)))))))
      (cond ((eof-object? expected)
	     (print title " : " n " tests , " ok " passed , " bad " failed , " known
		    " known differences of the read of IronScheme , " unreadable " expected results not readable by read\n\n"))
	    ((eq? expected 'unreadable)
	     (set! unreadable (+ unreadable 1))
	     (skip-to-empty-line port)
	     (loop))
	    (else
	     (let* ((start (port-position port))
		    (got (guard (e (#t (list 'sweet-read-error
					     (if (message-condition? e) (condition-message e) e))))
			   (sweet-read port)))
		    (end (port-position port)))
	       (set! n (+ n 1))
	       (cond ((equal? expected got)
		      (set! ok (+ ok 1)))
		     ((assv n known-differences)
		      => (lambda (k)
			   (set! known (+ known 1))
			   (print "known difference , test " n " : " (cdr k) "\n")))
		     (else
		      (set! bad (+ bad 1))
		      (print "FAILED test " n "\n  sweet-expression : ")
		      (write (substring testsuite-text start end))
		      (print "\n  expected : ") (write expected)
		      (print "\n  got      : ") (write got) (newline)))
	       (when (and (pair? got)
			  (eq? (car got) 'sweet-read-error))
		 (skip-to-empty-line port))
	       (loop))))))
  (close-input-port port)
  bad)

(sweet-read (open-input-string "BEGIN-STRICT-SRFI-105-REGION\nx\n"))
(define bad-strict (run-testsuite "Strict SRFI 105 mode (as the original reader)"))

(sweet-read (open-input-string "END-STRICT-SRFI-105-REGION\nx\n"))
(run-testsuite "Mode of Scheme+ (differences expected only for the curly brackets)")

(exit (if (= bad-strict 0) 0 1))
