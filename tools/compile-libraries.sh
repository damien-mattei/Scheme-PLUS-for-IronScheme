#!/bin/bash
# Compiles the libraries of Scheme+ for IronScheme , called by make : one .dll by library in the directory compiled/
# They are written in a new directory , then moved : IronScheme must not find the old ones while it compiles (it would keep
# some of them , that do not agree with the new ones).
# The strict mode (start.sps) is for the programs : .NET can not write one of the libraries compiled with it.
D=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$D/compiled" && N=$(mktemp -d "$D/compiled/new.XXXXXX") && cd "$N" || exit 1
SCHEME_PLUS_FROM_SOURCE=1 SCHEME_PLUS_NOT_STRICT=1 "$D/tools/run-program.sh" "$D/tools/compile-libraries.sps" "$D/tools/all-libraries.sps" > log.txt 2>&1
# the exit code of IronScheme is 0 after an error of the compilation
[ -s Scheme%2b.dll ] || { cat log.txt; exit 1; }
mv -f -- *.dll log.txt "$D/compiled/" && cd "$D" && rmdir "$N"
echo "$(ls "$D"/compiled/*.dll | wc -l) libraries compiled in compiled/"
