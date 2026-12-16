#!/usr/bin/env bash
# Restore the standalone verifier covered by the preprint's SHA256SUMS.
set -euo pipefail
dest=${1:?Provide a new output directory}
mkdir -- "$dest"
dest=$(cd "$dest" && pwd)
cd "$(dirname "$0")/.."
v=verification/8-10-legs
echo "76ae934ead8056592d8fe06d8eb565810c0d542088db19a3f6e16147523e7d35  $v/SHA256SUMS" | sha256sum -c -
cp "$v"/{SHA256SUMS,LICENSE} "$dest/"
while read -r hash path; do
  case "$path" in
    lean/lakefile.toml|lean/lake-manifest.json) src="$v/$path" ;;
    *) src="$path" ;;
  esac
  mkdir -p "$dest/$(dirname "$path")"
  cp "$src" "$dest/$path"
done < "$v/SHA256SUMS"
cp -R papers/8-10-legs "$dest/paper"
(cd "$dest" && sha256sum --quiet -c SHA256SUMS)
