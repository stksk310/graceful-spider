import AlphaSupply.GridMachine
import AlphaSupply.A4Reduction
import Mathlib.Tactic.IntervalCases

/-!
# R10 double33 mono: `S(3,3,c,n)` for `c ≥ 22`, `n ≥ c` (`pumps/PROOF_DOUBLE33_MONO_JA.md`)

The two starting forests of §2 with their 16-cell entries (applied here, the result
is checked by `decide`), the 12-cell pump and the eight terminals, via `Grid.run`.
-/
namespace AlphaSupply.P33
open Ariadne Grid

def sh : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-2))⟩, ⟨false, some (.r (-4))⟩, ⟨true, some (.r (-1))⟩]

def st0 : List Path :=
  [⟨true, [.c (3), .r (4), .c (2)]⟩, ⟨true, [.c (5), .r (5), .c (4)]⟩, ⟨true, [.c (1), .r (3), .c (8), .r (11), .c (9), .r (9)]⟩, ⟨false, [.r (1), .c (7), .r (8), .c (6), .r (7)]⟩, ⟨true, [.c (0), .r (2), .c (10), .r (6), .c (11), .r (10)]⟩]

theorem inv0 : Inv 11 11 22 st0 := by decide
theorem shp0 : ShapeOK ((11 : ℕ) : ℤ) ((11 : ℕ) : ℤ) st0 sh := by decide
theorem lens0 : lens st0 = [3, 3, 6, 5, 6] := rfl

def st1 : List Path :=
  [⟨true, [.c (4), .r (4), .c (3)]⟩, ⟨true, [.c (6), .r (5), .c (5)]⟩, ⟨true, [.c (2), .r (3), .c (9), .r (6), .c (7), .r (9)]⟩, ⟨false, [.c (1), .r (2), .c (12), .r (8), .c (10), .r (7)]⟩, ⟨true, [.c (0), .r (1), .c (8), .r (11), .c (11), .r (10)]⟩]

theorem inv1 : Inv 11 12 23 st1 := by decide
theorem shp1 : ShapeOK ((11 : ℕ) : ℤ) ((12 : ℕ) : ℤ) st1 sh := by decide
theorem lens1 : lens st1 = [3, 3, 6, 6, 6] := rfl

def pump : List Act :=
  [.keep, .keep, .ext [.c (3), .r (3), .c (6), .r (4)], .ext [.c (4), .r (1), .c (1), .r (2)], .ext [.c (5), .r (6), .c (2), .r (5)]]

theorem v_pump : Valid 0 6 6 (6 + 6) pump sh sh := by decide
theorem blen_pump : blen pump = [0, 0, 4, 4, 4] := rfl

def t12_1 : List Act :=
  [.keep, .keep, .join [.c (3), .r (2), .c (2), .r (1), .c (5), .r (5), .c (7), .r (4), .c (4), .r (3), .c (6)], .ext [.c (1)]]

theorem v12_1 : Valid 0 5 7 13 t12_1 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
theorem fam0_12_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 12, 6 + 4 * h + 1 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v12_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t12_1]; omega
theorem fam1_12_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 12, 6 + 4 * h + 1 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v12_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t12_1]; omega

def t12_3 : List Act :=
  [.keep, .keep, .join [.c (3), .r (6), .c (8), .r (5), .c (7), .r (4), .c (6), .r (1), .c (1), .r (2), .c (4)], .ext [.c (5), .r (3), .c (2)]]

theorem v12_3 : Valid 0 6 8 15 t12_3 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
theorem fam0_12_3 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 12, 6 + 4 * h + 3 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v12_3 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t12_3]; omega
theorem fam1_12_3 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 12, 6 + 4 * h + 3 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v12_3 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t12_3]; omega

def t14_1 : List Act :=
  [.keep, .keep, .join [.c (5), .r (6), .c (8), .r (5), .c (7), .r (2), .c (6), .r (4), .c (3), .r (3), .c (1), .r (1), .c (4)], .ext [.c (2)]]

theorem v14_1 : Valid 0 6 8 15 t14_1 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
theorem fam0_14_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 14, 6 + 4 * h + 1 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v14_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t14_1]; omega
theorem fam1_14_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 14, 6 + 4 * h + 1 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v14_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t14_1]; omega

def t14_2 : List Act :=
  [.keep, .keep, .join [.c (3), .r (2), .c (2), .r (4), .c (4), .r (3), .c (6), .r (5), .c (5), .r (7), .c (8), .r (6), .c (7)], .ext [.c (1), .r (1)]]

theorem v14_2 : Valid 0 7 8 16 t14_2 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
theorem fam0_14_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 14, 6 + 4 * h + 2 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v14_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t14_2]; omega
theorem fam1_14_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 14, 6 + 4 * h + 2 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v14_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t14_2]; omega

def t16_1 : List Act :=
  [.keep, .keep, .join [.c (2), .r (2), .c (1), .r (4), .c (4), .r (3), .c (6), .r (5), .c (7), .r (6), .c (8), .r (7), .c (9), .r (1), .c (5)], .ext [.c (3)]]

theorem v16_1 : Valid 0 7 9 17 t16_1 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
theorem fam0_16_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 16, 6 + 4 * h + 1 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v16_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t16_1]; omega
theorem fam1_16_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 16, 6 + 4 * h + 1 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v16_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t16_1]; omega

