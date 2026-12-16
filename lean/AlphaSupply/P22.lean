import AlphaSupply.O22
import AlphaSupply.Tiny
import AlphaSupply.A4Reduction

/-!
# R10 P22: `S(2,2,c,n)` for all `c ≥ 2`, `n ≥ max(c,13)` (`pumps/PROOF_P22_SHARP13_JA.md`)

* `c = 2`: the 13 inherited R07 sources `n = 13..25` and C4 (R07 short222 sharp eventual);
* `c = 3`: the tiny family 223; `c = 5`: three-arm cone from `a3` and the `n = 17` source;
* even `c ≥ 4`: entry forest, shared three-role pump, 18 shared terminals and 21
  complete sources (`PROOF_P22_EVEN13_SHARED_JA.md`), via `Grid.run`;
* odd `c ≥ 7`: `O22.o22`.
-/
namespace AlphaSupply.P22
open Ariadne Grid Plain

theorem e4_7 : Leaf 2 2 4 7 6 :=
  Leaf.of_src (A0 := [13, 3]) (A1 := [15, 1]) (A2 := [12, 6, 10, 2])
    (A3 := [11, 4, 9, 7, 8, 5, 14]) (by decide)

theorem e4_13 : Leaf 2 2 4 13 6 :=
  Leaf.of_src (A0 := [19, 1]) (A1 := [20, 3]) (A2 := [14, 5, 18, 2])
    (A3 := [21, 6, 16, 4, 15, 7, 13, 8, 12, 9, 11, 10, 17]) (by decide)

theorem e4_14 : Leaf 2 2 4 14 6 :=
  Leaf.of_src (A0 := [19, 3]) (A1 := [21, 1]) (A2 := [22, 7, 20, 2])
    (A3 := [17, 8, 16, 6, 18, 4, 15, 9, 14, 10, 13, 11, 12, 5]) (by decide)

theorem e4_15 : Leaf 2 2 4 15 6 :=
  Leaf.of_src (A0 := [21, 3]) (A1 := [22, 2]) (A2 := [23, 6, 15, 1])
    (A3 := [19, 7, 17, 4, 20, 5, 16, 8, 14, 9, 13, 10, 12, 11, 18]) (by decide)

theorem e4_16 : Leaf 2 2 4 16 6 :=
  Leaf.of_src (A0 := [22, 2]) (A1 := [24, 1]) (A2 := [17, 9, 19, 3])
    (A3 := [21, 8, 20, 5, 23, 4, 18, 7, 14, 12, 13, 10, 16, 11, 15, 6]) (by decide)

theorem e4_17 : Leaf 2 2 4 17 6 :=
  Leaf.of_src (A0 := [24, 1]) (A1 := [25, 3]) (A2 := [20, 4, 23, 2])
    (A3 := [18, 9, 21, 8, 14, 10, 17, 6, 16, 11, 13, 12, 15, 7, 22, 5, 19]) (by decide)

theorem e4_18 : Leaf 2 2 4 18 6 :=
  Leaf.of_src (A0 := [21, 1]) (A1 := [25, 2]) (A2 := [26, 4, 20, 3])
    (A3 := [24, 5, 23, 8, 22, 10, 17, 6, 19, 9, 18, 12, 16, 11, 14, 13, 15, 7]) (by decide)

theorem e4_19 : Leaf 2 2 4 19 6 :=
  Leaf.of_src (A0 := [25, 1]) (A1 := [26, 3]) (A2 := [27, 8, 23, 2])
    (A3 := [22, 4, 24, 7, 21, 5, 17, 6, 19, 9, 18, 10, 16, 11, 15, 12, 14, 13, 20]) (by decide)

theorem e6_5 : Leaf 2 2 6 5 6 :=
  Leaf.of_src (A0 := [13, 3]) (A1 := [15, 1]) (A2 := [11, 7, 8, 6, 9, 2])
    (A3 := [12, 4, 10, 5, 14]) (by decide)

