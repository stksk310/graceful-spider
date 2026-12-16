import Conclusion
import AlphaSupply.Bridge
import AlphaSupply.Two
import AlphaSupply.Three

/-!
# Integration with R02 `Spider.Pack.fromAlpha`

`AlphaSupply.a2` and `AlphaSupply.a3` are transported through the bridge
`alpha_of_hasAlphaHubZero` to the first two fields of R02's
`Spider.Pack.AlphaBase`.  The four-arm field is transported from the
natural-number statement `AlphaSupply.A4`.
-/
namespace AlphaSupply
open Ariadne

theorem armS_two (a b : Int) : armS [a, b] = ![a.toNat, b.toNat] := by
  funext i
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl

theorem armS_three (a b c : Int) : armS [a, b, c] = ![a.toNat, b.toNat, c.toNat] := by
  funext i
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl

theorem armS_four (a b c d : Int) :
    armS [a, b, c, d] = ![a.toNat, b.toNat, c.toNat, d.toNat] := by
  funext i
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl
  | ⟨3, _⟩ => rfl

/-- R02 field `two`. -/
theorem r02_two : ∀ a b : Int, 1 ≤ a → 1 ≤ b → (a ≠ 2 ∨ b ≠ 2) → Spider.Alpha [a, b] := by
  intro a b ha hb hne
  apply alpha_of_hasAlphaHubZero [a, b] (by simp; omega)
  rw [armS_two]
  exact a2 a.toNat b.toNat (by omega) (by omega)
    (by intro h; simp only [Prod.mk.injEq] at h; omega)

theorem not_exceptional3 {a b c : Int} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : ¬ Nine.exceptional a b c) : ¬ exceptional3 a.toNat b.toNat c.toNat := by
  intro e
  apply h
  have ea : a = (a.toNat : Int) := by omega
  have eb : b = (b.toNat : Int) := by omega
  have ec : c = (c.toNat : Int) := by omega
  rw [ea, eb, ec]
  unfold exceptional3 at e
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at e
  rcases e with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ |
      ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ <;>
    (rw [h1, h2, h3]; unfold Nine.exceptional; decide)

/-- R02 field `three`. -/
theorem r02_three : ∀ a b c : Int, 2 ≤ a → a ≤ b → b ≤ c → ¬ Nine.exceptional a b c →
    Spider.Alpha [a, b, c] := by
  intro a b c ha hab hbc hne
  apply alpha_of_hasAlphaHubZero [a, b, c] (by simp; omega)
  rw [armS_three]
  exact a3 a.toNat b.toNat c.toNat (by omega) (by omega) (by omega)
    (not_exceptional3 (by omega) (by omega) (by omega) hne)

/-- R02 field `four`, from the natural-number statement. -/
theorem r02_four (h4 : A4) : ∀ a b c d : Int, 1 ≤ a → a ≤ b → b ≤ c → c ≤ d → 13 ≤ d →
    Spider.Alpha [a, b, c, d] := by
  intro a b c d ha hab hbc hcd hd
  apply alpha_of_hasAlphaHubZero [a, b, c, d] (by simp; omega)
  rw [armS_four]
  exact h4 a.toNat b.toNat c.toNat d.toNat (by omega) (by omega) (by omega) (by omega) (by omega)

/-- R02's `AlphaBase`, with only the four-arm field still an input. -/
theorem alphaBase_of_A4 (h4 : A4) : Spider.Pack.AlphaBase :=
  ⟨r02_two, r02_three, r02_four h4⟩

/-- **Conditional final theorem.**  Only `A4` (the four-arm α-supply) remains. -/
theorem graceful810_of_A4 (h4 : A4) (L : Spider.Arms)
    (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L :=
  Spider.Pack.fromAlpha (alphaBase_of_A4 h4) L n p

end AlphaSupply
