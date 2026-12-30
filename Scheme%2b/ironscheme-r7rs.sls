;; ironscheme-r7rs.sls
;; IronScheme version (IronScheme 1.1)
;; The names of R7RS that the libraries of Scheme+ use and that R6RS does not have , or has with less arguments : IronScheme has
;; no library of R7RS. And some names of (ironscheme) with the name they have in the other versions of Scheme+.
;;
;; This file is part of Scheme+

;; Copyright 2026 Damien MATTEI

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

(library (Scheme+ ironscheme-r7rs)

  (export current-output-port open-output-string get-output-string open-input-string make-parameter parameterize
	  string-copy string-copy! vector-copy vector-copy! vector-append
	  command-line get-environment-variable current-jiffy jiffies-per-second
	  pretty-print procedure-name gensym library-found?
	  assign! define-values syntax-error read-string-literal)

  (import (except (rnrs) string-copy)
	  (only (rnrs) else)
	  (rnrs mutable-strings)
	  (rnrs eval)
	  (rnrs programs)
	  (only (ironscheme) make-parameter parameterize open-output-string get-output-string pretty-print procedure-name gensym)
	  (only (ironscheme environment) get-environment-variable)
	  (only (ironscheme clr) clr-static-call clr-prop-get))

;; (open-input-string s) : a port that knows its position (port-position) , for the lines of the errors of the readers ; the
;; one of open-string-input-port has no position in IronScheme
(define (open-input-string text)
  (let ((pos 0) (n (string-length text)))
    (make-custom-textual-input-port "string"
      (lambda (s start count)
	(let loop ((k 0))
	  (if (or (= k count) (= pos n))
	      k
	      (begin
		(string-set! s (+ start k) (string-ref text pos))
		(set! pos (+ pos 1))
		(loop (+ k 1))))))
      (lambda () pos)
      (lambda (p) (set! pos p))
      #f)))

;; a string that can be modified : those of string-copy , substring and string-append of IronScheme can not (its issue 178) , the
;; one of list->string can
(define string-copy
  (case-lambda
    ((s) (list->string (string->list s)))
    ((s start) (string-copy s start (string-length s)))
    ((s start end) (list->string (string->list (substring s start end))))))

(define vector-copy
  (case-lambda
    ((v) (vector-copy v 0 (vector-length v)))
    ((v start) (vector-copy v start (vector-length v)))
    ((v start end)
     (let ((r (make-vector (- end start) 0)))
       (let loop ((i start))
	 (if (< i end)
	     (begin (vector-set! r (- i start) (vector-ref v i)) (loop (+ i 1)))
	     r))))))

;; (vector-copy! to at from [start [end]]) : from is copied first , it can be to
(define (vector-copy! to at from . range)
  (let* ((v (apply vector-copy from range)) (n (vector-length v)))
    (let loop ((i 0))
      (when (< i n) (vector-set! to (+ at i) (vector-ref v i)) (loop (+ i 1))))))

(define (string-copy! to at from . range)
  (let* ((s (apply string-copy from range)) (n (string-length s)))
    (let loop ((i 0))
      (when (< i n) (string-set! to (+ at i) (string-ref s i)) (loop (+ i 1))))))

(define (vector-append . vs) (list->vector (apply append (map vector->list vs))))

;; the clock : microseconds since the load of the library (the integers of .NET on 64 bits are not numbers of IronScheme : the
;; time is read as a flonum , in milliseconds)
(define clock (clr-static-call System.Diagnostics.Stopwatch StartNew))
(define (current-jiffy)
  (exact (round (* 1000.0 (clr-prop-get System.TimeSpan TotalMilliseconds (clr-prop-get System.Diagnostics.Stopwatch Elapsed clock))))))
(define (jiffies-per-second) 1000000)

;; (read-string-literal port) : the string "..." that begins at the position of the port , for the readers of Scheme+ : the
;; read of IronScheme reads the whole port , even after the datum it returns ; it is given the text of the string only
(define (read-string-literal port)
  (let loop ((acc (list (read-char port))))
    (let ((c (read-char port)))
      (cond ((eof-object? c) (error 'read "EOF in a string"))
	    ((char=? c #\") (read (open-string-input-port (list->string (reverse (cons c acc))))))
	    ((and (char=? c #\\) (not (eof-object? (peek-char port)))) (loop (cons (read-char port) (cons c acc))))
	    (else (loop (cons c acc)))))))

;; (assign! v e) : set! , for the assignments of Scheme+. IronScheme 1.1.650 loses a set! used as a test : (and (set! v e) v)
;; gives the old value of v (issue in the repository of IronScheme , 2026-12-27) ; to be replaced by set! when it is corrected.
(define-syntax assign!
  (syntax-rules ()
    ((_ v e) (begin (set! v e) (if #f #f)))))

;; is there a library of this name ?
(define (library-found? name)
  (guard (c (#t #f)) (environment name) #t))

;; (define-values formals expr) : the formals are a list of names , a list with a rest (a b . c) , or a name
(define-syntax define-values
  (lambda (x)
    (define (split f) ; the names of the formals and the rest , () or a name
      (syntax-case f ()
	(() (values '() '()))
	((a . b) (let-values (((l r) (split #'b))) (values (cons #'a l) r)))
	(r (values '() #'r))))
    (syntax-case x ()
      ((_ formals expr)
       (let-values (((names rest) (split #'formals)))
	 (let ((all (if (null? rest) names (append names (list rest)))))
	   (with-syntax (((v ...) all)
			 ((t ...) (generate-temporaries all))
			 (tmp (car (generate-temporaries '(tmp))))
			 ((i ...) (let loop ((k 0) (l all)) (if (null? l) '() (cons k (loop (+ k 1) (cdr l)))))))
	     (with-syntax ((args (let loop ((l names) (ts #'(t ...))) (if (null? l) (if (null? rest) '() (car ts)) (cons (car ts) (loop (cdr l) (cdr ts)))))))
	       #'(begin
		   (define tmp (call-with-values (lambda () expr) (lambda args (vector t ...))))
		   (define v (vector-ref tmp i)) ...)))))))))

;; (syntax-error "message" form ...) of R7RS : an error of the expansion
(define-syntax syntax-error
  (lambda (x)
    (syntax-case x ()
      ((_ message form ...) (syntax-violation 'syntax-error (syntax->datum #'message) #'(form ...))))))

) ; end library
