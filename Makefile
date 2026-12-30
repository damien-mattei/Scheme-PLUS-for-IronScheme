# Scheme+ for IronScheme
#
# make       : compiles the libraries of Scheme+ (the root Scheme%2b.sls , the library (Scheme+) , and Scheme%2b/*.sls) and of
#              its parsers (SRFI-105/*.sls , SRFI-110/kernel.sls) : each one in a .dll of the directory compiled/ , that
#              IronScheme loads (without them a program runs also , but IronScheme compiles the libraries again in memory
#              at each run : 4 s instead of less than 1 s)
# make test  : the tests (tests/run-tests.sh) : each test converted , then run by IronScheme ; then the test suite of the
#              sweet-expression reader ; the known differences of IronScheme are counted apart
#              (tests/ironscheme-differences.scm)
# make examples : converts the examples (examples/Makefile)
# make clean : removes what make , the tests and the examples wrote
#
# A program in Scheme+ (curly infix) is converted by the parser (SRFI 105) , a script that runs IronScheme :
#   ./curly-infix2prefix4ironscheme program+.scm > program.sps
# and a program in sweet-expressions (SRFI 110) by ./sweet-infix2prefix4ironscheme program-sweet+.scm > program.sps
# A program in prefix Scheme+ is run by :
#   tools/run-program.sh program.sps
#
# IRONSCHEME : the directory of IronScheme 1.1 (the one of IronScheme.ConsoleCore.dll) , DOTNET : the command dotnet of .NET 9
# or later (the runtime is enough , the SDK is not needed) :
#   make IRONSCHEME=/path/to/ironscheme DOTNET=/path/to/dotnet
# they are written in .ironscheme , where the next make and all the scripts find them.

IRONSCHEME ?= $(shell sed -n 1p .ironscheme 2>/dev/null)
DOTNET ?= $(or $(shell sed -n 2p .ironscheme 2>/dev/null),dotnet)

LIBRARY_FILES := $(shell find Scheme%2b Scheme%2b.sls SRFI-105 SRFI-110 tests -name "*.sls")

all: .ironscheme compiled/.done

# the paths , checked , rewritten only when they change (then the libraries are compiled again)
.ironscheme: FORCE
	@[ -f "$(IRONSCHEME)/IronScheme.ConsoleCore.dll" ] || { echo "Scheme+ for IronScheme needs the directory of IronScheme : make IRONSCHEME=/path/to/ironscheme [DOTNET=/path/to/dotnet]" ; exit 1 ; }
	@d=$$(command -v "$(DOTNET)") || { echo "$(DOTNET) not found : make DOTNET=/path/to/dotnet" ; exit 1 ; } ; \
	  p=$$(cd "$(IRONSCHEME)" && pwd) ; d=$$(cd "$$(dirname "$$d")" && pwd)/$$(basename "$$d") ; \
	  [ "$$(cat $@ 2>/dev/null)" = "$$(printf '%s\n%s' "$$p" "$$d")" ] || printf '%s\n%s\n' "$$p" "$$d" > $@

# all the libraries together
compiled/.done: $(LIBRARY_FILES) .ironscheme tools/compile-libraries.sps tools/all-libraries.sps tools/start.sps
	tools/compile-libraries.sh
	@touch $@

test: all
	tests/run-tests.sh

examples: all
	$(MAKE) -C examples

clean:
	rm -rf compiled tests/.out examples/output_files_directory examples/benchmarks/.bench examples/benchmarks/r7rs/.bench
	rm -f .ironscheme

FORCE:

.PHONY: all test examples clean FORCE
