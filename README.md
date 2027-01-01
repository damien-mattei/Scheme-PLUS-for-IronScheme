<body>
  <p>
      <br>
  </p>
  <div align="center">
    <br>
  </div>
  <div align="center"><img moz-do-not-send="true" src="Scheme+io_fichiers/Scheme+.png" title="by Damien MATTEI"
        alt="Scheme+" width="290" height="65"></div>
    <h2 style="text-align: center;"><span style="color: #00cccc;"><i>Enhancing
          Scheme (and Lisp-like) language. </i></span></h2>
    <h2 style=" text-align: center;">Damien Mattei<br>
    </h2>
    <p style="text-align: center;"><i><br>
      </i></p>
    <p style="text-align: center;"><i>"Doubts are such tiny things. A mind with
        no room for doubts must have no room for thoughts either."</i> -<a href="https://www.ics.uci.edu/%7Epattis/"
        target="_blank">R. Patti</a></p>
    <p style="text-align: center;"><br>
    </p>
    <h1 style="text-align: center;"><b><span style="color: #000099;">Scheme+</span></b><b><span
          style="color: #999999;"> <font size="+2">version 24.0 for IronScheme<br>
          </font></span></b></h1>
    <p><br>
    </p>
    <p><b>Documentation:</b> the API of Scheme+ for IronScheme is almost identical to the one of Scheme+ for Racket ,
    see the <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html" target="_blank">documentation of Scheme+ for Racket</a>.
    The differences are listed below (mainly : &lt;- and := only assign , a variable is defined with &lt;+ , and the
    programs are converted by a parser before IronScheme runs them).</p>
    <p><b>Other versions:</b> Scheme+ for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket" target="_blank">Racket</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Guile" target="_blank">Guile</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kawa" target="_blank">Kawa</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chicken" target="_blank">CHICKEN</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Chez Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gambit" target="_blank">Gambit</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-MIT" target="_blank">MIT Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Loko" target="_blank">Loko Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gauche" target="_blank">Gauche</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Larceny</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-s7" target="_blank">s7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gerbil" target="_blank">Gerbil</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Cyclone" target="_blank">Cyclone</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Sagittarius</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chibi" target="_blank">Chibi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Skint" target="_blank">Skint</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kaappi" target="_blank">Kaappi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Mosh" target="_blank">Mosh</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Ypsilon" target="_blank">Ypsilon</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-TR7" target="_blank">TR7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Scheme48" target="_blank">Scheme48</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Foment" target="_blank">Foment</a> and for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Picrin" target="_blank">Picrin</a>.</p>

