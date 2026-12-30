;; Translated from Scheme+ for Loko Scheme (little-greater-or-equal.sls) for IronScheme.
;; Translated from Scheme+ for Chez Scheme (little-greater-or-equal.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (little-greater-or-equal.rkt) for Guile.



(library (Scheme+ little-greater-or-equal)

  (export
	≤
	≥)

  (import
	(only (rnrs)
	      <= >= define ... _)
	(Scheme+ ironscheme-compat))


  

  ;; {3 ≤ 4}
  ;; #t

  ;; {3 ≤ 4 ≤ 5}
  ;; #t
  (define ≤ <=)

  (define ≥ >=)

) ; end library
