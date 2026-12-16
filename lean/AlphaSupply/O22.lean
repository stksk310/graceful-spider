import AlphaSupply.GridMachine
import Mathlib.Tactic.IntervalCases

/-!
# R10 O22: `S(2,2,c,n)` for odd `c ≥ 7` (`pumps/PROOF_P22_ODD13_JA.md`)

Four corner sources `(d,t)`, the 9-cell three-role pump of R10 §4.1 (frame `(5,4)`,
with flip; used here as the composite double pump of frame `(9,9)` and its
transpose), the corner re-closure and the two 10-cell terminals of §4.2–4.3.
Every finite object is checked by `decide`; the infinite families come from
`Grid.run` (translation invariance and iteration, proved once).
-/
namespace AlphaSupply.O22
open Ariadne Grid

def ps_s71 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (6)]⟩, ⟨false, [.c (1), .r (3), .c (4), .r (4), .c (5), .r (5)]⟩, ⟨true, [.c (2)]⟩]

def sh_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (0))⟩, ⟨false, some (.r (0))⟩, ⟨true, some (.c (-4))⟩]

def ps1_s71 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (6), .r (7), .c (9), .r (10)]⟩, ⟨false, [.c (1), .r (3), .c (4), .r (4), .c (5), .r (5), .c (7), .r (8), .c (10)]⟩, ⟨true, [.c (2), .r (9), .c (8), .r (6)]⟩]

def shT_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (0))⟩, ⟨false, some (.c (0))⟩, ⟨true, some (.r (-4))⟩]

def D_s71 : List Act :=
  [.keep, .keep, .ext [.r (2), .c (3), .r (5), .c (6), .r (8), .c (9)], .ext [.c (1), .r (3), .c (4), .r (6), .c (7), .r (9)], .ext [.r (4), .c (2), .r (1), .c (8), .r (7), .c (5)]]

def DT_s71 : List Act :=
  [.keep, .keep, .ext [.c (2), .r (3), .c (5), .r (6), .c (8), .r (9)], .ext [.r (1), .c (3), .r (4), .c (6), .r (7), .c (9)], .ext [.c (4), .r (2), .c (1), .r (8), .c (7), .r (5)]]

theorem inv_s71 : Inv 5 6 11 ps_s71 := by decide
theorem shp_s71 : ShapeOK ((5 : ℕ) : ℤ) ((6 : ℕ) : ℤ) ps_s71 sh_s71 := by decide
theorem inv1_s71 : Inv 10 10 20 ps1_s71 := by decide
theorem shp1_s71 : ShapeOK ((10 : ℕ) : ℤ) ((10 : ℕ) : ℤ) ps1_s71 shT_s71 := by decide
theorem vD_s71 : Valid 0 9 9 (9 + 9) D_s71 sh_s71 sh_s71 := by decide
theorem vDT_s71 : Valid 0 9 9 (9 + 9) DT_s71 shT_s71 shT_s71 := by decide
theorem lens_s71 : lens ps_s71 = [2, 2, 1, 6, 1] := rfl
theorem lens1_s71 : lens ps1_s71 = [2, 2, 4, 9, 4] := rfl
theorem blenD_s71 : blen D_s71 = [0, 0, 6, 6, 6] := rfl
theorem blenDT_s71 : blen DT_s71 = [0, 0, 6, 6, 6] := rfl

def term_C_s71 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_C_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_C_s71 : Valid 0 0 0 1 term_C_s71 sh_s71 fin_C_s71 := by decide

def term_CT_s71 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_CT_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_CT_s71 : Valid 0 0 0 1 term_CT_s71 shT_s71 fin_CT_s71 := by decide

def term_R1_s71 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1)], .ext [.r (4), .c (2), .r (3), .c (4), .r (5), .c (3), .r (1)]]

def fin_R1_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R1_s71 : Valid 0 5 4 10 term_R1_s71 sh_s71 fin_R1_s71 := by decide

def term_R1T_s71 : List Act :=
  [.keep, .keep, .join [.c (2), .r (1)], .ext [.c (4), .r (2), .c (3), .r (4), .c (5), .r (3), .c (1)]]

