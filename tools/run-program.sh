#!/bin/bash
# Runs a program of IronScheme with the libraries of Scheme+ : tools/run-program.sh program.sps [argument ...]
# The IronScheme and the .NET used are those of make , written in .ironscheme ; the environment variables IRONSCHEME (the
# directory of IronScheme) and DOTNET (the command dotnet) replace them.
# SCHEME_PLUS_FROM_SOURCE=1 : without the compiled libraries.
# SCHEME_PLUS_NOT_STRICT=1 : without the strict mode of IronScheme (see start.sps) , sometimes faster.
# IRONSCHEME_LIBRARY_PATH : other directories of libraries , separated by :
D=$(cd "$(dirname "$0")/.." && pwd)
IRONSCHEME=${IRONSCHEME:-$(sed -n 1p "$D/.ironscheme" 2>/dev/null)}
DOTNET=${DOTNET:-$(sed -n 2p "$D/.ironscheme" 2>/dev/null)}
[ -f "$IRONSCHEME/IronScheme.ConsoleCore.dll" ] || { echo "IronScheme not found : run make first in $D" >&2; exit 1; }
options=(-I "$D")
[ -z "$SCHEME_PLUS_FROM_SOURCE" ] && options+=(-I "$D/compiled")
IFS=: read -r -a others <<< "$IRONSCHEME_LIBRARY_PATH"
for d in "${others[@]}"; do [ -n "$d" ] && options+=(-I "$d"); done
start=("$D/tools/start.sps")
[ -n "$SCHEME_PLUS_NOT_STRICT" ] && start=()
export DOTNET_CLI_TELEMETRY_OPTOUT=1
exec "${DOTNET:-dotnet}" "$IRONSCHEME/IronScheme.ConsoleCore.dll" "${options[@]}" "${start[@]}" "$@" < /dev/null
