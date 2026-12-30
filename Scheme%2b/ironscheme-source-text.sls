;; ironscheme-source-text.sls
;; IronScheme version (IronScheme 1.1)
;; The text of a program read by the parsers. A character beyond U+FFFF (an emoji , the double-struck letters) is two characters in
;; a string of IronScheme , and read-char refuses each of them , even in a comment : while a program is read they are replaced by
;; characters of the private area , U+E000 to U+E7FF , and restore-source puts them back in the datum that is read.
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

(library (Scheme+ ironscheme-source-text)

  (export open-source-text restore-source)

  (import (rnrs) (only (Scheme+ ironscheme-r7rs) open-input-string))

(define (half? c) (<= #xD800 (char->integer c) #xDFFF)) ; the half of a character , given by string-ref
(define (hidden? c) (<= #xE000 (char->integer c) #xE7FF))
(define (has? test s)
  (let ((n (string-length s)))
    (let loop ((i 0)) (and (< i n) (or (test (string-ref s i)) (loop (+ i 1)))))))

;; two characters of the private area for a character beyond U+FFFF (string->list gives it whole)
(define (hide s)
  (let loop ((l (string->list s)) (acc '()))
    (if (null? l)
	(list->string (reverse acc))
	(let ((k (- (char->integer (car l)) #x10000)))
	  (loop (cdr l)
		(if (< k 0)
		    (cons (car l) acc)
		    (cons (integer->char (+ #xE400 (mod k 1024))) (cons (integer->char (+ #xE000 (div k 1024))) acc))))))))
(define (whole c1 c2) ; the character of the two
  (integer->char (+ #x10000 (* 1024 (- (char->integer c1) #xE000)) (- (char->integer c2) #xE400))))
(define (show s)
  (let loop ((l (string->list s)) (acc '()))
    (cond ((null? l) (list->string (reverse acc)))
	  ((and (hidden? (car l)) (pair? (cdr l))) (loop (cddr l) (cons (whole (car l) (cadr l)) acc)))
	  (else (loop (cdr l) (cons (car l) acc))))))

;; a port on the text of a program
(define (open-source-text text) (open-input-string (if (has? half? text) (hide text) text)))

;; the datum x , with its characters ; the pairs without such a character are kept as they are
(define (restore-source x)
  (cond ((pair? x)
	 (let ((a (restore-source (car x))) (d (restore-source (cdr x))))
	   (if (and (eq? a (car x)) (eq? d (cdr x))) x (cons a d))))
	((string? x) (if (has? hidden? x) (show x) x))
	((symbol? x) (let ((s (symbol->string x))) (if (has? hidden? s) (string->symbol (show s)) x)))
	((vector? x) (vector-map restore-source x))
	(else x)))

) ; end library