def fin_R1T_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R1T_s71 : Valid 0 4 5 10 term_R1T_s71 shT_s71 fin_R1T_s71 := by decide

def term_R2_s71 : List Act :=
  [.keep, .keep, .join [.r (2), .c (3), .r (3), .c (1)], .ext [.r (4), .c (4), .r (5), .c (2), .r (1)]]

def fin_R2_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R2_s71 : Valid 0 5 4 10 term_R2_s71 sh_s71 fin_R2_s71 := by decide

def term_R2T_s71 : List Act :=
  [.keep, .keep, .join [.c (2), .r (3), .c (3), .r (1)], .ext [.c (4), .r (4), .c (5), .r (2), .c (1)]]

def fin_R2T_s71 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R2T_s71 : Valid 0 4 5 10 term_R2T_s71 shT_s71 fin_R2T_s71 := by decide

def ps_s91 : List Path :=
  [⟨true, [.c (4), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (3), .c (5), .r (4), .c (6), .r (5), .c (7)]⟩, ⟨false, [.c (1), .r (6)]⟩, ⟨true, [.c (3)]⟩]

def sh_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (0))⟩, ⟨false, some (.r (0))⟩, ⟨true, some (.c (-4))⟩]

def ps1_s91 : List Path :=
  [⟨true, [.c (4), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (3), .c (5), .r (4), .c (6), .r (5), .c (7), .r (8), .c (10), .r (11)]⟩, ⟨false, [.c (1), .r (6), .c (8), .r (9), .c (11)]⟩, ⟨true, [.c (3), .r (10), .c (9), .r (7)]⟩]

def shT_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (0))⟩, ⟨false, some (.c (0))⟩, ⟨true, some (.r (-4))⟩]

def D_s91 : List Act :=
  [.keep, .keep, .ext [.r (2), .c (3), .r (5), .c (6), .r (8), .c (9)], .ext [.c (1), .r (3), .c (4), .r (6), .c (7), .r (9)], .ext [.r (4), .c (2), .r (1), .c (8), .r (7), .c (5)]]

def DT_s91 : List Act :=
  [.keep, .keep, .ext [.c (2), .r (3), .c (5), .r (6), .c (8), .r (9)], .ext [.r (1), .c (3), .r (4), .c (6), .r (7), .c (9)], .ext [.c (4), .r (2), .c (1), .r (8), .c (7), .r (5)]]

theorem inv_s91 : Inv 6 7 13 ps_s91 := by decide
theorem shp_s91 : ShapeOK ((6 : ℕ) : ℤ) ((7 : ℕ) : ℤ) ps_s91 sh_s91 := by decide
theorem inv1_s91 : Inv 11 11 22 ps1_s91 := by decide
theorem shp1_s91 : ShapeOK ((11 : ℕ) : ℤ) ((11 : ℕ) : ℤ) ps1_s91 shT_s91 := by decide
theorem vD_s91 : Valid 0 9 9 (9 + 9) D_s91 sh_s91 sh_s91 := by decide
theorem vDT_s91 : Valid 0 9 9 (9 + 9) DT_s91 shT_s91 shT_s91 := by decide
theorem lens_s91 : lens ps_s91 = [2, 2, 7, 2, 1] := rfl
theorem lens1_s91 : lens ps1_s91 = [2, 2, 10, 5, 4] := rfl
theorem blenD_s91 : blen D_s91 = [0, 0, 6, 6, 6] := rfl
theorem blenDT_s91 : blen DT_s91 = [0, 0, 6, 6, 6] := rfl

def term_C_s91 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_C_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_C_s91 : Valid 0 0 0 1 term_C_s91 sh_s91 fin_C_s91 := by decide

def term_CT_s91 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_CT_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_CT_s91 : Valid 0 0 0 1 term_CT_s91 shT_s91 fin_CT_s91 := by decide

def term_R1_s91 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1)], .ext [.r (4), .c (2), .r (3), .c (4), .r (5), .c (3), .r (1)]]

def fin_R1_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R1_s91 : Valid 0 5 4 10 term_R1_s91 sh_s91 fin_R1_s91 := by decide

