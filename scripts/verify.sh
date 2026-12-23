#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
sha256sum --quiet -c verification/SHA256SUMS
bash scripts/build.sh
cd lean
lake build Ariadne
# six to ten legs under the single definition Ariadne.GracefulSpider
lake build AlphaSupply.Unified
lake env lean Ariadne/Verify/Axioms.lean
lake env lean AlphaSupply/Axioms.lean
cd ..
bash scripts/build-11.sh
