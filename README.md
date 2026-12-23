# Graceful spiders with six to eleven legs

Lean 4 proofs that every spider with **six, seven, eight, nine, ten or eleven legs** of arbitrary positive integer lengths is graceful. The length of a leg is measured in edges. The hub label is unrestricted.

## Main theorem

```lean
theorem AlphaSupply.Unified.graceful6to11 {n : ℕ} (hn : 6 ≤ n ∧ n ≤ 11)
    (l : Fin n → ℕ) (hl : Ariadne.Positive l) : Ariadne.GracefulSpider l
```

The theorem is in [lean/Eleven/Graceful6to11.lean](lean/Eleven/Graceful6to11.lean). Here `l i` is the length of leg `i`, and `Ariadne.Positive l` says that every leg has positive length. The statement rests on the definitions in [lean/Ariadne/Core/Spider.lean](lean/Ariadne/Core/Spider.lean) and [lean/Ariadne/Core/CompositionSpec.lean](lean/Ariadne/Core/CompositionSpec.lean). The vertices of the spider are the hub and the pairs (leg, depth), and each non-hub vertex is joined to its parent. `Ariadne.GracefulSpider l` says that there is a vertex labeling whose labels are exactly `0, …, q` and whose edge labels `|f(u) − f(v)|` are exactly `1, …, q`, where `q` is the total number of edges. The theorem depends only on the axioms `propext`, `Classical.choice` and `Quot.sound`.

The proofs for each number of legs are:

