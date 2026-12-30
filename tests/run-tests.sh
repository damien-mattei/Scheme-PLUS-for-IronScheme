#!/bin/bash
# run-tests.sh : the tests of Scheme+ for IronScheme
# each tests/<name>+.scm (Scheme+) is converted by curly-infix2prefix4ironscheme (sweet-infix2prefix4ironscheme for the files
# <name>-sweet+.scm , written in sweet-expressions) , then run by IronScheme , 4 tests at the same time ; the failed checks are
# printed (tests/rackunit.sls) , then the counts of each test ; the known differences of IronScheme
# (tests/ironscheme-differences.scm) are counted apart. Then the test suite of the sweet-expression reader
# (run-sweet-testsuite.sps) when all the tests are run.
# Usage : tests/run-tests.sh [name ...]   (default : all the tests)
R=$(cd "$(dirname "$0")/.." && pwd)
OUT=$R/tests/.out
mkdir -p "$OUT"
export R OUT
one() {
  local n=$1 parser
  if [ "$n" = run-sweet-testsuite ]; then
    cd "$R/tests" && "$R/tools/run-program.sh" run-sweet-testsuite.sps
    return
  fi
  case $n in *-sweet) parser=sweet-infix2prefix4ironscheme ;; *) parser=curly-infix2prefix4ironscheme ;; esac
  cd "$R/tests" || return 1
  "$R/$parser" "$n+.scm" > "$OUT/$n.sps" 2> "$OUT/$n.err" || { echo "$n : conversion failed" ; tail -5 "$OUT/$n.err" ; return 1 ; }
  "$R/tools/run-program.sh" "$OUT/$n.sps"
}
run() { one "$1" > "$OUT/$1.out" 2>&1; echo $? > "$OUT/$1.exit"; }
export -f one run
names="$*"
[ -z "$names" ] && names="$(cd "$R/tests" && ls *+.scm | sed 's/+\.scm$//') run-sweet-testsuite"
echo $names | tr ' ' '\n' | xargs -P 4 -I{} bash -c 'run {}'
status=0
for n in $names; do
  if [ "$n" = run-sweet-testsuite ]; then grep "tests ," "$OUT/$n.out" || cat "$OUT/$n.out"; else cat "$OUT/$n.out"; fi
  [ "$(cat "$OUT/$n.exit")" = 0 ] || { echo "$n : exit code $(cat "$OUT/$n.exit")"; status=1; }
done
exit $status
