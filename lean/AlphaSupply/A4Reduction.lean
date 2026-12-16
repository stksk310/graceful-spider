import AlphaSupply.A4Parts

/-!
# A4 reduced to exactly stated R10/R11 obligations

R11 `global/PROOF_R11_GLOBAL72_JA.md` splits the infinite side `n ≥ 72` into
branches.  The branches proved here in Lean are the unit arm, the 72 balanced
bases with the R10 §6 lift and C4 (`a4_near`), the three-arm cone and the
`(2,4,4,10)` source.  The remaining branches are stated below as propositions
with the exact hypotheses of the cited original proofs, so that each can be
discharged independently.  The finite bridge `13 ≤ n ≤ 71` is stated separately.

None of these propositions is assumed anywhere as an axiom: `a4_of_obligations`
takes them as explicit hypotheses.
-/
namespace AlphaSupply.R10
open Ariadne Half

/-- R10 `formula/PROOF_UNIFORM_RHO6_CONTINUATION_JA.md` with `PROOF_FIVE_JOINT_JA.md`
(R11 G72 §2 item 4): separated short arms. -/
def Separated : Prop := ∀ a b c n : ℕ, 2 ≤ a → a + 8 ≤ b → b ≤ c → c ≤ n → c / 2 + 26 ≤ n →
  Alpha ![a, b, c, n]

/-- R10 `global/PROOF_DIRECT_DOUBLE_RHO6_JA.md` (R11 G72 §3), shortest arm `4` or `5`.
R11 §4 uses that the output carries the balanced entry, hence the conclusion `Base`. -/
def DirectBalanced : Prop := ∀ A B C N : ℕ, (A = 4 ∨ A = 5) → A ≤ B → B ≤ A + 7 →
  A + 8 ≤ C → C / 2 + 23 ≤ N → Base A B C N 6

/-- R10 `global/PROOF_DIRECT_DOUBLE_RHO6_JA.md` (R11 G72 §3), the 28 keys with
shortest arm `2` or `3`. -/
def DirectSmall : Prop := ∀ A B C N : ℕ, (A = 2 ∨ A = 3) → A + 1 ≤ B → B ≤ A + 7 →
  12 ≤ C → B ≤ C → C / 2 + 23 ≤ N → Alpha ![A, B, C, N]

/-- R10 `pumps/PROOF_P22_SHARP13_JA.md` (with the even/odd pump proofs). -/
def P22 : Prop := ∀ c n : ℕ, 2 ≤ c → c ≤ n → 13 ≤ n → Alpha ![2, 2, c, n]

/-- R10 `pumps/PROOF_DOUBLE33_MONO_JA.md`. -/
def P33 : Prop := ∀ c n : ℕ, 22 ≤ c → c ≤ n → Alpha ![3, 3, c, n]

/-- R10 `finite/PROOF_TINY_SHARP_FAMILIES_JA.md`, the three families used by G72. -/
def Tiny : Prop := ∀ n : ℕ, 13 ≤ n →
  Alpha ![2, 3, 3, n] ∧ Alpha ![3, 3, 3, n] ∧ Alpha ![3, 4, 4, n]

/-- R10 §7 / R11 finite bridge: shortest arm at least `2`, longest `13..71`. -/
def FiniteBridge : Prop := ∀ a b c n : ℕ, 2 ≤ a → a ≤ b → b ≤ c → c ≤ n → 13 ≤ n → n ≤ 71 →
  Alpha ![a, b, c, n]

/-- The `(2,4,4,10)` canonical source (R11 `small_244`), checked by `decide`. -/
theorem src244 : Pat 0 ⟨[], 17, [], 1, []⟩ ⟨[], 19, [6, 15], 3, []⟩ ⟨[], 20, [5, 16], 2, []⟩
    ⟨[], 18, [10, 11, 9, 12, 8, 13, 7, 14, 4]⟩ := by decide

theorem base244 : Base 2 4 4 10 6 := Base.of_pat src244

