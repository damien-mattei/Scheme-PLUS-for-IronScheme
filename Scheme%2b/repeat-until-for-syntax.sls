;; Translated from Scheme+ for Loko Scheme (repeat-until-for-syntax.sls) for IronScheme.
;; Translated from Scheme+ for Chez Scheme (repeat-until.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ repeat-until) at expansion time (meta in Chez).

(library (Scheme+ repeat-until-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(only (Scheme+ ironscheme-datum)
	      syntax->datum)
	(Scheme+ ironscheme-compat)
	(Scheme+ nfx))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