theorem e6_13 : Leaf 2 2 6 13 6 :=
  Leaf.of_src (A0 := [22, 1]) (A1 := [23, 3]) (A2 := [17, 5, 21, 7, 20, 2])
    (A3 := [19, 4, 15, 6, 16, 8, 14, 9, 13, 10, 12, 11, 18]) (by decide)

theorem e6_14 : Leaf 2 2 6 14 6 :=
  Leaf.of_src (A0 := [20, 1]) (A1 := [24, 3]) (A2 := [23, 5, 21, 4, 17, 2])
    (A3 := [22, 8, 14, 10, 18, 7, 19, 9, 16, 11, 13, 12, 15, 6]) (by decide)

theorem e6_15 : Leaf 2 2 6 15 6 :=
  Leaf.of_src (A0 := [24, 1]) (A1 := [25, 3]) (A2 := [20, 7, 18, 6, 16, 2])
    (A3 := [21, 5, 22, 4, 23, 8, 17, 10, 15, 9, 13, 12, 14, 11, 19]) (by decide)

theorem e6_16 : Leaf 2 2 6 16 6 :=
  Leaf.of_src (A0 := [23, 1]) (A1 := [26, 2]) (A2 := [19, 4, 20, 6, 24, 3])
    (A3 := [25, 5, 22, 9, 21, 10, 17, 8, 18, 12, 16, 11, 14, 13, 15, 7]) (by decide)

theorem e6_17 : Leaf 2 2 6 17 6 :=
  Leaf.of_src (A0 := [24, 3]) (A1 := [25, 2]) (A2 := [26, 9, 22, 4, 23, 1])
    (A3 := [27, 7, 19, 5, 21, 6, 17, 8, 18, 10, 16, 11, 15, 12, 14, 13, 20]) (by decide)

theorem e8_1 : Leaf 2 2 8 1 6 :=
  Leaf.of_src (A0 := [9, 1]) (A1 := [12, 2]) (A2 := [11, 4, 10, 5, 8, 6, 7, 3])
    (A3 := [13]) (by decide)

theorem e8_13 : Leaf 2 2 8 13 6 :=
  Leaf.of_src (A0 := [23, 3]) (A1 := [24, 2]) (A2 := [25, 6, 21, 4, 20, 8, 22, 1])
    (A3 := [18, 5, 16, 9, 15, 7, 17, 12, 13, 11, 14, 10, 19]) (by decide)

theorem e10_1 : Leaf 2 2 10 1 6 :=
  Leaf.of_src (A0 := [11, 1]) (A1 := [15, 3]) (A2 := [13, 4, 12, 5, 10, 6, 9, 7, 8, 2])
    (A3 := [14]) (by decide)

theorem e10_13 : Leaf 2 2 10 13 6 :=
  Leaf.of_src (A0 := [25, 1]) (A1 := [26, 3]) (A2 := [21, 6, 17, 8, 24, 7, 19, 9, 22, 2])
    (A3 := [27, 5, 23, 4, 18, 10, 16, 11, 15, 12, 14, 13, 20]) (by decide)

theorem e12_1 : Leaf 2 2 12 1 6 :=
  Leaf.of_src (A0 := [13, 1]) (A1 := [17, 3]) (A2 := [16, 5, 14, 4, 12, 6, 11, 7, 10, 8, 9, 2])
    (A3 := [15]) (by decide)

theorem e12_13 : Leaf 2 2 12 13 6 :=
  Leaf.of_src (A0 := [28, 1]) (A1 := [29, 3]) (A2 := [18, 12, 16, 11, 22, 6, 25, 5, 26, 4, 27, 2])
    (A3 := [24, 7, 20, 8, 23, 9, 19, 10, 17, 14, 15, 13, 21]) (by decide)

theorem e14_1 : Leaf 2 2 14 1 6 :=
  Leaf.of_src (A0 := [15, 3]) (A1 := [19, 2]) (A2 := [18, 4, 17, 6, 14, 5, 12, 7, 13, 9, 10, 8, 11, 1])
    (A3 := [16]) (by decide)

theorem two_13 : Leaf 2 2 2 13 6 :=
  Leaf.of_src (A0 := [18, 1]) (A1 := [14, 2]) (A2 := [19, 3])
    (A3 := [15, 8, 12, 7, 10, 9, 11, 5, 13, 4, 17, 6, 16]) (by decide)

