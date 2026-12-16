# Graceful spiders with six to ten legs

Lean 4 proofs that every spider with **six, seven, eight, nine or ten legs** of arbitrary positive integer lengths is graceful. The length of a leg is measured in edges. The hub label is unrestricted.

## Main theorem

```lean
theorem AlphaSupply.Unified.graceful6to10 {n : ℕ} (hn : 6 ≤ n ∧ n ≤ 10)
    (l : Fin n → ℕ) (hl : Ariadne.Positive l) : Ariadne.GracefulSpider l
```

The theorem is in [lean/AlphaSupply/Unified.lean](lean/AlphaSupply/Unified.lean). Here `l i` is the length of leg `i`, and `Ariadne.Positive l` says that every leg has positive length. The statement rests on the definitions in [lean/Ariadne/Core/Spider.lean](lean/Ariadne/Core/Spider.lean) and [lean/Ariadne/Core/CompositionSpec.lean](lean/Ariadne/Core/CompositionSpec.lean). The vertices of the spider are the hub and the pairs (leg, depth), and each non-hub vertex is joined to its parent. `Ariadne.GracefulSpider l` says that there is a vertex labeling whose labels are exactly `0, …, q` and whose edge labels `|f(u) − f(v)|` are exactly `1, …, q`, where `q` is the total number of edges. The theorem depends only on the axioms `propext`, `Classical.choice` and `Quot.sound`.

The proofs for each number of legs are:

| Legs | Theorem | Manuscript |
| --- | --- | --- |
| 6 | [Ariadne.Six.six_graceful](lean/Ariadne/Six/Main.lean) | [Proof book · Japanese](papers/6-7-legs/PROOF_BOOK_JA.pdf) |
| 7 | [Ariadne.Seven.seven_graceful](lean/Ariadne/Seven/Main.lean) | [Proof book · Japanese](papers/6-7-legs/PROOF_BOOK_JA.pdf) |
| 8–10 | [graceful810_complete](lean/AlphaSupply/Complete.lean) | [Preliminary manuscript · English](papers/8-10-legs/main.pdf) |

The eight- to ten-leg proof uses the definition `Spider.Graceful` of [lean/R02/Graph.lean](lean/R02/Graph.lean). That definition accepts any presentation built from the canonical spider by joining hubs, adding unit legs and permuting legs. [Unified.lean](lean/AlphaSupply/Unified.lean) proves that every such presentation is isomorphic to the indexed spider with the same multiset of leg lengths. This carries `graceful810_complete` over to `Ariadne.GracefulSpider` (`AlphaSupply.Unified.graceful810`).

## Verification

Run `bash scripts/verify.sh` from this checkout on Linux with Bash, GNU coreutils, Git, and elan. The project pins Lean 4.24.0 and Mathlib v4.24.0. The first run downloads dependencies and the Mathlib cache. The finite cases can take considerable time and memory. The script batches the largest modules for a four-core, 16 GB machine.

The Lean sources of this repository are identified by the Git tree hash of `lean/`, printed by `git rev-parse HEAD:lean`; for this snapshot it is `aecea539f5cef42df58960f37bb18824ebe6fdcb`. The verification record is as follows.

1. A fresh clone of an earlier snapshot was built with `scripts/verify.sh` on a machine with four cores and 16 GB of memory ([log](verification/logs/full_build_fresh_clone.log.gz)). Its `lean/` tree, `2793fab547ad67c459d968f1689c8a5d2476d2f5`, differs from the present one only by the absence of `lean/AlphaSupply/Unified.lean`, and its `scripts/verify.sh` lacked the line that builds that file. The run finished in 5,948 seconds with no errors; the peak memory use was about 13.5 GB, and Mathlib came from its official cache. Every `#print axioms` line in the log lists a subset of `propext`, `Classical.choice` and `Quot.sound`.
2. The present `lean/` and `scripts/` trees were then checked out in the same directory, and `scripts/verify.sh` was run again; it built `Unified.lean` and finished without errors ([log](verification/logs/rebuild_with_unified.log.gz)).
3. Every one of the 486 compiled modules of that build was replayed through the Lean kernel with [lean4checker](https://github.com/leanprover/lean4checker) 4.24.0, without failures ([report](verification/logs/lean4checker.txt)).

The formal proofs and generated certificates are included as Lean source. The verification script builds all three libraries and prints the dependencies of the main theorems. A plain `lake build` in `lean/` only targets Ariadne by default.

- [Ariadne](lean/Ariadne) contains the six- and seven-leg proofs and the three-leg supply theorem.
- [R02](lean/R02) reduces the eight- through ten-leg cases to three supply theorems.
- [AlphaSupply](lean/AlphaSupply) proves the supply theorems and combines them with that reduction. Its file `Unified.lean` states the six- to ten-leg result with one definition.
- [Certificates](certificates) contains supplementary data for six and seven legs and the 1,365 short four-leg instances. The Lean build uses the embedded versions.
- [Verification](verification) contains build logs, axiom reports and checksums for this source snapshot.

## Reproducing the 8–10 leg preprint

The [preprint](papers/8-10-legs/main.pdf) identifies a standalone proof package by the SHA-256 digest of its [manifest](verification/8-10-legs/SHA256SUMS). To reconstruct its build inputs in a new directory and check all 433 entries, run the first command below. The second command runs the Lean build in that directory.

```bash
bash scripts/export-810.sh ../spider-810
(cd ../spider-810 && bash scripts/build.sh)
```

The standalone package uses 429 of the 490 Lean files in this repository, the same toolchain and build script, and its own two Lake configuration files. The [fresh-clone log](verification/8-10-legs/logs/fresh_clone_build.log.gz) records a successful standalone run in 4,371 seconds. The [axiom report](verification/axioms-8-10.log) lists the dependencies of the final theorem.

The standalone package carries the same licenses as this repository: [Apache 2.0](verification/8-10-legs/LICENSE) for its Lean sources and build script and [CC BY 4.0](papers/8-10-legs/LICENSE) for its preprint.

## Zenodo records

- **Software v1.0.0** · [Every spider with six to ten legs is graceful: Lean 4 formalization](https://doi.org/10.5281/zenodo.25272646)
- **Preprint** · [Every spider with eight, nine or ten legs is graceful, with a proof checked in Lean 4](https://doi.org/10.5281/zenodo.25272678)

## Manuscript status

Both manuscripts are drafts. The Japanese proof book is available as [PDF](papers/6-7-legs/PROOF_BOOK_JA.pdf), [Markdown](papers/6-7-legs/PROOF_BOOK_JA.md) and [TeX](papers/6-7-legs/PROOF_BOOK_JA.tex).

The proof book was written for an earlier distribution and predates the Lean formalization in this repository. Its chapter on finite certificates refers to Python checkers (`src/verify.py`, `vendor/ainf37/`) that are not included here, and its closing remark that no Lean formalization exists is superseded by the Lean proofs above. The finite data that the Lean proofs use are embedded in the Lean sources; [certificates](certificates) holds supplementary copies only.

## License

Copyright 2026 Keisuke Sato.

- The Lean sources and scripts are licensed under the [Apache License 2.0](LICENSE). This covers `lean/`, `scripts/`, the `build.sh` files, and the Lake configuration in `verification/8-10-legs/lean/`.
- Everything else is licensed under [Creative Commons Attribution 4.0 International](LICENSE-CC-BY-4.0) (CC BY 4.0). This covers the papers in `papers/`, the certificates in `certificates/`, the verification records in `verification/`, and this README.

Mathlib and the other dependencies fetched by Lake are not part of this repository and keep their own licenses.
