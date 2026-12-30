;; Translated from Scheme+ for Loko Scheme (condx-for-syntax.sls) for IronScheme.
;; Translated from Scheme+ for Chez Scheme (condx.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ condx) at expansion time (meta in Chez).

(library (Scheme+ condx-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(only (Scheme+ ironscheme-datum)
	      syntax->datum)
	(Scheme+ ironscheme-compat))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
