import AlphaSupply.Leaf
import Mathlib.Tactic.IntervalCases

/-!
# R10 tiny sharp families (`finite/PROOF_TINY_SHARP_FAMILIES_JA.md`)

Short arms `T ∈ {223, 233, 333, 344, 445}`, every tail `n ≥ 13`.  Sources: the
R07 inherited tails `13, 14`, the R10 direct tails `15 .. b+2r` and the base
tail `b`; every source is checked by `decide` (`Plain.Src`).  Selection (R10 §2):
`n = b + 4r + 1` uses the tail-13 source, every other `n ≥ b + 2r + 1` the base.
-/
namespace AlphaSupply.TinyFam
open Ariadne Plain

theorem s223_8 : Leaf 2 2 3 8 4 :=
  Leaf.of_src (A0 := [13, 2]) (A1 := [15, 1]) (A2 := [10, 5, 14])
    (A3 := [12, 6, 9, 7, 8, 4, 11, 3]) (by decide)

theorem s223_13 : Leaf 2 2 3 13 4 :=
  Leaf.of_src (A0 := [18, 2]) (A1 := [20, 1]) (A2 := [17, 5, 19])
    (A3 := [15, 4, 13, 9, 10, 8, 11, 3, 16, 6, 12, 7, 14]) (by decide)

theorem s223_14 : Leaf 2 2 3 14 4 :=
  Leaf.of_src (A0 := [16, 2]) (A1 := [21, 1]) (A2 := [18, 3, 20])
    (A3 := [19, 9, 11, 10, 13, 7, 12, 8, 15, 4, 17, 5, 14, 6]) (by decide)

theorem s223_15 : Leaf 2 2 3 15 4 :=
  Leaf.of_src (A0 := [17, 2]) (A1 := [22, 1]) (A2 := [19, 3, 21])
    (A3 := [20, 8, 11, 10, 12, 7, 13, 9, 16, 6, 14, 5, 18, 4, 15]) (by decide)

theorem s223_16 : Leaf 2 2 3 16 4 :=
  Leaf.of_src (A0 := [21, 2]) (A1 := [23, 1]) (A2 := [20, 4, 22])
    (A3 := [17, 6, 15, 8, 16, 10, 14, 9, 12, 11, 13, 3, 18, 5, 19, 7]) (by decide)

/-- Family `223`: base tail `8`, leaf distance `4`. -/
theorem fam223 (n : ℕ) (hn : 13 ≤ n) : Alpha ![2, 2, 3, n] := by
  by_cases hd : n ≤ 16
  · interval_cases n
    · exact s223_13.alpha0
    · exact s223_14.alpha0
    · exact s223_15.alpha0
    · exact s223_16.alpha0
  · by_cases he : n = 25
    · subst he; exact s223_13.reach (by norm_num) (Or.inr (by norm_num))
    · exact s223_8.reach (by omega) (Or.inr (by omega))

theorem s233_7 : Leaf 2 3 3 7 4 :=
  Leaf.of_src (A0 := [15, 1]) (A1 := [10, 3, 12]) (A2 := [13, 2, 14])
    (A3 := [8, 6, 7, 4, 9, 5, 11]) (by decide)

theorem s233_13 : Leaf 2 3 3 13 4 :=
  Leaf.of_src (A0 := [21, 1]) (A1 := [15, 6, 18]) (A2 := [19, 2, 20])
    (A3 := [16, 5, 12, 4, 17, 3, 13, 7, 11, 8, 10, 9, 14]) (by decide)

theorem s233_14 : Leaf 2 3 3 14 4 :=
  Leaf.of_src (A0 := [19, 2]) (A1 := [14, 4, 20]) (A2 := [22, 1, 21])
    (A3 := [18, 3, 16, 7, 12, 8, 15, 9, 11, 10, 13, 5, 17, 6]) (by decide)

theorem s233_15 : Leaf 2 3 3 15 4 :=
  Leaf.of_src (A0 := [23, 1]) (A1 := [17, 6, 20]) (A2 := [21, 2, 22])
    (A3 := [18, 5, 13, 9, 16, 7, 12, 10, 11, 8, 14, 4, 19, 3, 15]) (by decide)