<h2><u>Version 24.0:</u></h2>
<p>The first version of Scheme+ for <a href="https://github.com/IronScheme/IronScheme" target="_blank">IronScheme</a> , the R6RS
Scheme of Llewellyn Pritchard , that compiles to the bytecode of <b>.NET</b> , with the changes prepared for the version 24.0 of the
other versions (their last release is the 23) : the libraries of Scheme+ and the parsers are translated from
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Scheme+ for Larceny</a> , with the same features : infix with operator precedence (Pratt parser) , chained
comparisons that evaluate a middle operand once ({0 &lt; f(x) &lt;= 3}) , superscripts , postfix , square brackets and slices , def
with return , overloading , declare-literal , the pragmas CARE-OF-QUOTES-ON / CARE-OF-QUOTES-OFF , the type annotation and the
translation of the loops for , while and do ... while of Scheme+ (LOOPS-OFF / LOOPS-ON) , the sweet-expressions (SRFI 110).</p>
<p>IronScheme has syntax-case and fluid-let-syntax , as Chez : def , def-function and lambda+ bind return as in Scheme+ for
Chez.</p>
<p>In a region ANNOTATION-ON , the variables of the do of R7RS have the type of their initial value , as those of let : no
<code>(type ...)</code> is needed in the body of the loop :</p>
<pre>
(define (sum-of-squares n)
  (type &#8469; n)
  (do ((k 0 {k + 1})
       (x 0.5 {x + 1.0})
       (sum 0.0 {sum + x * x}))
      ({k = n} sum)))
</pre>
<p>A variable keeps the type of its initial value ; when it changes , the programmer writes its type in the body of the loop , before
its use : <code>(type integer? p)</code> for a product that becomes greater than a fixnum , and for a sum of floats <code>0.0</code>
as initial value , not <code>0</code>.</p>
<p><b>The fixnums of IronScheme have 32 bits</b> (from -2147483648 to 2147483647) : a variable declared <code>fixnum?</code> or
<code>&#8469;</code> whose value goes beyond stops the program with the error <i>arithmetic overflow</i>. Declare it
<code>integer?</code> , or do not annotate it : the generic operations go on with big integers.</p>

<h3>Requirements and build</h3>
<p><b>IronScheme 1.1</b> (developed and tested with the version 1.1.650 , on .NET 10 , x86-64 , under <b>Linux</b>) and the runtime of
<b>.NET</b> (9 or later) : the SDK is not needed. In the directory of Scheme+ for IronScheme :</p>
<pre>
make IRONSCHEME=/path/to/ironscheme DOTNET=/path/to/dotnet
</pre>
<p>IRONSCHEME is the directory of IronScheme.ConsoleCore.dll , DOTNET the command dotnet (not needed when it is in the PATH). make
writes them in .ironscheme (the scripts of the parsers , of the tests and of the examples use it , and the next calls of make too) ,
and compiles the 96 libraries of Scheme+ , of its parsers and of its tests in the directory compiled/ (about 16 s) : each one in a .dll ,
that IronScheme loads. When a library is modified , make compiles all of them again. <b>make clean</b> removes what make , the
tests and the examples wrote.</p>

<h3>Converting and running a program</h3>
<p><b>The programs are converted by the parser curly-infix2prefix4ironscheme</b> , then run. &lt;dir&gt; is the
directory of Scheme+ for IronScheme :</p>
<pre>
&lt;dir&gt;/curly-infix2prefix4ironscheme program+.scm &gt; program.sps

&lt;dir&gt;/tools/run-program.sh program.sps argument ...
</pre>
<p>tools/run-program.sh gives the directory of Scheme+ and its compiled libraries to IronScheme (options -I) , and /dev/null as
standard input. IronScheme compiles the program in memory at each run. The other directories of libraries are given by
<code>IRONSCHEME_LIBRARY_PATH</code> (separated by :).</p>
<p>A program begins with <code>(import (rnrs) (Scheme+))</code>. The options of the parser : <b>--verbose</b> ,
<b>--help</b>. The comments are not copied into the converted file. The parser gives the same code as the parser of
Racket (curly-infix2prefix4racket.rkt) , checked on 46 programs of Scheme+ in curly infix , and on
their 21 programs with the type annotation , before the final pass of IronScheme :</p>
<ul>
<li><b>the imports</b> : R6RS refuses two bindings for one name , the names given by the libraries of Scheme+ (define , if
, do , when , unless , break ...) are excluded from the other imports (<code>(except (rnrs) define do if ...)</code>) ,
except those of the same binding ; the names that the program defines and the imported names that it overloads are
excluded too ;</li>
<li><b>the bodies</b> : an expression before a definition , in a body of procedure , is made a definition
(<code>(define scheme+-dummy-1 (begin expr (if #f #f)))</code>) ;</li>
<li>the literal vectors are quoted ; the keywords #:k of Racket are symbols (IronScheme refuses #:) ;</li>
<li>the operations fx+ , fx* and fx- with more than two arguments are written with two (R6RS : fx+ and fx* take two
arguments , fx- one or two) ;</li>
<li>the names that the reader of IronScheme refuses (<code>+&gt;</code> , <code>-&lt;</code> , <code>+=</code> ...) are written with
the <code>\x2b;</code> of R6RS : the program uses them as usual.</li>
</ul>
<p>Example :</p>

<pre>
(import (rnrs) (Scheme+))

(def (g n)
  (when {n &gt; 2} (return 'big))
  'small)

{v &lt;+ (vector 1 2 3)}
{v[0] &lt;- 9}
(display (list {3 * 2 + 1} (g 5) v {v[1 :]} {2 ** 10}))
</pre>
<p>displays <code>(7 big #(9 2 3) #(2 3) 1024)</code>.</p>

<h3 id="type-annotation">The type annotation</h3>
<p>In a region ANNOTATION-ON , with the forms <code>(type flonum? x)</code> , <code>(type fixnum? i)</code> ... , the
annotation of Scheme+ (the same as in Racket) specializes the operations : {x * y} of two flonums , {i + 1} of a
fixnum , v[i] of a vector ... into the operations of R6RS on flonums and fixnums (fl+ fl* fl- fl/ flsqrt flexp ... ,
fx+ fx* fxquotient fxmodulo ...) , with the names of Racket and Chez where R6RS has other ones (fl&lt; , fx= ... are given by
(Scheme+)). A value that is not a number is an error of IronScheme ; but
a fixnum given to an operation on flonums is converted , and a flonum given to an operation on fixnums is rounded , without an
error.</p>
<p>For example :</p>
<pre>
(define (horner x)
  (type flonum? x)
  {1.0 + x * {2.0 + x * 3.0}})
</pre>
<p>is converted into :</p>
<pre>
(define (horner x)
  (fl+ 1.0 (fl* x (fl+ 2.0 (fl* x 3.0)))))
</pre>
<p>In a region ANNOTATION-ON the parser translates also the loops for , while and do ... while of Scheme+ , whose
variables are modified by an assignment at each turn , into loops with arguments , as the do of R7RS (SRFI-105/loops) :
see <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html#%28part._loops-annotation%29" target="_blank">the manual</a>.
The test <code>tests/test-loops+.scm</code> (29 checks).</p>
<p>The generic arithmetic of IronScheme is slow on the flonums : the annotation counts more here than in the other Schemes. On the
benchmarks of Scheme+ (<b>examples/benchmarks/run-benchmarks.sh</b>) , the programs on flonums , on matrices and on trapezoids are
more than 10 times faster with it. The program on integers (Syracuse) is not faster : its numbers go beyond 32 bits , they are not
annotated , and quotient and remainder of (rnrs r5rs) are slow in IronScheme (use fxquotient and fxremainder , or div and mod). All the
versions give the same results.</p>

<h3 id="sweet-expressions">Sweet-expressions (SRFI 110)</h3>
<p>A program can be written with the indentation instead of the parenthesis , as with
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket/tree/main/SRFI-110" target="_blank">SRFI 110 for Racket</a> (its reader is
translated for IronScheme : SRFI-110/kernel.sls) , with the curly infix and all of Scheme+ , the type annotation included.
It is converted by the parser sweet-infix2prefix4ironscheme , with the same options (--verbose , --help) :</p>
<pre>
&lt;dir&gt;/sweet-infix2prefix4ironscheme program-sweet+.scm &gt; program.sps
</pre>
<p>Example :</p>

<pre>
import (rnrs) (Scheme+)

define (fib n)
  if {n &lt; 2}
    n
    {fib{n - 1} + fib{n - 2}}

display fib(25)
</pre>
<p>is <code>(import (rnrs) (Scheme+)) (define (fib n) (if (&lt; n 2) n (+ (fib (- n 1)) (fib (- n 2))))) (display (fib 25))</code>.
An empty line ends an expression. As specified by SRFI 110 , a directive written alone at the beginning of a line
changes the reading from the next datum : <code>#!curly-infix</code> reads the rest of the file with the rules of SRFI
105 , <code>#!sweet</code> goes back to the sweet-expressions , <code>#!no-sweet</code> reads with the read of IronScheme. The
parser gives the same code as the one of SRFI 110 for Racket , checked on 9 programs (and the 7 annotated ones , with
the annotation). The Makefile of examples/ converts the files named *-sweet+.scm with this parser , the other ones with
curly-infix2prefix4ironscheme.</p>

<h3>Differences with Scheme+ for Racket</h3>
<ul>
<li><b>&lt;- and := only assign</b> (set!) , they never define a variable : a variable is defined with <b>&lt;+</b> (or
define , declare). In Racket := and &lt;- define a name not yet bound. The parser writes a warning on stderr for an
assignment to a name defined nowhere in the program.</li>
<li>The procedures known by the infix parser (a procedure is not an operand) are those of IronScheme and of (Scheme+).</li>
<li>The overloaded operator gets its original from the current binding of its name , from (rnrs) for a name of R6RS , or
from a library given by its name : <code>(overload-operator * (rnrs) multiply-matrix-matrix (matrix? matrix?))</code>.</li>
<li><b>error is the one of R6RS</b> : its first argument names the procedure ,
<code>(error 'dim-matrix "not a matrix" M)</code>.</li>
<li>R6RS has no keywords (#:nbiter , #!key) : the examples name the arguments by quoted symbols
(<code>(make-BackPropagationNetwork 'nbiter 5000 ...)</code>).</li>
<li>The records are those of R6RS (define-record-type with fields).</li>
<li>The arrays of SRFI 25 (make-array , shape , array-ref ...) , that the square brackets read , are given by
(Scheme+).</li>
<li>No source locations (the converted file is a new file).</li>
</ul>

<h3>Rules of IronScheme</h3>
<ul>
<li><b>Errors of .NET</b> : in the annotated code , a value of a wrong type or an index out of a vector is an exception of .NET (the
operations on flonums and on fixnums , and the square brackets of a vector) , that <code>guard</code> does not catch : use
<code>with-clr-exception-handler</code> of the library (ironscheme). The errors of the generic operations are caught by
<code>guard</code>.</li>
<li><b>The continuations of call/cc only go out</b> : enough for return , break and continue ; a program that enters again into a
continuation (generators , coroutines) does not work.</li>
<li><b>The strict mode</b> : IronScheme 1.1.650 (<a href="https://github.com/IronScheme/IronScheme/issues/182"
target="_blank">issue 182</a>) gives to a variable defined in a body by a constant (<code>#f</code> , a number , a
character) the type of this constant , and <code>{hit &lt;+ #f}</code> followed by <code>{hit := v}</code> , v a vector , is an error of
.NET. tools/run-program.sh runs the programs in the strict mode of IronScheme (<code>strict-mode?</code> of the library
(ironscheme)) , that does not do it. Some annotated programs are faster without it :
<code>SCHEME_PLUS_NOT_STRICT=1 tools/run-program.sh program.sps</code> , when no variable is defined by such a constant and then
assigned to a value of another type.</li>
<li><b>The strings given by string-append , substring and string-copy can not be modified</b> by string-set! :
<code>string-copy</code> of the library (Scheme+ ironscheme-r7rs) gives a string that can be.</li>
<li><b>A program is R6RS</b> : it imports (rnrs) , not (scheme base). The library (Scheme+ ironscheme-r7rs) gives the procedures of
R7RS that Scheme+ and its examples use (current-jiffy , vector-append , make-parameter , define-values ...).</li>
<li><b>The files of libraries</b> : the character + of a name of library is written %2b in the name of its file
(<code>Scheme%2b/nfx.sls</code> is the library (Scheme+ nfx)).</li>
<li><b>An assignment used as a test</b> , <code>(if (set! x v) a b)</code> or <code>(and (set! x v) x)</code> , is lost by IronScheme
1.1.650 (<a href="https://github.com/IronScheme/IronScheme/issues/181" target="_blank">issue 181</a>) : the assignments of
Scheme+ , &lt;- and := , do not have this problem.</li>
<li><b>A library that overloads an operator excludes it from its imports</b> : the overload then defines a new binding ,
that the library can export and the programs import (instead of the one of R6RS) :
<pre>
(library (matrix-by-vectors)
  (export * · ...)
  (import (except (rnrs) *)
          (except (Scheme+) ·))
  ...
  (overload-operator * (rnrs) multiply-matrix-matrix (matrix-vect? matrix-vect?))
  (overload-operator * multiply-matrix-vector (matrix-vect? vector?))
  ...)
</pre>
The next overloads of a name add to its overloaded procedure , without assigning the name (an exported variable can not
be assigned in R6RS).</li>
<li><b>In a program , the overload of an imported name (as + , * or length) defines a new binding of the program</b> ,
as in Racket and Guile : the final pass of the parser excludes the name from the imports.</li>
<li>Differences with Racket found by the tests : the generic division of a flonum by the exact 0 (<code>(/ 1.5 0)</code>)
is an infinity or a NaN , not an error ; <code>(sin 0)</code> and <code>(exp 0)</code> are 0.0 and 1.0 ; fx+ applied to more than two
arguments is an error (R6RS).</li>
</ul>

<h3>Tests</h3>
<p><b>make test</b> (or tests/run-tests.sh) converts and runs the tests of Scheme+ , translated for IronScheme , the test written in
sweet-expressions tests/sweet-expressions-sweet+.scm (converted by sweet-infix2prefix4ironscheme) , then the test suite of the
sweet-expression reader of the <a href="https://sourceforge.net/p/readable/code" target="_blank">Readable project</a>
(tests/run-sweet-testsuite.sps , 449 tests : in the strict SRFI 105 mode the 449 pass ; 7 more tests are not run , their expected
results are not readable by the read of IronScheme ; in the mode of Scheme+ 442 pass , the 7 others are the curly brackets read as
infix with precedence , as in the other versions). The checks of rackunit are counted by the library (tests rackunit) of
tests/rackunit.sls , each failed check is displayed with its expected and actual values. 825 checks : 815 pass ; the 10 others are the
known differences of IronScheme , listed with their reasons in
<a href="tests/ironscheme-differences.scm">tests/ironscheme-differences.scm</a> and counted apart : a check that fails with another
value is a failure.</p>

<h3>Examples</h3>
<p>In <a href="examples">examples/</a> , converted by <b>make</b> (the <a href="examples/Makefile">Makefile</a>)
, or by <b>make examples</b> in the directory of Scheme+ for IronScheme : the converted files are in
output_files_directory/.</p>
<ul>
<li><a href="examples/SssDyna%2B.scm">SssDyna+.scm</a> : the subset sum problem by dynamic programming (an array of
SRFI 25) , <b>make sssdyna</b>.</li>
<li><a href="examples/example-sweet%2B.scm">example-sweet+.scm</a> : a small program written with the sweet-expressions
(SRFI 110) and the type annotation (the sieve of Eratosthenes , Fibonacci , a product of matrices , Newton ...) ,
<b>make sweet</b>.</li>
<li><a href="examples/backpropagation_Nhidden_layers_matrix_v3_by_vectors4ironscheme%2B.scm">backpropagation_Nhidden_layers_matrix_v3_by_vectors4ironscheme+.scm</a>
: the neural network with N hidden layers and its back propagation , translated from Scheme+ for Racket (by the way of
Guile and Chez) , with the library <a href="examples/matrix-by-vectors%2B.scm">(matrix-by-vectors)</a> (* and ·
overloaded for the matrices , the square brackets of the matrices overloaded in the library and used by the program) and
the type annotation : the network is a record built by a procedure with named arguments
(<code>(make-BackPropagationNetwork 'nc #(1 2 1) 'nbiter 5000 ...)</code>) , its methods are procedures , with the
random numbers of IronScheme , the library (ironscheme random) , and a fixed seed : the results are the same at each run.
<b>make retro</b>.</li>
<li><a href="examples/benchmarks">benchmarks/</a> : the benchmarks of Scheme+ , <b>./run-benchmarks.sh</b> (see
<a href="#type-annotation">The type annotation</a>) , and <a href="examples/benchmarks/r7rs">r7rs/</a> , twelve programs of the R7RS
benchmarks written in Scheme and in Scheme+.</li>
</ul>
  </body>