/-- **R11 G72, infinite side.**  `n ≥ 72` from the branch obligations. -/
theorem g72 (hS : Separated) (hDB : DirectBalanced) (hDS : DirectSmall) (h22 : P22)
    (h33 : P33) (hT : Tiny) {a b c n : ℕ} (ha : 1 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hcn : c ≤ n) (hn : 72 ≤ n) : Alpha ![a, b, c, n] := by
  -- unit arm
  by_cases ha1 : a = 1
  · subst ha1; exact a4_unit hab hbc hcn (by omega)
  -- separated
  by_cases hd8 : a + 8 ≤ b
  · exact hS a b c n (by omega) hd8 hbc hcn (by omega)
  by_cases ha4 : 4 ≤ a
  · by_cases he : c ≤ a + 7
    · exact a4_near ha4 hab hbc he hcn hn
    · -- direct normalized: base (A, A+d, A+e, n-s), then s half steps
      have hA : 4 + a % 2 = 4 ∨ 4 + a % 2 = 5 := by omega
      set s := (a - (4 + a % 2)) / 2
      have hB := hDB (4 + a % 2) (b - 2 * s) (c - 2 * s) (n - s) hA (by omega) (by omega)
        (by omega) (by omega)
      have h := (hB.lift s).alpha 0 (Or.inl rfl)
      have e1 : 4 + a % 2 + 2 * s = a := by omega
      have e2 : b - 2 * s + 2 * s = b := by omega
      have e3 : c - 2 * s + 2 * s = c := by omega
      have e4 : n - s + s + 0 = n := by omega
      rwa [e1, e2, e3, e4] at h
  -- shortest arm 2 or 3, b ≤ a + 7
  have ha23 : a = 2 ∨ a = 3 := by omega
  by_cases hab' : a = b
  · subst hab'
    rcases ha23 with rfl | rfl
    · exact h22 c n hbc hcn (by omega)
    · by_cases hc22 : 22 ≤ c
      · exact h33 c n hc22 hcn
      by_cases hc3 : c = 3
      · subst hc3; exact (hT n (by omega)).2.1
      · exact alpha_cone (a3 3 3 c (by omega) le_rfl hbc (by
          unfold exceptional3; simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil,
            or_false]; omega)) ⟨by omega, Or.inr (by omega)⟩
  by_cases hc12 : 12 ≤ c
  · exact hDS a b c n ha23 (by omega) (by omega) hc12 hbc (by omega)
  -- c ≤ 11: tiny families, the 244 source, otherwise the cone
  by_cases h233 : a = 2 ∧ b = 3 ∧ c = 3
  · obtain ⟨rfl, rfl, rfl⟩ := h233; exact (hT n (by omega)).1
  by_cases h344 : a = 3 ∧ b = 4 ∧ c = 4
  · obtain ⟨rfl, rfl, rfl⟩ := h344; exact (hT n (by omega)).2.2
  by_cases h244 : a = 2 ∧ b = 4 ∧ c = 4
  · obtain ⟨rfl, rfl, rfl⟩ := h244
    have h := base244.alpha (n - 10) (Or.inr (adm6 (by omega) (by omega)))
    rwa [show 10 + (n - 10) = n by omega] at h
  · refine alpha_cone (a3 a b c (by omega) hab hbc ?_) ⟨by omega, Or.inr (by omega)⟩
    unfold exceptional3
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false]
    omega

/-- **A4 from the R10/R11 obligations.** -/
theorem a4_of_obligations (hS : Separated) (hDB : DirectBalanced) (hDS : DirectSmall)
    (h22 : P22) (h33 : P33) (hT : Tiny) (hF : FiniteBridge) : A4 := by
  intro a b c d ha hab hbc hcd hd
  by_cases ha1 : a = 1
  · subst ha1; exact a4_unit hab hbc hcd hd
  by_cases hd72 : 72 ≤ d
  · exact g72 hS hDB hDS h22 h33 hT ha hab hbc hcd hd72
  · exact hF a b c d (by omega) hab hbc hcd hd (by omega)

end AlphaSupply.R10