/-- Family `233`: base tail `7`, leaf distance `4`. -/
theorem fam233 (n : ℕ) (hn : 13 ≤ n) : Alpha ![2, 3, 3, n] := by
  by_cases hd : n ≤ 15
  · interval_cases n
    · exact s233_13.alpha0
    · exact s233_14.alpha0
    · exact s233_15.alpha0
  · by_cases he : n = 24
    · subst he; exact s233_13.reach (by norm_num) (Or.inr (by norm_num))
    · exact s233_7.reach (by omega) (Or.inr (by omega))

theorem s333_7 : Leaf 3 3 3 7 4 :=
  Leaf.of_src (A0 := [9, 5, 12]) (A1 := [13, 2, 14]) (A2 := [16, 1, 15])
    (A3 := [10, 4, 7, 6, 8, 3, 11]) (by decide)

theorem s333_13 : Leaf 3 3 3 13 4 :=
  Leaf.of_src (A0 := [16, 2, 20]) (A1 := [17, 5, 18]) (A2 := [22, 1, 21])
    (A3 := [19, 4, 15, 6, 13, 3, 11, 7, 12, 9, 10, 8, 14]) (by decide)

theorem s333_14 : Leaf 3 3 3 14 4 :=
  Leaf.of_src (A0 := [17, 3, 19]) (A1 := [20, 2, 21]) (A2 := [23, 1, 22])
    (A3 := [15, 8, 18, 5, 16, 4, 13, 7, 12, 9, 11, 10, 14, 6]) (by decide)

theorem s333_15 : Leaf 3 3 3 15 4 :=
  Leaf.of_src (A0 := [18, 4, 20]) (A1 := [19, 2, 22]) (A2 := [24, 1, 23])
    (A3 := [21, 6, 13, 8, 14, 10, 11, 9, 12, 3, 16, 5, 17, 7, 15]) (by decide)

/-- Family `333`: base tail `7`, leaf distance `4`. -/
theorem fam333 (n : ℕ) (hn : 13 ≤ n) : Alpha ![3, 3, 3, n] := by
  by_cases hd : n ≤ 15
  · interval_cases n
    · exact s333_13.alpha0
    · exact s333_14.alpha0
    · exact s333_15.alpha0
  · by_cases he : n = 24
    · subst he; exact s333_13.reach (by norm_num) (Or.inr (by norm_num))
    · exact s333_7.reach (by omega) (Or.inr (by omega))

theorem s344_9 : Leaf 3 4 4 9 6 :=
  Leaf.of_src (A0 := [20, 1, 19]) (A1 := [14, 7, 11, 3]) (A2 := [17, 5, 18, 2])
    (A3 := [15, 4, 13, 8, 10, 9, 12, 6, 16]) (by decide)

theorem s344_13 : Leaf 3 4 4 13 6 :=
  Leaf.of_src (A0 := [21, 6, 22]) (A1 := [23, 4, 17, 3]) (A2 := [24, 2, 19, 1])
    (A3 := [20, 8, 13, 9, 15, 5, 16, 7, 14, 11, 12, 10, 18]) (by decide)

theorem s344_14 : Leaf 3 4 4 14 6 :=
  Leaf.of_src (A0 := [23, 4, 24]) (A1 := [21, 5, 18, 3]) (A2 := [25, 1, 19, 2])
    (A3 := [22, 8, 20, 9, 16, 7, 17, 11, 15, 10, 13, 12, 14, 6]) (by decide)

theorem s344_15 : Leaf 3 4 4 15 6 :=
  Leaf.of_src (A0 := [26, 1, 25]) (A1 := [20, 6, 24, 3]) (A2 := [23, 4, 17, 2])
    (A3 := [22, 5, 21, 10, 18, 8, 15, 9, 13, 12, 14, 11, 16, 7, 19]) (by decide)

theorem s344_16 : Leaf 3 4 4 16 6 :=
  Leaf.of_src (A0 := [24, 4, 26]) (A1 := [23, 6, 20, 2]) (A2 := [27, 1, 22, 3])
    (A3 := [25, 10, 18, 11, 15, 9, 19, 8, 21, 5, 17, 12, 14, 13, 16, 7]) (by decide)