theorem two_14 : Leaf 2 2 2 14 6 :=
  Leaf.of_src (A0 := [18, 1]) (A1 := [15, 2]) (A2 := [19, 3])
    (A3 := [20, 6, 14, 7, 17, 8, 13, 9, 12, 10, 11, 5, 16, 4]) (by decide)

theorem two_15 : Leaf 2 2 2 15 6 :=
  Leaf.of_src (A0 := [21, 1]) (A1 := [19, 2]) (A2 := [18, 3])
    (A3 := [14, 9, 12, 10, 11, 7, 13, 6, 15, 5, 16, 8, 20, 4, 17]) (by decide)

theorem two_16 : Leaf 2 2 2 16 6 :=
  Leaf.of_src (A0 := [16, 1]) (A1 := [21, 2]) (A2 := [20, 3])
    (A3 := [22, 4, 17, 10, 14, 9, 12, 11, 13, 7, 15, 6, 18, 8, 19, 5]) (by decide)

theorem two_17 : Leaf 2 2 2 17 6 :=
  Leaf.of_src (A0 := [17, 1]) (A1 := [21, 2]) (A2 := [23, 3])
    (A3 := [22, 4, 19, 8, 14, 10, 15, 5, 13, 11, 12, 9, 16, 7, 20, 6, 18]) (by decide)

theorem two_18 : Leaf 2 2 2 18 6 :=
  Leaf.of_src (A0 := [23, 1]) (A1 := [19, 2]) (A2 := [24, 3])
    (A3 := [20, 4, 22, 8, 13, 12, 14, 11, 15, 7, 17, 5, 18, 9, 16, 10, 21, 6]) (by decide)

theorem two_19 : Leaf 2 2 2 19 6 :=
  Leaf.of_src (A0 := [24, 1]) (A1 := [20, 2]) (A2 := [22, 3])
    (A3 := [25, 4, 21, 6, 17, 5, 18, 10, 15, 8, 14, 11, 13, 12, 16, 7, 23, 9, 19]) (by decide)

theorem two_20 : Leaf 2 2 2 20 6 :=
  Leaf.of_src (A0 := [23, 1]) (A1 := [26, 2]) (A2 := [21, 3])
    (A3 := [25, 6, 17, 8, 20, 4, 24, 10, 16, 9, 19, 11, 15, 12, 14, 13, 18, 5, 22, 7]) (by decide)

theorem two_21 : Leaf 2 2 2 21 6 :=
  Leaf.of_src (A0 := [26, 1]) (A1 := [22, 2]) (A2 := [27, 3])
    (A3 := [23, 5, 21, 4, 25, 6, 18, 10, 24, 9, 15, 13, 14, 11, 16, 12, 19, 8, 17, 7, 20]) (by decide)

theorem two_22 : Leaf 2 2 2 22 6 :=
  Leaf.of_src (A0 := [28, 1]) (A1 := [26, 2]) (A2 := [23, 3])
    (A3 := [25, 4, 19, 11, 18, 12, 17, 13, 16, 14, 15, 6, 22, 10, 20, 9, 27, 5, 24, 7, 21, 8]) (by decide)

theorem two_23 : Leaf 2 2 2 23 6 :=
  Leaf.of_src (A0 := [29, 1]) (A1 := [25, 2]) (A2 := [27, 3])
    (A3 := [26, 10, 19, 13, 17, 5, 24, 4, 22, 9, 20, 12, 15, 14, 16, 11, 18, 8, 23, 6, 28, 7, 21]) (by decide)

theorem two_24 : Leaf 2 2 2 24 6 :=
  Leaf.of_src (A0 := [29, 1]) (A1 := [25, 2]) (A2 := [30, 3])
    (A3 := [26, 6, 24, 5, 27, 10, 23, 7, 28, 4, 19, 15, 16, 14, 17, 11, 22, 8, 18, 13, 20, 12, 21, 9]) (by decide)

