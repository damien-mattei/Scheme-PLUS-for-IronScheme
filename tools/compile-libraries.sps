;; compiles the libraries imported by the program given as argument : one .dll by library , in the current directory
(import (rnrs) (rnrs programs) (only (ironscheme) compile compile-to-current-directory?))
(compile-to-current-directory? #t)
(compile (cadr (command-line)))
