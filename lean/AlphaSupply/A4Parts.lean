import AlphaSupply.G72Bases
import AlphaSupply.Basic
import AlphaSupply.Two
import AlphaSupply.Three
import Ariadne.Seven.OneArm

/-!
# A4: the parts proved without new finite data

* `alpha_unit2`, `alpha_unit3`: a unit arm in front (`fuse_alphaCore` with the
  one-edge core).  This closes A4 when the shortest arm is `1` (R11 G72 §7).
* `alpha_cone`: a three-arm α-labeling plus a C4 tail from the hub (R11 §6).
* `a4_near`: R11 G72 §5, the 72 balanced bases, half steps and C4.
-/
namespace AlphaSupply
open Ariadne Half

theorem append_one_two (b c : ℕ) : appendLengths ![1] ![b, c] = ![1, b, c] := by
  funext i; fin_cases i <;> rfl

theorem append_one_three (a b c : ℕ) : appendLengths ![1] ![a, b, c] = ![1, a, b, c] := by
  funext i; fin_cases i <;> rfl

theorem append_three_one (a b c n : ℕ) : appendLengths ![a, b, c] ![n] = ![a, b, c, n] := by
  funext i; fin_cases i <;> rfl

@[simp] theorem kappa_three (a b c : ℕ) : kappa ![a, b, c] = a / 2 + b / 2 + c / 2 := by
  simp [kappa, Fin.sum_univ_three]

theorem unitCore : HasAlphaCore ![1] 0 := ⟨oneLabel, oneLabel_core⟩

theorem alpha_unit2 {b c : ℕ} (h : Alpha ![b, c]) : Alpha ![1, b, c] := by
  have h2 : HasAlphaCore ![b, c] (0 + kappa ![1]) := by simpa using h.toCore
  have := HasAlphaCore.fuse_alphaCore unitCore h2
  rw [append_one_two] at this
  exact HasAlphaCore.toAlpha this

theorem alpha_unit3 {a b c : ℕ} (h : Alpha ![a, b, c]) : Alpha ![1, a, b, c] := by
  have h2 : HasAlphaCore ![a, b, c] (0 + kappa ![1]) := by simpa using h.toCore
  have := HasAlphaCore.fuse_alphaCore unitCore h2
  rw [append_one_three] at this
  exact HasAlphaCore.toAlpha this

/-- The three-arm cone: a C4 tail from the hub (`r = κ(a,b,c)`). -/
theorem alpha_cone {a b c n : ℕ} (h : Alpha ![a, b, c])
    (hn : EndpointPathAdmissible n (a / 2 + b / 2 + c / 2)) : Alpha ![a, b, c, n] := by
  have h2 : HasAlphaCore ![n] (0 + kappa ![a, b, c]) := by
    rw [kappa_three, Nat.zero_add]; exact oneArmAlphaCore n _ hn
  have := HasAlphaCore.fuse_alphaCore h.toCore h2
  rw [append_three_one] at this
  exact HasAlphaCore.toAlpha this

theorem not_exceptional3_of_large {a b c : ℕ} (hc : 7 ≤ c) : ¬ exceptional3 a b c := by
  unfold exceptional3
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false]
  omega

/-- A4 with a unit shortest arm (R11 G72 §7). -/
theorem a4_unit {b c d : ℕ} (hb : 1 ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) (hd : 13 ≤ d) :
    Alpha ![1, b, c, d] := by
  by_cases hb1 : b = 1
  · subst hb1
    by_cases hc1 : c = 1
    · subst hc1
      exact alpha_unit3 (alpha_unit2 (a2 1 d (le_refl _) (by omega) (by simp)))
    · exact alpha_unit3 (alpha_unit2 (a2 c d (by omega) (by omega)
        (by intro h; simp only [Prod.mk.injEq] at h; omega)))
  · exact alpha_unit3 (a3 b c d (by omega) hbc hcd (not_exceptional3_of_large (by omega)))

/-- Admissibility for tail distance `6`. -/
theorem adm6 {M : ℕ} (h1 : 13 ≤ M) (h2 : M ≠ 25) : EndpointPathAdmissible M 6 :=
  ⟨by omega, Or.inr h2⟩

/-- **R11 G72 §5.**  Shortest arm at least `4`, the three short arms within width `7`,
any tail `n` with admissible margin over the normalized base. -/
theorem a4_cluster {a b c n : ℕ} (ha : 4 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hce : c ≤ a + 7)
    (hM : n = tail72 (4 + a % 2) (b - a) (c - a) + (a - (4 + a % 2)) / 2 ∨
      (13 + tail72 (4 + a % 2) (b - a) (c - a) + (a - (4 + a % 2)) / 2 ≤ n ∧
        n ≠ 25 + tail72 (4 + a % 2) (b - a) (c - a) + (a - (4 + a % 2)) / 2)) :
    Alpha ![a, b, c, n] := by
  have hA : 4 + a % 2 = 4 ∨ 4 + a % 2 = 5 := by omega
  have hB := base72 (4 + a % 2) (b - a) (c - a) hA (by omega) (by omega)
  set T := tail72 (4 + a % 2) (b - a) (c - a)
  set s := (a - (4 + a % 2)) / 2
  have h := hB.supply s (n - (T + s)) (by
    rcases hM with hM | ⟨h1, h2⟩
    · left; omega
    · right; exact adm6 (by omega) (by omega))
  have e1 : 4 + a % 2 + 2 * s = a := by omega
  have e2 : 4 + a % 2 + (b - a) + 2 * s = b := by omega
  have e3 : 4 + a % 2 + (c - a) + 2 * s = c := by omega
  have e4 : T + s + (n - (T + s)) = n := by
    rcases hM with hM | ⟨h1, -⟩ <;> omega
  rwa [e1, e2, e3, e4] at h

/-- **R11 G72 §5, unbounded form.**  For `n ≥ 72` the margin is automatic. -/
theorem a4_near {a b c n : ℕ} (ha : 4 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hce : c ≤ a + 7)
    (hcn : c ≤ n) (hn : 72 ≤ n) : Alpha ![a, b, c, n] := by
  have hA : 4 + a % 2 = 4 ∨ 4 + a % 2 = 5 := by omega
  have hm := tail72_margin (4 + a % 2) (b - a) (c - a) hA (by omega) (by omega)
  exact a4_cluster ha hab hbc hce (Or.inr ⟨by omega, by omega⟩)

end AlphaSupply