theorem two_25 : Leaf 2 2 2 25 6 :=
  Leaf.of_src (A0 := [30, 1]) (A1 := [28, 2]) (A2 := [27, 3])
    (A3 := [31, 8, 23, 7, 24, 6, 25, 5, 26, 4, 29, 15, 16, 14, 17, 13, 18, 12, 19, 11, 20, 10, 21, 9, 22]) (by decide)

theorem five_17 : Leaf 2 2 5 17 4 :=
  Leaf.of_src (A0 := [24, 2]) (A1 := [26, 1]) (A2 := [23, 3, 22, 7, 25])
    (A3 := [21, 4, 20, 8, 18, 9, 16, 10, 15, 11, 14, 12, 13, 5, 19, 6, 17]) (by decide)

def entry : List Path :=
  [⟨true, [.c (3), .r (1)]⟩, ⟨true, [.c (2), .r (3)]⟩, ⟨true, [.c (1)]⟩, ⟨false, [.r (2)]⟩, ⟨true, [.c (0)]⟩]

def shE : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-2))⟩, ⟨false, some (.r (-1))⟩, ⟨true, some (.c (-3))⟩]

def pump : List Act :=
  [.keep, .keep, .ext [.r (5), .c (2), .r (3), .c (9), .r (7), .c (7)], .ext [.c (1), .r (1), .c (3), .r (6), .c (5), .r (8)], .ext [.r (4), .c (4), .r (2), .c (8), .r (9), .c (6)]]

theorem inv_entry : Inv 3 3 6 entry := by decide
theorem shp_entry : ShapeOK ((3 : ℕ) : ℤ) ((3 : ℕ) : ℤ) entry shE := by decide
theorem v_pump : Valid 0 9 9 (9 + 9) pump shE shE := by decide
theorem lens_entry : lens entry = [2, 2, 1, 1, 1] := rfl
theorem blen_pump : blen pump = [0, 0, 6, 6, 6] := rfl

def t3_11 : List Act :=
  [.keep, .keep, .join [.r (4), .c (2)], .ext [.r (3), .c (5), .r (7), .c (6), .r (5), .c (4), .r (6), .c (1), .r (2), .c (3), .r (1)]]

theorem v3_11 : Valid 0 7 6 14 t3_11 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(3,11)`, C4. -/
theorem fam3_11 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 3, 1 + 6 * h + 11 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v3_11 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t3_11]; omega

def t5_9 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (3), .c (3)], .ext [.r (4), .c (5), .r (7), .c (6), .r (5), .c (2), .r (6), .c (4), .r (1)]]

theorem v5_9 : Valid 0 7 6 14 t5_9 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(5,9)`, C4. -/
theorem fam5_9 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 5, 1 + 6 * h + 9 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v5_9 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t5_9]; omega

def t7_7 : List Act :=
  [.keep, .keep, .join [.r (4), .c (3), .r (5), .c (1), .r (2), .c (2)], .ext [.r (3), .c (6), .r (7), .c (5), .r (6), .c (4), .r (1)]]

theorem v7_7 : Valid 0 7 6 14 t7_7 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(7,7)`, C4. -/
theorem fam7_7 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 7, 1 + 6 * h + 7 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v7_7 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t7_7]; omega

def t9_5 : List Act :=
  [.keep, .keep, .join [.r (3), .c (5), .r (6), .c (6), .r (7), .c (3), .r (4), .c (1)], .ext [.r (5), .c (4), .r (2), .c (2), .r (1)]]

theorem v9_5 : Valid 0 7 6 14 t9_5 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(9,5)`, C4. -/
theorem fam9_5 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 9, 1 + 6 * h + 5 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v9_5 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t9_5]; omega

def t11_3 : List Act :=
  [.keep, .keep, .join [.r (3), .c (3), .r (4), .c (6), .r (7), .c (5), .r (6), .c (2), .r (2), .c (1)], .ext [.r (5), .c (4), .r (1)]]

