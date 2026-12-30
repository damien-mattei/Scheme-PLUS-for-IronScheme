;; Translated from Scheme+ for Loko Scheme (return.sls) for IronScheme.
;; Translated from Scheme+ for Chez Scheme (return.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (return.rkt) for Guile.

(library (Scheme+ return)

  (export
	return
	return-rec)

  (import
	(only (rnrs) lambda quote)
	(only (ironscheme) define-fluid-syntax)
	(Scheme+ ironscheme-compat))

;; def and lambda+ bind return and return-rec with fluid-let-syntax , as in Chez : a return written in the body , or in the
;; template of another macro used in the body , is a call of the continuation. Out of def and lambda+ : an error of syntax.

(define-fluid-syntax return-rec
  (lambda (stx)
    (raise-syntax-error 'return-rec "can only be used inside def" stx)))

(define-fluid-syntax return
  (lambda (stx)
    (raise-syntax-error 'return "can only be used inside def or lambda+" stx)))

) ; end library
