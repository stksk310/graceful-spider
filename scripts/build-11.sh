#!/usr/bin/env bash
# Build the eleven-leg proof (lean/Eleven) and print the axioms of its final theorems.
#
# Run scripts/build.sh first. The generated modules need up to about 4 GB each during
# kernel checking, so they are built in small batches, as in scripts/build.sh.
set -euo pipefail
cd "$(dirname "$0")/../lean"

echo "== checking the eleven-leg sources for forbidden constructs"
if grep -rnE '\bsorry\b|native_decide|^[[:space:]]*axiom[[:space:]]|\badmit\b|\bunsafe\b' \
     --include='*.lean' Eleven Eleven.lean; then
  echo "forbidden construct found" >&2; exit 1
fi

batch() { # batch SIZE MODULE...: build the modules SIZE at a time
  local n=$1; shift
  while (($#)); do
    local b=("${@:1:n}"); shift "${#b[@]}"
    lake build "${b[@]/#/Eleven.}"
  done
}

lake build AlphaSupply.Unified

echo "== long legs: case-split trees (2 modules at a time)"
batch 1 Cut LinkBase TreeFixed TreeFree
batch 2 TreeFixed0 TreeFree0 TreeFree1 TreeFree2 TreeFree3
batch 1 TreeFixedWin TreeFreeWin

echo "== long legs: translation to the row conditions"
batch 3 LinkA LinkB{0,1,2,3,4,5,7,8,9,10} LinkC{44,45,46}
batch 1 LongCover

echo "== seven legs with lengths from 2 to 20 (3 modules at a time)"
batch 1 Sym Lane Enum Loop SevenForms
batch 3 SevenTab{0,1,2,3}
batch 1 SevenTab
batch 3 SevenDir{0,1,2,3} SevenBlk{0,1,2,3,4,5,6,7,8,9,10,11}
batch 1 SevenDirect Seven

echo "== fourth leg at most 12, and all legs at most 12"
batch 3 A4Small A5Part{0,1,2,3,4,5}
batch 1 Mid Short

echo "== final theorem"
batch 1 Graceful11 Graceful6to11
lake build Eleven

echo "== statements and axioms"
lake env lean Eleven/Axioms.lean
