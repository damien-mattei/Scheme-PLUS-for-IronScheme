;; start.sps : runs the program given as argument in the strict mode of IronScheme (called by run-program.sh)
;; Without it , IronScheme 1.1.650 gives to a variable defined in a body by a constant (#f , a number , a character) the type of the
;; constant : {hit <+ #f} , then {hit := v} with a vector v , is an error of .NET.
(import (rnrs) (only (ironscheme) command-line with-clr-exception-handler strict-mode? load/program))
(strict-mode? #t)
(command-line (cdr (command-line))) ; the program and its arguments
(with-clr-exception-handler
 (lambda (e) (exit 1)) ; load/program has written the error of the program
 (lambda () (load/program (car (command-line)))))
