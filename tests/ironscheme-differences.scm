;; ironscheme-differences.scm : the known differences of IronScheme in the tests of Scheme+ (with Racket , the reference)
;; Each entry is (reason form expected actual) , the texts that (tests rackunit) writes for a failed check. A failed check
;; equal to an entry is counted as a known difference of IronScheme , not as a failure ; a check that fails with another value
;; is a failure.
;; This file is part of Scheme+ for IronScheme

;; (sin 0) : IronScheme gives 0.0 , Racket the exact 0 (R6RS lets the choice)
(inexact-sin-of-zero
 "(* (+ 3 1) (- (* 2 (+ 2 1)) (sin 0)))"
 "24"
 "24.0")

;; fx+ of R6RS takes two arguments (fx+ of Racket and of Chez takes any number) : the test applies fx+ to a list of four
;; numbers , in the user code (the annotation writes binary fixnum operations for IronScheme)
(fx+-two-arguments
 "(fx* (apply fx+ (list 1 2 3 4)) 2)"
 "20"
 "(error (\"invalid argument count, expected 2 got 4\" 1 2 3 4))")

;; (sin 0) and (exp 0) : IronScheme gives 0.0 and 1.0 , Racket the exact 0 and 1
(inexact-sin-and-exp-of-zero
 "(p28-generic -4.0 0)"
 "(0 +2.0i 2)"
 "(0.0 +2.0i 2.0)")

;; (/ x 0) , x a flonum , 0 the exact zero : Racket raises exn:fail:contract:divide-by-zero , IronScheme returns an infinity or
;; a NaN (as (/ 1.5 0.)) , with and without annotation : the check-exn of the test fails
(no-divide-by-zero-error
 "((λ () (p46-divide-on x i)))"
 "an-error"
 "no-error")
