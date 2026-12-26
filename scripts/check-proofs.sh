#!/usr/bin/env bash
# Checks the AnTT models in examples/antt. It does not compile or verify any Rattle program.
#   ANTT_HOME=/path/to/rattle/antt scripts/check-proofs.sh
# Needs antt and antt-core, built in $ANTT_HOME/target/release (see README.md).
# Exit status 0: every theorem was accepted or refused as the course shows.
set -euo pipefail

: "${ANTT_HOME:?set it to the antt folder of a Rattle checkout}"
ANTT_HOME=$(cd "$ANTT_HOME" && pwd)
bin=$ANTT_HOME/target/release
for tool in antt antt-core; do
  [ -x "$bin/$tool" ] || { echo "missing: $bin/$tool" >&2; exit 2; }
done

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R "$(cd "$(dirname "$0")/.." && pwd)/examples/antt/." "$work/"
# The project files name the library where it was in our container.
for project in accepted rejected; do
  sed "s|/work/antt/lib|$ANTT_HOME/lib|g" "$work/$project/antt-project.json" > "$work/new.json"
  mv "$work/new.json" "$work/$project/antt-project.json"
done

failed=0
report() { if [ "$1" = 0 ]; then echo "ok    $2"; else echo "WRONG $2"; failed=1; fi; }

echo "== accepted: AnTT should accept everything"
code=0
(cd "$work/accepted" && ANTT_CACHE_DIR="$work/cache" "$bin/antt" check src) > "$work/accepted.txt" 2>&1 || code=$?
cat "$work/accepted.txt"
ok=1; [ $code = 0 ] && grep -q '8 declaration(s) admitted, 0 rejected, 0 with holes' "$work/accepted.txt" && ok=0
report $ok "8 declarations accepted"

echo "== the same theorems again, with both kernels"
for name in withdraw_exact fifty_minus_twenty free_money weak_claim larger_is; do
  code=0
  "$bin/antt-core" --kernel both --allow-native-ext nat --show "wallet.$name" "$work/cache" > "$work/core.txt" 2>&1 || code=$?
  ok=1; [ $code = 0 ] && grep -q 'axioms: none' "$work/core.txt" && grep -qx 'passed' "$work/core.txt" && ok=0
  report $ok "$name"
done

echo "== rejected: AnTT should refuse both claims"
code=0
(cd "$work/rejected" && "$bin/antt" check --no-cache src) > "$work/rejected.txt" 2>&1 || code=$?
cat "$work/rejected.txt"
ok=1; [ $code = 1 ] && grep -q '2 declaration(s) admitted, 2 rejected, 0 with holes' "$work/rejected.txt" && ok=0
report $ok "2 definitions accepted, 2 claims refused"
for name in no_precondition strong_claim; do
  ok=1; grep -q "TacticRefused: in \`$name\`.*the goal fails" "$work/rejected.txt" && ok=0
  report $ok "$name refused with a counterexample"
done

echo
if [ $failed = 0 ]; then echo "All results are as the course shows them."; else echo "Some results differ from the course."; fi
exit $failed