def term_R1T_s91 : List Act :=
  [.keep, .keep, .join [.c (2), .r (1)], .ext [.c (4), .r (2), .c (3), .r (4), .c (5), .r (3), .c (1)]]

def fin_R1T_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R1T_s91 : Valid 0 4 5 10 term_R1T_s91 shT_s91 fin_R1T_s91 := by decide

def term_R2_s91 : List Act :=
  [.keep, .keep, .join [.r (2), .c (3), .r (3), .c (1)], .ext [.r (4), .c (4), .r (5), .c (2), .r (1)]]

def fin_R2_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R2_s91 : Valid 0 5 4 10 term_R2_s91 sh_s91 fin_R2_s91 := by decide

def term_R2T_s91 : List Act :=
  [.keep, .keep, .join [.c (2), .r (3), .c (3), .r (1)], .ext [.c (4), .r (4), .c (5), .r (2), .c (1)]]

def fin_R2T_s91 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R2T_s91 : Valid 0 4 5 10 term_R2T_s91 shT_s91 fin_R2T_s91 := by decide

def ps_s111 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (4), .c (7), .r (7)]⟩, ⟨false, [.c (1), .r (6), .c (6), .r (3), .c (5), .r (5), .c (8)]⟩, ⟨true, [.c (4)]⟩]

def sh_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (0))⟩, ⟨false, some (.c (0))⟩, ⟨true, some (.c (-4))⟩]

def ps1_s111 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (4), .c (7), .r (7), .c (9), .r (10), .c (12)]⟩, ⟨false, [.c (1), .r (6), .c (6), .r (3), .c (5), .r (5), .c (8), .r (9), .c (11), .r (12)]⟩, ⟨true, [.c (4), .r (11), .c (10), .r (8)]⟩]

def shT_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (0))⟩, ⟨false, some (.r (0))⟩, ⟨true, some (.r (-4))⟩]

def D_s111 : List Act :=
  [.keep, .keep, .ext [.c (1), .r (3), .c (4), .r (6), .c (7), .r (9)], .ext [.r (2), .c (3), .r (5), .c (6), .r (8), .c (9)], .ext [.r (4), .c (2), .r (1), .c (8), .r (7), .c (5)]]

def DT_s111 : List Act :=
  [.keep, .keep, .ext [.r (1), .c (3), .r (4), .c (6), .r (7), .c (9)], .ext [.c (2), .r (3), .c (5), .r (6), .c (8), .r (9)], .ext [.c (4), .r (2), .c (1), .r (8), .c (7), .r (5)]]

theorem inv_s111 : Inv 7 8 15 ps_s111 := by decide
theorem shp_s111 : ShapeOK ((7 : ℕ) : ℤ) ((8 : ℕ) : ℤ) ps_s111 sh_s111 := by decide
theorem inv1_s111 : Inv 12 12 24 ps1_s111 := by decide
theorem shp1_s111 : ShapeOK ((12 : ℕ) : ℤ) ((12 : ℕ) : ℤ) ps1_s111 shT_s111 := by decide
theorem vD_s111 : Valid 0 9 9 (9 + 9) D_s111 sh_s111 sh_s111 := by decide
theorem vDT_s111 : Valid 0 9 9 (9 + 9) DT_s111 shT_s111 shT_s111 := by decide
theorem lens_s111 : lens ps_s111 = [2, 2, 4, 7, 1] := rfl
theorem lens1_s111 : lens ps1_s111 = [2, 2, 7, 10, 4] := rfl
theorem blenD_s111 : blen D_s111 = [0, 0, 6, 6, 6] := rfl
theorem blenDT_s111 : blen DT_s111 = [0, 0, 6, 6, 6] := rfl

def term_C_s111 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_C_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_C_s111 : Valid 0 0 0 1 term_C_s111 sh_s111 fin_C_s111 := by decide

def term_CT_s111 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_CT_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_CT_s111 : Valid 0 0 0 1 term_CT_s111 shT_s111 fin_CT_s111 := by decide

def term_R1_s111 : List Act :=
  [.keep, .keep, .join [.c (1), .r (2)], .ext [.r (4), .c (2), .r (3), .c (4), .r (5), .c (3), .r (1)]]