theorem s344_17 : Leaf 3 4 4 17 6 :=
  Leaf.of_src (A0 := [28, 1, 27]) (A1 := [21, 4, 26, 3]) (A2 := [25, 9, 22, 2])
    (A3 := [24, 5, 23, 8, 18, 10, 19, 7, 14, 13, 15, 12, 16, 11, 17, 6, 20]) (by decide)

theorem s344_18 : Leaf 3 4 4 18 6 :=
  Leaf.of_src (A0 := [25, 5, 27]) (A1 := [26, 10, 24, 1]) (A2 := [28, 4, 22, 3])
    (A3 := [29, 2, 23, 6, 21, 12, 16, 13, 15, 14, 19, 7, 20, 9, 17, 11, 18, 8]) (by decide)

theorem s344_19 : Leaf 3 4 4 19 6 :=
  Leaf.of_src (A0 := [30, 1, 29]) (A1 := [26, 7, 23, 3]) (A2 := [27, 6, 24, 2])
    (A3 := [25, 14, 15, 13, 16, 12, 17, 11, 18, 10, 19, 9, 22, 8, 20, 5, 28, 4, 21]) (by decide)

theorem s344_20 : Leaf 3 4 4 20 6 :=
  Leaf.of_src (A0 := [31, 1, 30]) (A1 := [26, 5, 25, 2]) (A2 := [27, 8, 19, 3])
    (A3 := [28, 4, 29, 7, 21, 14, 16, 15, 18, 13, 17, 11, 20, 12, 22, 10, 23, 6, 24, 9]) (by decide)

theorem s344_21 : Leaf 3 4 4 21 6 :=
  Leaf.of_src (A0 := [32, 1, 31]) (A1 := [27, 9, 26, 2]) (A2 := [29, 6, 25, 3])
    (A3 := [28, 7, 20, 11, 19, 8, 23, 13, 16, 15, 17, 12, 18, 14, 21, 5, 30, 4, 24, 10, 22]) (by decide)

/-- Family `344`: base tail `9`, leaf distance `6`. -/
theorem fam344 (n : ℕ) (hn : 13 ≤ n) : Alpha ![3, 4, 4, n] := by
  by_cases hd : n ≤ 21
  · interval_cases n
    · exact s344_13.alpha0
    · exact s344_14.alpha0
    · exact s344_15.alpha0
    · exact s344_16.alpha0
    · exact s344_17.alpha0
    · exact s344_18.alpha0
    · exact s344_19.alpha0
    · exact s344_20.alpha0
    · exact s344_21.alpha0
  · by_cases he : n = 34
    · subst he; exact s344_13.reach (by norm_num) (Or.inr (by norm_num))
    · exact s344_9.reach (by omega) (Or.inr (by omega))

theorem s445_10 : Leaf 4 4 5 10 6 :=
  Leaf.of_src (A0 := [21, 6, 17, 3]) (A1 := [23, 1, 18, 2]) (A2 := [19, 9, 16, 4, 22])
    (A3 := [20, 7, 15, 11, 12, 10, 13, 8, 14, 5]) (by decide)

theorem s445_13 : Leaf 4 4 5 13 6 :=
  Leaf.of_src (A0 := [24, 5, 20, 2]) (A1 := [25, 4, 21, 1]) (A2 := [22, 10, 18, 7, 23])
    (A3 := [26, 3, 17, 8, 15, 9, 14, 11, 13, 12, 16, 6, 19]) (by decide)

theorem s445_14 : Leaf 4 4 5 14 6 :=
  Leaf.of_src (A0 := [23, 8, 20, 2]) (A1 := [27, 1, 22, 3]) (A2 := [25, 5, 21, 4, 26])
    (A3 := [24, 10, 18, 11, 15, 9, 19, 6, 17, 12, 14, 13, 16, 7]) (by decide)

theorem s445_15 : Leaf 4 4 5 15 6 :=
  Leaf.of_src (A0 := [24, 6, 18, 3]) (A1 := [27, 4, 23, 1]) (A2 := [28, 2, 22, 5, 26])
    (A3 := [25, 9, 16, 13, 14, 12, 17, 11, 15, 7, 21, 8, 19, 10, 20]) (by decide)

