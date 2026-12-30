# Makefile of the examples of Scheme+ for IronScheme
# author: Damien Mattei

# make : converts the Scheme+ files of this directory (*+.scm) in output_files_directory/ (the files *-sweet+.scm ,
#        written in sweet-expressions (SRFI 110) , with sweet-infix2prefix4ironscheme , the other ones with
#        curly-infix2prefix4ironscheme) : the programs in <name>+.sps , the library (matrix-by-vectors) of
#        matrix-by-vectors+.scm in matrix-by-vectors.sls
# make sssdyna : runs SssDyna (the subset sum problem) ; IronScheme always compiles a program , in memory , when it runs it
# make sweet   : runs example-sweet (written in sweet-expressions , SRFI 110)
# make retro   : runs the back propagation v3 (by vectors , translated from Scheme+ for Racket by the way of Guile and Chez ,
#                the library of matrices (matrix-by-vectors) , a record , a fixed seed) : the networks NOT , XOR and SINE
#                (SINE : 50000 iterations of a network 1-70-70-1 , some minutes)
# make clean
# Scheme+ for IronScheme is in the directory SCHEME_PLUS_FOR_IRONSCHEME (make there first : it compiles its libraries and
# writes in .ironscheme the IronScheme to use) :
#   make SCHEME_PLUS_FOR_IRONSCHEME=/path/to/Scheme+/for/IronScheme
# The benchmarks are in benchmarks/ (benchmarks/run-benchmarks.sh).

SHELL := /bin/bash

# the directory of Scheme+ for IronScheme
SCHEME_PLUS_FOR_IRONSCHEME = ..
SP := $(abspath $(SCHEME_PLUS_FOR_IRONSCHEME))

PARSER = $(SP)/curly-infix2prefix4ironscheme
SWEET_PARSER = $(SP)/sweet-infix2prefix4ironscheme
RUN = $(SP)/tools/run-program.sh

# sub directory where the converted files are written
MODULE_DIRECTORY = output_files_directory

# the libraries of the directory (found by IronScheme in the file of their name)
export IRONSCHEME_LIBRARY_PATH = $(abspath $(MODULE_DIRECTORY))

# the programs (the other Scheme+ files of the directory are libraries)
RETRO = backpropagation_Nhidden_layers_matrix_v3_by_vectors4ironscheme+
PROGRAMS = SssDyna+ example-sweet+ $(RETRO)
LIBRARY = $(MODULE_DIRECTORY)/matrix-by-vectors

all: $(LIBRARY).sls $(addprefix $(MODULE_DIRECTORY)/,$(addsuffix .sps,$(PROGRAMS)))

$(MODULE_DIRECTORY):
	mkdir $@

# an empty file after an error would stop the next calls of make
.DELETE_ON_ERROR:

# the library of the matrices : (matrix-by-vectors) in the file of its name
$(LIBRARY).sls: matrix-by-vectors+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# a file in sweet-expressions (the rule with the shorter stem is chosen by make)
$(MODULE_DIRECTORY)/%-sweet+.sps: %-sweet+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(SWEET_PARSER) $< > $@

$(MODULE_DIRECTORY)/%+.sps: %+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

sssdyna: $(MODULE_DIRECTORY)/SssDyna+.sps
	$(RUN) $<

sweet: $(MODULE_DIRECTORY)/example-sweet+.sps
	$(RUN) $<

retro: $(MODULE_DIRECTORY)/$(RETRO).sps $(LIBRARY).sls
	$(RUN) $<

clean:
	rm -rf output_files_directory

.PHONY: all clean sssdyna sweet retro