theorem v11_3 : Valid 0 7 6 14 t11_3 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(11,3)`, C4. -/
theorem fam11_3 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 11, 1 + 6 * h + 3 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v11_3 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t11_3]; omega

def t13_2 : List Act :=
  [.keep, .keep, .join [.r (4), .c (3), .r (2), .c (4), .r (5), .c (5), .r (6), .c (6), .r (7), .c (7), .r (1), .c (2)], .ext [.r (3), .c (1)]]

theorem v13_2 : Valid 0 7 7 15 t13_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(13,2)`, C4. -/
theorem fam13_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 13, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v13_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t13_2]; omega

def t15_2 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (1), .c (3), .r (6), .c (7), .r (5), .c (5), .r (3), .c (4), .r (7), .c (8), .r (8), .c (6)], .ext [.r (4), .c (2)]]

theorem v15_2 : Valid 0 8 8 17 t15_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(15,2)`, C4. -/
theorem fam15_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 15, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v15_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t15_2]; omega

def t15_3 : List Act :=
  [.keep, .keep, .join [.r (5), .c (5), .r (6), .c (2), .r (2), .c (7), .r (9), .c (8), .r (7), .c (6), .r (8), .c (4), .r (1), .c (1)], .ext [.r (4), .c (3), .r (3)]]

theorem v15_3 : Valid 0 9 8 18 t15_3 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(15,3)`, C4. -/
theorem fam15_3 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 15, 1 + 6 * h + 3 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v15_3 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t15_3]; omega

def t17_1 : List Act :=
  [.keep, .keep, .join [.r (4), .c (1), .r (5), .c (5), .r (2), .c (6), .r (7), .c (4), .r (8), .c (7), .r (9), .c (8), .r (6), .c (3), .r (1), .c (2)], .ext [.r (3)]]

theorem v17_1 : Valid 0 9 8 18 t17_1 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(17,1)`, C4. -/
theorem fam17_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 17, 1 + 6 * h + 1 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v17_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t17_1]; omega

def t17_2 : List Act :=
  [.keep, .keep, .join [.r (3), .c (5), .r (7), .c (7), .r (8), .c (8), .r (9), .c (9), .r (4), .c (6), .r (5), .c (2), .r (2), .c (4), .r (1), .c (1)], .ext [.r (6), .c (3)]]

theorem v17_2 : Valid 0 9 9 19 t17_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(17,2)`, C4. -/
theorem fam17_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 17, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v17_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t17_2]; omega

def t19_1 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (5), .c (2), .r (3), .c (5), .r (6), .c (4), .r (8), .c (7), .r (7), .c (6), .r (10), .c (9), .r (9), .c (8), .r (1), .c (3)], .ext [.r (4)]]

theorem v19_1 : Valid 0 10 9 20 t19_1 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(19,1)`, C4. -/
theorem fam19_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 19, 1 + 6 * h + 1 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v19_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t19_1]; omega

def t19_2 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (5), .c (2), .r (3), .c (6), .r (6), .c (5), .r (8), .c (8), .r (7), .c (7), .r (10), .c (10), .r (9), .c (9), .r (1), .c (3)], .ext [.r (4), .c (4)]]

theorem v19_2 : Valid 0 10 10 21 t19_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(19,2)`, C4. -/
theorem fam19_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 19, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v19_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t19_2]; omega

def t21_1 : List Act :=
  [.keep, .keep, .join [.r (3), .c (2), .r (1), .c (3), .r (4), .c (4), .r (2), .c (7), .r (6), .c (5), .r (7), .c (8), .r (8), .c (6), .r (11), .c (10), .r (10), .c (9), .r (9), .c (1)], .ext [.r (5)]]

theorem v21_1 : Valid 0 11 10 22 t21_1 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(21,1)`, C4. -/
theorem fam21_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 21, 1 + 6 * h + 1 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v21_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t21_1]; omega

def t21_2 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (5), .c (2), .r (3), .c (8), .r (6), .c (4), .r (8), .c (9), .r (7), .c (6), .r (9), .c (10), .r (10), .c (11), .r (11), .c (7), .r (1), .c (3)], .ext [.r (4), .c (5)]]

theorem v21_2 : Valid 0 11 11 23 t21_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(21,2)`, C4. -/
theorem fam21_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 21, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v21_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t21_2]; omega