| Legs | Theorem | Manuscript |
| --- | --- | --- |
| 6 | [Ariadne.Six.six_graceful](lean/Ariadne/Six/Main.lean) | [Proof book · Japanese](papers/6-7-legs/PROOF_BOOK_JA.pdf) |
| 7 | [Ariadne.Seven.seven_graceful](lean/Ariadne/Seven/Main.lean) | [Proof book · Japanese](papers/6-7-legs/PROOF_BOOK_JA.pdf) |
| 8–10 | [graceful810_complete](lean/AlphaSupply/Complete.lean) | [Preliminary manuscript · English](papers/8-10-legs/main.pdf) |
| 11 | [graceful11_complete](lean/Eleven/Graceful11.lean) | None yet; see [the outline below](#the-eleven-leg-proof) |

Release v1.0.0 covered six to ten legs; the eleven-leg case is new in v1.1.0. The six- to ten-leg theorem `AlphaSupply.Unified.graceful6to10` and the Lean files behind it are unchanged.

The eight- to eleven-leg proofs use the definition `Spider.Graceful` of [lean/R02/Graph.lean](lean/R02/Graph.lean). That definition accepts any presentation built from the canonical spider by joining hubs, adding unit legs and permuting legs. [Unified.lean](lean/AlphaSupply/Unified.lean) proves that every such presentation is isomorphic to the indexed spider with the same multiset of leg lengths. This carries `graceful810_complete` and `graceful11_complete` over to `Ariadne.GracefulSpider` (`AlphaSupply.Unified.graceful810` and `AlphaSupply.Unified.graceful11`).

## The eleven-leg proof

Write the leg lengths in nondecreasing order as `a ≤ b ≤ … ≤ k`. An α-supply below is an α-labeling with hub label 0 of the spider formed by some of the legs, the *shell*. It is joined at the hub to a labeling with hub label 0 of the spider formed by the remaining legs, the *core*.

| Case | Argument | File |
| --- | --- | --- |
| `a = 1` | One unit leg is added to a ten-leg labeling. | [Graceful11](lean/Eleven/Graceful11.lean) |
| `g ≥ 21`, `d ≥ 13` | Every such list satisfies the conditions of one of 59 row constructions. | [LongCover](lean/Eleven/LongCover.lean) |
| `g ≥ 21`, `d ≤ 12` | The same argument applies when `a, b, c, d` have an α-supply. The 75 remaining types of `a, b, c, d` use a five-leg α-supply. | [Mid](lean/Eleven/Mid.lean) |
| `g ≤ 20`, `k ≥ 13` | The four longest legs form the shell. The core has seven legs with lengths from 2 to 20, and all 480,700 such lists are checked. | [Seven](lean/Eleven/Seven.lean) |
| `k ≤ 12` | A finite check with four-leg shells and, where no four legs can serve, two-leg shells or legs of equal length. | [Short](lean/Eleven/Short.lean) |

The covering in the second case is a statement about integer linear inequalities. Its proof is a case-split tree whose leaves carry Farkas coefficients, checked by the verified checker in [Cut.lean](lean/Eleven/Cut.lean). The programs that searched for the trees and tables are not included. The proof does not depend on them: the generated data are embedded in the Lean sources and checked by the Lean kernel.

## Verification

Run `bash scripts/verify.sh` from this checkout on Linux with Bash, GNU coreutils, Git, and elan. The project pins Lean 4.24.0 and Mathlib v4.24.0. The first run downloads dependencies and the Mathlib cache. The finite cases can take considerable time and memory. The script batches the largest modules for a four-core, 16 GB machine.

The Lean sources of this repository are identified by the Git tree hash of `lean/`, printed by `git rev-parse HEAD:lean`; for this snapshot it is `8bf794bd12d7896f760386a05ef8f2ada072a71d`. The verification record has two parts.

**Six to ten legs (v1.0.0).** These Lean files are unchanged since v1.0.0, whose `lean/` tree is `aecea539f5cef42df58960f37bb18824ebe6fdcb`.

1. A fresh clone of an earlier snapshot was built with `scripts/verify.sh` on a machine with four cores and 16 GB of memory ([log](verification/logs/full_build_fresh_clone.log.gz)). Its `lean/` tree, `2793fab547ad67c459d968f1689c8a5d2476d2f5`, differs from that of v1.0.0 only by the absence of `lean/AlphaSupply/Unified.lean`, and its `scripts/verify.sh` lacked the line that builds that file. The run finished in 5,948 seconds with no errors; the peak memory use was about 13.5 GB, and Mathlib came from its official cache. Every `#print axioms` line in the log lists a subset of `propext`, `Classical.choice` and `Quot.sound`.
2. The `lean/` and `scripts/` trees of v1.0.0 were then checked out in the same directory, and `scripts/verify.sh` was run again; it built `Unified.lean` and finished without errors ([log](verification/logs/rebuild_with_unified.log.gz)).
3. Every one of the 486 compiled modules of that build was replayed through the Lean kernel with [lean4checker](https://github.com/leanprover/lean4checker) 4.24.0, without failures ([report](verification/logs/lean4checker.txt)).

**Eleven legs (v1.1.0).**

1. The present `lean/` and `scripts/` trees were checked with `scripts/verify.sh` on a machine with four cores and 16 GB of memory. The run finished without errors ([log](verification/logs/build_11_legs.log.gz), [axiom report](verification/axioms-11.log)). It was not a build from scratch: the modules for six to ten legs and 24 of the 82 eleven-leg modules had been compiled in the same clone shortly before, from the same sources, and Lake reused them; the other 58 were compiled in this run, which took 2,538 seconds. The official Mathlib cache was not reachable from this machine, so the step `lake exe cache get` was skipped and the required parts of Mathlib were compiled from source at the pinned revision.
2. Each of the 81 modules `Eleven.*` was replayed through the Lean kernel with lean4checker 4.24.0, without failures. The root file `Eleven.lean`, which contains only an import, was not replayed separately ([report](verification/logs/lean4checker-11.txt)).

The formal proofs and generated certificates are included as Lean source. The verification script builds all four libraries and prints the dependencies of the main theorems. A plain `lake build` in `lean/` only targets Ariadne by default.

- [Ariadne](lean/Ariadne) contains the six- and seven-leg proofs and the three-leg supply theorem.
- [R02](lean/R02) reduces the eight- through ten-leg cases to three supply theorems.
- [AlphaSupply](lean/AlphaSupply) proves the supply theorems and combines them with that reduction. Its file `Unified.lean` states the six- to ten-leg result with one definition.
- [Eleven](lean/Eleven) proves the eleven-leg case and combines it with the previous results. Its files are built by [scripts/build-11.sh](scripts/build-11.sh), which `scripts/verify.sh` runs last.
- [Certificates](certificates) contains supplementary data for six and seven legs and the 1,365 short four-leg instances. The Lean build uses the embedded versions.
- [Verification](verification) contains build logs, axiom reports and checksums for this source snapshot.

## Reproducing the 8–10 leg preprint

The [preprint](papers/8-10-legs/main.pdf) identifies a standalone proof package by the SHA-256 digest of its [manifest](verification/8-10-legs/SHA256SUMS). To reconstruct its build inputs in a new directory and check all 433 entries, run the first command below. The second command runs the Lean build in that directory.

```bash
bash scripts/export-810.sh ../spider-810
(cd ../spider-810 && bash scripts/build.sh)
```

The standalone package uses 429 of the 573 Lean files in this repository, the same toolchain and build script, and its own two Lake configuration files. The [fresh-clone log](verification/8-10-legs/logs/fresh_clone_build.log.gz) records a successful standalone run in 4,371 seconds. The [axiom report](verification/axioms-8-10.log) lists the dependencies of the final theorem.

The standalone package carries the same licenses as this repository: [Apache 2.0](verification/8-10-legs/LICENSE) for its Lean sources and build script and [CC BY 4.0](papers/8-10-legs/LICENSE) for its preprint.

## Zenodo records

- **Software v1.0.0** · [Every spider with six to ten legs is graceful: Lean 4 formalization](https://doi.org/10.5281/zenodo.25272646)
- **Preprint** · [Every spider with eight, nine or ten legs is graceful, with a proof checked in Lean 4](https://doi.org/10.5281/zenodo.25272678)

Both records describe v1.0.0 and do not contain the eleven-leg case.

## Related work

The [preprint](papers/8-10-legs/main.pdf) discusses earlier results on spiders with few legs or few long legs. The following works are also related to the eleven-leg case. Apart from the paper of Shan and Zhong, they are preprints, and the notes on their status repeat what the authors state.

- S. Shan and Y. Zhong, [Graceful labeling of two families of spiders](https://doi.org/10.1007/s00373-026-03064-2), Graphs and Combinatorics 42 (2026), treat spiders with rapidly growing leg lengths and spiders with at most one leg longer than two.
- K. M. Masangkay, [Center-0 graceful labelings of spiders with two long legs](https://doi.org/10.5281/zenodo.25276109) (2026), treats spiders with two legs of length at least three and any number of legs of length one or two.
- E. H. Jiang et al., [Continual graph memory and community infrastructure for AI-assisted mathematical discovery](https://arxiv.org/abs/2610.02945) (version 2, 2026), report as an AI-proposed result, without a manuscript and not checked by a person, that every spider with at most eight legs of length at least two is graceful. For eleven legs this concerns the spiders with at least three legs of length one.
- A. Younso, [Every sufficiently large tree is graceful](https://github.com/Aky-lab/graceful-asymptotic-preprint) (2026), argues that only finitely many trees are not graceful, without an explicit bound; the author states that no human verification is claimed. Such a result would leave finitely many eleven-leg spiders open.

The Lean proof in this repository does not depend on any of these works.

## Manuscript status

The eleven-leg proof has no manuscript yet and has not been reviewed by others. Both existing manuscripts are drafts. The Japanese proof book is available as [PDF](papers/6-7-legs/PROOF_BOOK_JA.pdf), [Markdown](papers/6-7-legs/PROOF_BOOK_JA.md) and [TeX](papers/6-7-legs/PROOF_BOOK_JA.tex).

The proof book was written for an earlier distribution and predates the Lean formalization in this repository. Its chapter on finite certificates refers to Python checkers (`src/verify.py`, `vendor/ainf37/`) that are not included here, and its closing remark that no Lean formalization exists is superseded by the Lean proofs above. The finite data that the Lean proofs use are embedded in the Lean sources; [certificates](certificates) holds supplementary copies only.

## License

Copyright 2026 Keisuke Sato.

- The Lean sources and scripts are licensed under the [Apache License 2.0](LICENSE). This covers `lean/`, `scripts/`, the `build.sh` files, and the Lake configuration in `verification/8-10-legs/lean/`.
- Everything else is licensed under [Creative Commons Attribution 4.0 International](LICENSE-CC-BY-4.0) (CC BY 4.0). This covers the papers in `papers/`, the certificates in `certificates/`, the verification records in `verification/`, and this README.

Mathlib and the other dependencies fetched by Lake are not part of this repository and keep their own licenses.