theorem s445_16 : Leaf 4 4 5 16 6 :=
  Leaf.of_src (A0 := [25, 10, 24, 1]) (A1 := [27, 5, 23, 2]) (A2 := [29, 3, 22, 6, 26])
    (A3 := [28, 4, 21, 12, 16, 13, 15, 14, 19, 7, 20, 9, 17, 11, 18, 8]) (by decide)

theorem s445_17 : Leaf 4 4 5 17 6 :=
  Leaf.of_src (A0 := [27, 6, 22, 2]) (A1 := [30, 1, 25, 3]) (A2 := [28, 5, 23, 4, 29])
    (A3 := [26, 12, 18, 14, 15, 13, 16, 11, 19, 8, 17, 10, 20, 7, 24, 9, 21]) (by decide)

theorem s445_18 : Leaf 4 4 5 18 6 :=
  Leaf.of_src (A0 := [27, 8, 19, 3]) (A1 := [30, 4, 26, 1]) (A2 := [31, 2, 25, 5, 29])
    (A3 := [28, 7, 21, 14, 16, 15, 18, 13, 17, 11, 20, 12, 22, 10, 23, 6, 24, 9]) (by decide)

theorem s445_19 : Leaf 4 4 5 19 6 :=
  Leaf.of_src (A0 := [30, 5, 23, 2]) (A1 := [32, 1, 27, 3]) (A2 := [29, 6, 26, 4, 31])
    (A3 := [28, 9, 20, 12, 18, 15, 16, 14, 19, 10, 17, 13, 25, 11, 21, 8, 24, 7, 22]) (by decide)

theorem s445_20 : Leaf 4 4 5 20 6 :=
  Leaf.of_src (A0 := [31, 5, 24, 2]) (A1 := [33, 1, 28, 3]) (A2 := [30, 6, 27, 4, 32])
    (A3 := [29, 9, 26, 11, 22, 8, 18, 16, 17, 14, 21, 12, 20, 15, 19, 13, 25, 7, 23, 10]) (by decide)

theorem s445_21 : Leaf 4 4 5 21 6 :=
  Leaf.of_src (A0 := [30, 7, 28, 2]) (A1 := [32, 5, 29, 1]) (A2 := [34, 3, 25, 6, 31])
    (A3 := [33, 4, 24, 9, 20, 8, 26, 12, 18, 16, 17, 14, 19, 15, 22, 13, 21, 11, 27, 10, 23]) (by decide)

theorem s445_22 : Leaf 4 4 5 22 6 :=
  Leaf.of_src (A0 := [31, 7, 30, 1]) (A1 := [34, 4, 29, 2]) (A2 := [35, 3, 24, 6, 32])
    (A3 := [33, 5, 27, 10, 25, 9, 28, 8, 21, 17, 18, 16, 19, 14, 20, 12, 26, 15, 22, 13, 23, 11]) (by decide)

/-- Family `445`: base tail `10`, leaf distance `6`. -/
theorem fam445 (n : ℕ) (hn : 13 ≤ n) : Alpha ![4, 4, 5, n] := by
  by_cases hd : n ≤ 22
  · interval_cases n
    · exact s445_13.alpha0
    · exact s445_14.alpha0
    · exact s445_15.alpha0
    · exact s445_16.alpha0
    · exact s445_17.alpha0
    · exact s445_18.alpha0
    · exact s445_19.alpha0
    · exact s445_20.alpha0
    · exact s445_21.alpha0
    · exact s445_22.alpha0
  · by_cases he : n = 35
    · subst he; exact s445_13.reach (by norm_num) (Or.inr (by norm_num))
    · exact s445_10.reach (by omega) (Or.inr (by omega))

/-- **R10 tiny families used by R11 G72.** -/
theorem tiny (n : ℕ) (hn : 13 ≤ n) :
    Alpha ![2, 3, 3, n] ∧ Alpha ![3, 3, 3, n] ∧ Alpha ![3, 4, 4, n] :=
  ⟨fam233 n hn, fam333 n hn, fam344 n hn⟩

end AlphaSupply.TinyFam