def t16_2 : List Act :=
  [.keep, .keep, .join [.c (5), .r (3), .c (3), .r (4), .c (6), .r (5), .c (7), .r (6), .c (8), .r (7), .c (9), .r (8), .c (1), .r (1), .c (4)], .ext [.c (2), .r (2)]]

theorem v16_2 : Valid 0 8 9 18 t16_2 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
theorem fam0_16_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 16, 6 + 4 * h + 2 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v16_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t16_2]; omega
theorem fam1_16_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 16, 6 + 4 * h + 2 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v16_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t16_2]; omega

def t18_1 : List Act :=
  [.keep, .keep, .join [.c (2), .r (2), .c (3), .r (4), .c (6), .r (3), .c (8), .r (6), .c (7), .r (5), .c (10), .r (8), .c (9), .r (7), .c (1), .r (1), .c (5)], .ext [.c (4)]]

theorem v18_1 : Valid 0 8 10 19 t18_1 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-6))⟩] := by decide
theorem fam0_18_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 18, 6 + 4 * h + 1 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v18_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t18_1]; omega
theorem fam1_18_1 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 18, 6 + 4 * h + 1 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v18_1 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t18_1]; omega

def t18_2 : List Act :=
  [.keep, .keep, .join [.c (2), .r (2), .c (3), .r (5), .c (6), .r (4), .c (8), .r (7), .c (7), .r (6), .c (10), .r (9), .c (9), .r (8), .c (1), .r (1), .c (5)], .ext [.c (4), .r (3)]]

theorem v18_2 : Valid 0 9 10 20 t18_2 sh [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-6))⟩] := by decide
theorem fam0_18_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 0 + 8 * h + 18, 6 + 4 * h + 2 + M] := by
  refine run inv0 shp0 (by norm_num) v_pump v18_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens0, blen_pump]
  simp [alen, t18_2]; omega
theorem fam1_18_2 (h M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 6) :
    Alpha ![3, 3, 10 + 1 + 8 * h + 18, 6 + 4 * h + 2 + M] := by
  refine run inv1 shp1 (by norm_num) v_pump v18_2 (by norm_num) (by decide) rfl
    (by decide) h ?_ M hM
  rw [iter_alen _ (by decide) _ _ (by decide), lens1, blen_pump]
  simp [alen, t18_2]; omega

theorem congr4 {a b c d a' b' c' d' : ℕ} (h : Alpha ![a, b, c, d]) (e1 : a = a') (e2 : b = b')
    (e3 : c = c') (e4 : d = d') : Alpha ![a', b', c', d'] := by
  subst e1 e2 e3 e4; exact h

theorem a6 {M : ℕ} (h1 : 13 ≤ M) (h2 : M ≠ 25) : M = 0 ∨ EndpointPathAdmissible M 6 :=
  Or.inr ⟨by omega, Or.inr h2⟩

/-- One parity class `e` (R10 §6). -/
theorem par (e : ℕ) (he : e < 2)
    (f12 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 12, 6 + 4 * h + 1 + M])
    (g12 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 12, 6 + 4 * h + 3 + M])
    (f14 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 14, 6 + 4 * h + 1 + M])
    (g14 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 14, 6 + 4 * h + 2 + M])
    (f16 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 16, 6 + 4 * h + 1 + M])
    (g16 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 16, 6 + 4 * h + 2 + M])
    (f18 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 18, 6 + 4 * h + 1 + M])
    (g18 : ∀ h M, (M = 0 ∨ EndpointPathAdmissible M 6) → Alpha ![3, 3, 10 + e + 8 * h + 18, 6 + 4 * h + 2 + M])
    (c n : ℕ) (hc : 22 ≤ c) (hce : c % 2 = e) (hcn : c ≤ n) : Alpha ![3, 3, c, n] := by
  obtain ⟨h, j, hj, rfl⟩ : ∃ h j, j < 4 ∧ c = 22 + e + 8 * h + 2 * j :=
    ⟨(c - 22 - e) / 8, ((c - 22 - e) / 2) % 4, Nat.mod_lt _ (by norm_num), by omega⟩
  interval_cases j
  · by_cases hM : n - (7 + 4 * h) = 25
    · exact congr4 (g12 h 23 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (f12 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (7 + 4 * h) = 25
    · exact congr4 (g14 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (f14 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (7 + 4 * h) = 25
    · exact congr4 (g16 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (f16 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)
  · by_cases hM : n - (7 + 4 * h) = 25
    · exact congr4 (g18 h 24 (a6 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (f18 h _ (a6 (by omega) hM)) rfl rfl (by omega) (by omega)

/-- **R10 double33 mono.** -/
theorem p33 : R10.P33 := by
  intro c n hc hcn
  rcases Nat.mod_two_eq_zero_or_one c with h | h
  · exact par 0 (by norm_num) fam0_12_1 fam0_12_3 fam0_14_1 fam0_14_2 fam0_16_1 fam0_16_2
      fam0_18_1 fam0_18_2 c n hc h hcn
  · exact par 1 (by norm_num) fam1_12_1 fam1_12_3 fam1_14_1 fam1_14_2 fam1_16_1 fam1_16_2
      fam1_18_1 fam1_18_2 c n hc h hcn

end AlphaSupply.P33
