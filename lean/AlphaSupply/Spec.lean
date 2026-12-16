import Ariadne.Core.CompositionSpec

/-!
# The α-supply specification (R02 `AlphaBase`, reconstructed)

`Alpha l` is a hub-zero α-labeling of the spider with arm lengths `l` whose
α-cut is the canonical `κ(l) = Σ ⌊lᵢ/2⌋`.  Concretely, `HasAlphaHubZero l`
unfolds to: there is `f : SpiderVertex l → ℕ` with

* `f none = 0` (hub label zero);
* `f` is a bijection onto `[0, N]`, `N = Σ lᵢ` (vertex labels);
* the absolute edge differences form a bijection onto `[1, N]`;
* `κ(l) ≤ N` and every edge has one end `≤ κ(l)` and the other `> κ(l)`.

This is exactly the condition described for `Alpha` in the R02 hand-over:
hub label 0 and cut fixed at the sum of the floor halves of the arm lengths.
-/
namespace AlphaSupply
open Ariadne

/-- Hub-zero α-labeling with the canonical cut `κ`. -/
abbrev Alpha {n : ℕ} (l : Fin n → ℕ) : Prop := HasAlphaHubZero l

/-- The eleven sorted three-arm exceptions `Nine.exceptional` of R02. -/
def exceptional3 (a b c : ℕ) : Prop :=
  (a, b, c) ∈ ([(2,2,2), (2,2,3), (2,2,4), (2,2,6), (2,3,3), (2,4,4),
    (3,3,3), (3,4,4), (4,4,4), (4,4,5), (4,4,6)] : List (ℕ × ℕ × ℕ))

instance (a b c : ℕ) : Decidable (exceptional3 a b c) := by
  unfold exceptional3; infer_instance

/-- A2: every two-arm spider except `(2,2)`. -/
def A2 : Prop := ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a, b) ≠ (2, 2) → Alpha ![a, b]

/-- A3: every sorted three-arm spider with shortest arm at least two,
outside the eleven exceptions. -/
def A3 : Prop := ∀ a b c : ℕ, 2 ≤ a → a ≤ b → b ≤ c → ¬ exceptional3 a b c →
  Alpha ![a, b, c]

/-- A4: every sorted four-arm spider whose longest arm is at least 13. -/
def A4 : Prop := ∀ a b c d : ℕ, 1 ≤ a → a ≤ b → b ≤ c → c ≤ d → 13 ≤ d →
  Alpha ![a, b, c, d]

/-- The three supply obligations of R02 `BaseAlpha.lean`. -/
structure AlphaBase : Prop where
  two : A2
  three : A3
  four : A4

end AlphaSupply