def fin_R1_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R1_s111 : Valid 0 5 4 10 term_R1_s111 sh_s111 fin_R1_s111 := by decide

def term_R1T_s111 : List Act :=
  [.keep, .keep, .join [.r (1), .c (2)], .ext [.c (4), .r (2), .c (3), .r (4), .c (5), .r (3), .c (1)]]

def fin_R1T_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R1T_s111 : Valid 0 4 5 10 term_R1T_s111 shT_s111 fin_R1T_s111 := by decide

def term_R2_s111 : List Act :=
  [.keep, .keep, .join [.c (1), .r (3), .c (3), .r (2)], .ext [.r (4), .c (4), .r (5), .c (2), .r (1)]]

def fin_R2_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R2_s111 : Valid 0 5 4 10 term_R2_s111 sh_s111 fin_R2_s111 := by decide

def term_R2T_s111 : List Act :=
  [.keep, .keep, .join [.r (1), .c (3), .r (3), .c (2)], .ext [.c (4), .r (4), .c (5), .r (2), .c (1)]]

def fin_R2T_s111 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R2T_s111 : Valid 0 4 5 10 term_R2T_s111 shT_s111 fin_R2T_s111 := by decide

def ps_s75 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (5), .c (8)]⟩, ⟨false, [.c (1), .r (3), .c (7), .r (7)]⟩, ⟨true, [.c (6), .r (6), .c (5), .r (4), .c (4)]⟩]

def sh_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (0))⟩, ⟨false, some (.r (0))⟩, ⟨true, some (.c (-4))⟩]

def ps1_s75 : List Path :=
  [⟨true, [.c (3), .r (2)]⟩, ⟨true, [.c (0), .r (1)]⟩, ⟨true, [.c (2), .r (5), .c (8), .r (9), .c (11), .r (12)]⟩, ⟨false, [.c (1), .r (3), .c (7), .r (7), .c (9), .r (10), .c (12)]⟩, ⟨true, [.c (6), .r (6), .c (5), .r (4), .c (4), .r (11), .c (10), .r (8)]⟩]

def shT_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (0))⟩, ⟨false, some (.c (0))⟩, ⟨true, some (.r (-4))⟩]

def D_s75 : List Act :=
  [.keep, .keep, .ext [.r (2), .c (3), .r (5), .c (6), .r (8), .c (9)], .ext [.c (1), .r (3), .c (4), .r (6), .c (7), .r (9)], .ext [.r (4), .c (2), .r (1), .c (8), .r (7), .c (5)]]

def DT_s75 : List Act :=
  [.keep, .keep, .ext [.c (2), .r (3), .c (5), .r (6), .c (8), .r (9)], .ext [.r (1), .c (3), .r (4), .c (6), .r (7), .c (9)], .ext [.c (4), .r (2), .c (1), .r (8), .c (7), .r (5)]]

theorem inv_s75 : Inv 7 8 15 ps_s75 := by decide
theorem shp_s75 : ShapeOK ((7 : ℕ) : ℤ) ((8 : ℕ) : ℤ) ps_s75 sh_s75 := by decide
theorem inv1_s75 : Inv 12 12 24 ps1_s75 := by decide
theorem shp1_s75 : ShapeOK ((12 : ℕ) : ℤ) ((12 : ℕ) : ℤ) ps1_s75 shT_s75 := by decide
theorem vD_s75 : Valid 0 9 9 (9 + 9) D_s75 sh_s75 sh_s75 := by decide
theorem vDT_s75 : Valid 0 9 9 (9 + 9) DT_s75 shT_s75 shT_s75 := by decide
theorem lens_s75 : lens ps_s75 = [2, 2, 3, 4, 5] := rfl
theorem lens1_s75 : lens ps1_s75 = [2, 2, 6, 7, 8] := rfl
theorem blenD_s75 : blen D_s75 = [0, 0, 6, 6, 6] := rfl
theorem blenDT_s75 : blen DT_s75 = [0, 0, 6, 6, 6] := rfl

def term_C_s75 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_C_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_C_s75 : Valid 0 0 0 1 term_C_s75 sh_s75 fin_C_s75 := by decide

def term_CT_s75 : List Act :=
  [.keep, .keep, .join [], .keep]

