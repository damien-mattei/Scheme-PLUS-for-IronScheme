;; Translated from Scheme+ for Loko Scheme (factorial.sls) for IronScheme.
;; Translated from Scheme+ for Chez Scheme (factorial.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (factorial.rkt) for Guile.

(library (Scheme+ factorial)

  (export
	!)

  (import
	(only (rnrs)
	      * - = define if ... _)
	(Scheme+ ironscheme-compat))

  


(define (! n)
  (if (= n 0)
      1
      (* n (! (- n 1)))))

) ; end library
