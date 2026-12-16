#!/usr/bin/env bash
# Build the whole development from source and print the axioms of the final theorem.
#
# Requirements: elan (it installs Lean 4.24.0 as pinned in lean/lean-toolchain), git,
# network access for the Mathlib build cache, and about 16 GB of memory.
# On 4 cores the build takes roughly 1.5-2 hours.
#
# A plain `lake build` of everything runs one job per core, but the largest certificate
# modules need several GB each during kernel checking (the three-leg certificates for
# longest leg 23 and 24, and the certificate and walk modules of the finite bridge).
# They are therefore built in small batches here.
set -euo pipefail
cd "$(dirname "$0")/../lean"

echo "== checking sources for forbidden constructs"
if grep -rnE '\bsorry\b|native_decide|^[[:space:]]*axiom[[:space:]]|\badmit\b|\bunsafe\b' \
     --include='*.lean' R02 Ariadne AlphaSupply; then
  echo "forbidden construct found" >&2; exit 1
fi

echo "== Mathlib build cache"
lake exe cache get

echo "== three-leg supply: finite certificates (2 modules at a time)"
A=(); for c in $(seq 7 20); do A+=(Ariadne.AInfinity.Finite.C$(printf %02d "$c")); done
for ((i=0; i<${#A[@]}; i+=2)); do lake build "${A[@]:i:2}"; done
# longest leg 21-24: one module at a time (C23 runs out of memory when paired)
for c in 21 22 23 24; do lake build Ariadne.AInfinity.Finite.C$c; done

echo "== reduction (R02), three-leg supply, A2, A3 and the infinite range of A4"
lake build R02 AlphaSupply.Final AlphaSupply.Routers

echo "== router families of the finite bridge"
F=(); for i in $(seq 0 15); do F+=(AlphaSupply.FBF$i); done
lake build "${F[@]}"

echo "== finite bridge: data"
D=(); for n in $(seq 13 71); do D+=(AlphaSupply.FBD$n); done
lake build AlphaSupply.FBBase "${D[@]}"

echo "== finite bridge: certificates and coverage walks (3 modules at a time)"
T=(); for n in $(seq 13 71); do T+=(AlphaSupply.FBC$n AlphaSupply.FBW$n); done
for ((i=0; i<${#T[@]}; i+=3)); do lake build "${T[@]:i:3}"; done

echo "== finite bridge: router instances (4 modules at a time)"
I=(); for n in $(seq 13 71); do I+=(AlphaSupply.FBI$n); done
for ((i=0; i<${#I[@]}; i+=4)); do lake build "${I[@]:i:4}"; done

echo "== final theorem"
lake build AlphaSupply.FiniteBridge AlphaSupply.Complete

echo "== statements and axioms"
lake env lean AlphaSupply/AxiomsComplete.lean