def fin_CT_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_CT_s75 : Valid 0 0 0 1 term_CT_s75 shT_s75 fin_CT_s75 := by decide

def term_R1_s75 : List Act :=
  [.keep, .keep, .join [.r (2), .c (1)], .ext [.r (4), .c (2), .r (3), .c (4), .r (5), .c (3), .r (1)]]

def fin_R1_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R1_s75 : Valid 0 5 4 10 term_R1_s75 sh_s75 fin_R1_s75 := by decide

def term_R1T_s75 : List Act :=
  [.keep, .keep, .join [.c (2), .r (1)], .ext [.c (4), .r (2), .c (3), .r (4), .c (5), .r (3), .c (1)]]

def fin_R1T_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R1T_s75 : Valid 0 4 5 10 term_R1T_s75 shT_s75 fin_R1T_s75 := by decide

def term_R2_s75 : List Act :=
  [.keep, .keep, .join [.r (2), .c (3), .r (3), .c (1)], .ext [.r (4), .c (4), .r (5), .c (2), .r (1)]]

def fin_R2_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.r (-4))⟩]

theorem v_R2_s75 : Valid 0 5 4 10 term_R2_s75 sh_s75 fin_R2_s75 := by decide

def term_R2T_s75 : List Act :=
  [.keep, .keep, .join [.c (2), .r (3), .c (3), .r (1)], .ext [.c (4), .r (4), .c (5), .r (2), .c (1)]]

def fin_R2T_s75 : List Port :=
  [⟨true, none⟩, ⟨true, none⟩, ⟨true, none⟩, ⟨true, some (.c (-4))⟩]

theorem v_R2T_s75 : Valid 0 4 5 10 term_R2T_s75 shT_s75 fin_R2T_s75 := by decide

/-- Source `(7, 1)`, `H` pump steps, terminal `C`, C4 increment `M`. -/
theorem fam_s71_C (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 7 + 6 * H + 0, 1 + 3 * H + 0 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s71 shp_s71 (by norm_num) vD_s71 v_C_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s71, blenD_s71]
    simp [alen, term_C_s71]; omega
  · refine run inv1_s71 shp1_s71 (by norm_num) vDT_s71 v_CT_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s71, blenDT_s71]
    simp [alen, term_CT_s71]; omega

/-- Source `(9, 1)`, `H` pump steps, terminal `C`, C4 increment `M`. -/
theorem fam_s91_C (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 9 + 6 * H + 0, 1 + 3 * H + 0 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s91 shp_s91 (by norm_num) vD_s91 v_C_s91 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s91, blenD_s91]
    simp [alen, term_C_s91]; omega
  · refine run inv1_s91 shp1_s91 (by norm_num) vDT_s91 v_CT_s91 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s91, blenDT_s91]
    simp [alen, term_CT_s91]; omega

/-- Source `(11, 1)`, `H` pump steps, terminal `C`, C4 increment `M`. -/
theorem fam_s111_C (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 11 + 6 * H + 0, 1 + 3 * H + 0 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s111 shp_s111 (by norm_num) vD_s111 v_C_s111 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s111, blenD_s111]
    simp [alen, term_C_s111]; omega
  · refine run inv1_s111 shp1_s111 (by norm_num) vDT_s111 v_CT_s111 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s111, blenDT_s111]
    simp [alen, term_CT_s111]; omega

/-- Source `(7, 5)`, `H` pump steps, terminal `C`, C4 increment `M`. -/
theorem fam_s75_C (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 7 + 6 * H + 0, 5 + 3 * H + 0 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s75 shp_s75 (by norm_num) vD_s75 v_C_s75 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s75, blenD_s75]
    simp [alen, term_C_s75]; omega
  · refine run inv1_s75 shp1_s75 (by norm_num) vDT_s75 v_CT_s75 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s75, blenDT_s75]
    simp [alen, term_CT_s75]; omega

