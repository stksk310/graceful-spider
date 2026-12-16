import AlphaSupply.Final
import AlphaSupply.P22
import AlphaSupply.P33
import AlphaSupply.Uniform
import AlphaSupply.Joint
import AlphaSupply.DoubleSel

/-!
# Router obligations discharged; A4 reduced to the finite bridge

* `R10.Separated` from the uniform ρ6 continuation (U6, condition 1) and the five-port
  joint theorem (J1).
* `R10.DirectSmall` from the direct double router (`Double.direct23`).
* The direct branch with shortest arm `a ≥ 4` is proved for every `a` directly
  (`Double.direct4`, even/odd seven-port growth), so the R11 `DirectBalanced`
  statement (a `Base` for the balanced lift) is no longer needed: `g72'` is R11 G72 with
  that branch replaced.
-/
namespace AlphaSupply.R10
open Ariadne Half

theorem separated : Separated := by
  intro a b c n h2 hab hbc hcn hn
  by_cases hg : b + 8 ≤ c
  · exact Uni.uniform a b c n h2 hab hg (by omega)
  · exact Joint.joint a b c n h2 hab hbc (by omega) (by omega)

theorem directSmall : DirectSmall := by
  intro A B C N hA hB1 hB2 hC hBC hN
  exact Double.direct23 A B C N hA hB1 hB2 hC hN

theorem p22 : P22 := P22.p22
theorem p33 : P33 := P33.p33

/-- **R11 G72** (`n ≥ 72`), unconditional. -/
theorem g72' {a b c n : ℕ} (ha : 1 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hcn : c ≤ n)
    (hn : 72 ≤ n) : Alpha ![a, b, c, n] := by
  have hT := tiny_ok
  by_cases ha1 : a = 1
  · subst ha1; exact a4_unit hab hbc hcn (by omega)
  by_cases hd8 : a + 8 ≤ b
  · exact separated a b c n (by omega) hd8 hbc hcn (by omega)
  by_cases ha4 : 4 ≤ a
  · by_cases he : c ≤ a + 7
    · exact a4_near ha4 hab hbc he hcn hn
    · exact Double.direct4 a b c n ha4 hab (by omega) (by omega) (by omega)
  have ha23 : a = 2 ∨ a = 3 := by omega
  by_cases hab' : a = b
  · subst hab'
    rcases ha23 with rfl | rfl
    · exact p22 c n hbc hcn (by omega)
    · by_cases hc22 : 22 ≤ c
      · exact p33 c n hc22 hcn
      by_cases hc3 : c = 3
      · subst hc3; exact (hT n (by omega)).2.1
      · exact alpha_cone (a3 3 3 c (by omega) le_rfl hbc (by
          unfold exceptional3; simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil,
            or_false]; omega)) ⟨by omega, Or.inr (by omega)⟩
  by_cases hc12 : 12 ≤ c
  · exact directSmall a b c n ha23 (by omega) (by omega) hc12 hbc (by omega)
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

/-- **A4 from the finite bridge alone.** -/
theorem a4_of_bridge (hF : FiniteBridge) : A4 := by
  intro a b c d ha hab hbc hcd hd
  by_cases ha1 : a = 1
  · subst ha1; exact a4_unit hab hbc hcd hd
  by_cases hd72 : 72 ≤ d
  · exact g72' ha hab hbc hcd hd72
  · exact hF a b c d (by omega) hab hbc hcd hd (by omega)

end AlphaSupply.R10

namespace AlphaSupply

/-- **The 8–10 arm theorem, with every infinite R10/R11 obligation discharged.**
The only remaining hypothesis is the finite bridge `13 ≤ n ≤ 71`. -/
theorem graceful810_of_bridge (hF : R10.FiniteBridge) (L : Spider.Arms)
    (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L :=
  graceful810_of_A4 (R10.a4_of_bridge hF) L n p

end AlphaSupply