def t23_1 : List Act :=
  [.keep, .keep, .join [.r (3), .c (2), .r (2), .c (4), .r (4), .c (3), .r (7), .c (5), .r (8), .c (6), .r (5), .c (10), .r (10), .c (7), .r (9), .c (9), .r (12), .c (11), .r (11), .c (8), .r (1), .c (1)], .ext [.r (6)]]

theorem v23_1 : Valid 0 12 11 24 t23_1 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(23,1)`, C4. -/
theorem fam23_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 23, 1 + 6 * h + 1 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v23_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t23_1]; omega

def t23_2 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (5), .c (2), .r (3), .c (5), .r (6), .c (7), .r (8), .c (4), .r (10), .c (11), .r (7), .c (9), .r (11), .c (12), .r (12), .c (10), .r (9), .c (8), .r (1), .c (3)], .ext [.r (4), .c (6)]]

theorem v23_2 : Valid 0 12 12 25 t23_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(23,2)`, C4. -/
theorem fam23_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 23, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v23_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t23_2]; omega

def t25_1 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (1), .c (4), .r (3), .c (3), .r (5), .c (5), .r (4), .c (7), .r (6), .c (6), .r (8), .c (8), .r (9), .c (9), .r (10), .c (10), .r (11), .c (11), .r (12), .c (12), .r (13), .c (2)], .ext [.r (7)]]