/-- Source `(9, 1)`, `H` pump steps, terminal `R2`, C4 increment `M`. -/
theorem fam_s91_R2 (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 9 + 6 * H + 4, 1 + 3 * H + 5 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s91 shp_s91 (by norm_num) vD_s91 v_R2_s91 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s91, blenD_s91]
    simp [alen, term_R2_s91]; omega
  · refine run inv1_s91 shp1_s91 (by norm_num) vDT_s91 v_R2T_s91 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s91, blenDT_s91]
    simp [alen, term_R2T_s91]; omega

/-- Source `(7, 1)`, `H` pump steps, terminal `R1`, C4 increment `M`. -/
theorem fam_s71_R1 (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 7 + 6 * H + 2, 1 + 3 * H + 7 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s71 shp_s71 (by norm_num) vD_s71 v_R1_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s71, blenD_s71]
    simp [alen, term_R1_s71]; omega
  · refine run inv1_s71 shp1_s71 (by norm_num) vDT_s71 v_R1T_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s71, blenDT_s71]
    simp [alen, term_R1T_s71]; omega

/-- Source `(7, 1)`, `H` pump steps, terminal `R2`, C4 increment `M`. -/
theorem fam_s71_R2 (H M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M 4) :
    Alpha ![2, 2, 7 + 6 * H + 4, 1 + 3 * H + 5 + M] := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' H
  · refine run inv_s71 shp_s71 (by norm_num) vD_s71 v_R2_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens_s71, blenD_s71]
    simp [alen, term_R2_s71]; omega
  · refine run inv1_s71 shp1_s71 (by norm_num) vDT_s71 v_R2T_s71 (by norm_num) (by decide) rfl
      (by decide) m ?_ M hM
    rw [iter_alen _ (by decide) _ _ (by decide), lens1_s71, blenDT_s71]
    simp [alen, term_R2T_s71]; omega

theorem congr4 {a b c d a' b' c' d' : ℕ} (h : Alpha ![a, b, c, d]) (e1 : a = a') (e2 : b = b')
    (e3 : c = c') (e4 : d = d') : Alpha ![a', b', c', d'] := by
  subst e1 e2 e3 e4; exact h

theorem adm4 {M : ℕ} (h1 : 9 ≤ M) (h2 : M ≠ 17) : M = 0 ∨ EndpointPathAdmissible M 4 :=
  Or.inr ⟨by omega, Or.inr h2⟩

/-- **R10 O22.**  Odd `c ≥ 7`, `n ≥ max(c,13)` (R10 §5 selection with resonance repair). -/
theorem o22 (c n : ℕ) (h7 : 7 ≤ c) (hodd : c % 2 = 1) (hcn : c ≤ n) (h13 : 13 ≤ n) :
    Alpha ![2, 2, c, n] := by
  obtain ⟨h, j, hj, hc⟩ : ∃ h j, j < 3 ∧ c = 7 + 2 * j + 6 * h :=
    ⟨(c - 7) / 6, ((c - 7) / 2) % 3, Nat.mod_lt _ (by norm_num), by omega⟩
  subst hc
  by_cases hM : n - 1 - 3 * h = 17
  · interval_cases j
    · rcases Nat.eq_zero_or_pos h with rfl | hh
      · exact congr4 (fam_s75_C 0 13 (adm4 (by norm_num) (by norm_num))) rfl rfl rfl (by omega)
      · obtain ⟨h', rfl⟩ : ∃ h', h = h' + 1 := ⟨h - 1, by omega⟩
        exact congr4 (fam_s91_R2 h' 15 (adm4 (by norm_num) (by norm_num))) rfl rfl (by omega)
          (by omega)
    · exact congr4 (fam_s71_R1 h 10 (adm4 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
    · exact congr4 (fam_s71_R2 h 12 (adm4 (by norm_num) (by norm_num))) rfl rfl (by omega) (by omega)
  · interval_cases j
    · exact congr4 (fam_s71_C h (n - 1 - 3 * h) (adm4 (by omega) hM)) rfl rfl (by omega) (by omega)
    · exact congr4 (fam_s91_C h (n - 1 - 3 * h) (adm4 (by omega) hM)) rfl rfl (by omega) (by omega)
    · exact congr4 (fam_s111_C h (n - 1 - 3 * h) (adm4 (by omega) hM)) rfl rfl (by omega) (by omega)

end AlphaSupply.O22