theorem v25_1 : Valid 0 13 12 26 t25_1 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(25,1)`, C4. -/
theorem fam25_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 25, 1 + 6 * h + 1 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v25_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t25_1]; omega

def t25_2 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1), .r (5), .c (2), .r (3), .c (5), .r (7), .c (6), .r (10), .c (4), .r (6), .c (9), .r (8), .c (10), .r (9), .c (11), .r (11), .c (12), .r (12), .c (13), .r (13), .c (8), .r (1), .c (3)], .ext [.r (4), .c (7)]]

theorem v25_2 : Valid 0 13 13 27 t25_2 shE [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
/-- Entry, `h` shared pumps, terminal `(25,2)`, C4. -/
theorem fam25_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![2, 2, 1 + 12 * h + 25, 1 + 6 * h + 2 + M] := by
  refine run inv_entry shp_entry (by norm_num) v_pump v25_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens_entry, blen_pump]
  simp [alen, t25_2]; omega

theorem a6 {M : ℕ} (h1 : 13 ≤ M) (h2 : M ≠ 25) : M = 0 ∨ EndpointPathAdmissible M 6 :=
  Or.inr (adm6 h1 h2)

open O22 in
/-- Even `c ≥ 16` (R10 §4). -/
theorem even_large (c n : ℕ) (hc : 16 ≤ c) (he : c % 2 = 0) (hcn : c ≤ n) : Alpha ![2, 2, c, n] := by
  obtain ⟨h, d, hd, rfl⟩ : ∃ h d, d < 6 ∧ c = 16 + 2 * d + 12 * h :=
    ⟨(c - 16) / 12, ((c - 16) / 2) % 6, Nat.mod_lt _ (by norm_num), by omega⟩
  interval_cases d
  · by_cases hM : n - (1 + 6 * h + 2) = 25
    · exact congr4 (fam15_3 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam15_2 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (1 + 6 * h + 1) = 25
    · exact congr4 (fam17_2 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam17_1 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (1 + 6 * h + 1) = 25
    · exact congr4 (fam19_2 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam19_1 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (1 + 6 * h + 1) = 25
    · exact congr4 (fam21_2 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam21_1 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (1 + 6 * h + 1) = 25
    · exact congr4 (fam23_2 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam23_1 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (1 + 6 * h + 1) = 25
    · exact congr4 (fam25_2 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam25_1 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)

open O22 in
/-- Even `4 ≤ c ≤ 14` (R10 §5). -/
theorem even_small (c n : ℕ) (hc4 : 4 ≤ c) (hc : c ≤ 14) (he : c % 2 = 0) (hcn : c ≤ n)
    (hn : 13 ≤ n) : Alpha ![2, 2, c, n] := by
  have : c = 4 ∨ c = 6 ∨ c = 8 ∨ c = 10 ∨ c = 12 ∨ c = 14 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl
  · by_cases h1 : n ≤ 19
    · interval_cases n
      · exact e4_13.alpha0
      · exact e4_14.alpha0
      · exact e4_15.alpha0
      · exact e4_16.alpha0
      · exact e4_17.alpha0
      · exact e4_18.alpha0
      · exact e4_19.alpha0
    · by_cases h2 : n = 32
      · subst h2; exact congr4 (fam3_11 0 20 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
      · exact e4_7.reach (by omega) (Or.inr (by omega))
  · by_cases h1 : n ≤ 17
    · interval_cases n
      · exact e6_13.alpha0
      · exact e6_14.alpha0
      · exact e6_15.alpha0
      · exact e6_16.alpha0
      · exact e6_17.alpha0
    · by_cases h2 : n = 30
      · subst h2; exact congr4 (fam5_9 0 20 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
      · exact e6_5.reach (by omega) (Or.inr (by omega))
  · by_cases h1 : n = 13
    · subst h1; exact e8_13.alpha0
    · by_cases h2 : n = 26
      · subst h2; exact congr4 (fam7_7 0 18 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
      · exact e8_1.reach (by omega) (Or.inr (by omega))
  · by_cases h1 : n = 13
    · subst h1; exact e10_13.alpha0
    · by_cases h2 : n = 26
      · subst h2; exact congr4 (fam9_5 0 20 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
      · exact e10_1.reach (by omega) (Or.inr (by omega))
  · by_cases h1 : n = 13
    · subst h1; exact e12_13.alpha0
    · by_cases h2 : n = 26
      · subst h2; exact congr4 (fam11_3 0 22 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
      · exact e12_1.reach (by omega) (Or.inr (by omega))
  · by_cases h2 : n = 26
    · subst h2; exact congr4 (fam13_2 0 23 (a6 (by norm_num) (by norm_num))) rfl rfl rfl rfl
    · exact e14_1.reach (by omega) (Or.inr (by omega))

/-- `c = 2` (R07 short222 sharp eventual, inherited sources and C4). -/
theorem two (n : ℕ) (hn : 13 ≤ n) : Alpha ![2, 2, 2, n] := by
  by_cases h1 : n ≤ 25
  · interval_cases n
    · exact two_13.alpha0
    · exact two_14.alpha0
    · exact two_15.alpha0
    · exact two_16.alpha0
    · exact two_17.alpha0
    · exact two_18.alpha0
    · exact two_19.alpha0
    · exact two_20.alpha0
    · exact two_21.alpha0
    · exact two_22.alpha0
    · exact two_23.alpha0
    · exact two_24.alpha0
    · exact two_25.alpha0
  · by_cases h2 : n = 38
    · subst h2; exact two_14.reach (by norm_num) (Or.inr (by norm_num))
    · exact two_13.reach (by omega) (Or.inr (by omega))

/-- `c = 5` (R10 P22 §2): three-arm cone, and the `n = 17` source. -/
theorem five (n : ℕ) (hn : 13 ≤ n) : Alpha ![2, 2, 5, n] := by
  by_cases h : n = 17
  · subst h; exact five_17.alpha0
  · exact alpha_cone (a3 2 2 5 le_rfl (by norm_num) (by norm_num) (by decide))
      ⟨by norm_num; omega, Or.inr (by norm_num; omega)⟩

/-- **R10 P22.** -/
theorem p22 : R10.P22 := by
  intro c n hc hcn hn
  by_cases he : c % 2 = 0
  · by_cases h2 : c = 2
    · subst h2; exact two n hn
    · by_cases h14 : c ≤ 14
      · exact even_small c n (by omega) h14 he hcn hn
      · exact even_large c n (by omega) he hcn
  · by_cases h3 : c = 3
    · subst h3; exact TinyFam.fam223 n hn
    · by_cases h5 : c = 5
      · subst h5; exact five n hn
      · exact O22.o22 c n (by omega) (by omega) hcn hn

end AlphaSupply.P22
