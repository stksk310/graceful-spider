import AlphaSupply.Half
import AlphaSupply.Spec
import Ariadne.Core.LeafExtension
import Ariadne.Core.EndpointPaths
import Mathlib.Tactic.FinCases

/-!
# Balanced bases supply whole families (R10 §6 + C4)

A `Base a b c n r` is a list-form four-arm hub-zero α-labeling carrying the
balanced seven-port entry (`Pat`), with arm lengths `(a,b,c,n)` and tail leaf
distance `r`.  By `Pat.iter` it lifts to `(a+2s,b+2s,c+2s,n+s)`; by Ariadne's
C4 leaf extension (`leafExtension_exists`, `endpointAlphaPath`) the tail can
then be lengthened by any `M` with `M = 0` or `EndpointPathAdmissible M r`.
-/
namespace AlphaSupply.Half
open Ariadne

theorem hasShape4 (s0 s1 s2 : Short) (t : Tail) :
    HasShape ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length] (arms s0 s1 s2 t) := by
  refine ⟨rfl, ?_⟩
  intro i
  fin_cases i <;> rfl

theorem Tail.arm_ne_nil (t : Tail) : t.arm ≠ [] := by simp [Tail.arm]

theorem Tail.getLast_arm (t : Tail) : t.arm.getLast t.arm_ne_nil = t.leaf := by
  have := t.arm_getLast
  rw [List.getLast?_eq_getLast t.arm_ne_nil] at this
  exact Option.some.inj this

theorem Tail.getD_last (t : Tail) : t.arm.getD (t.arm.length - 1) 0 = t.leaf := by
  have hpos : t.arm.length - 1 < t.arm.length := by simp [Tail.arm]
  rw [← t.getLast_arm, List.getLast_eq_getElem, List.getD_eq_getElem?_getD,
    List.getElem?_eq_getElem hpos]
  rfl

theorem fromArms_leaf3 (s0 s1 s2 : Short) (t : Tail) :
    fromArms ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length] 0 (arms s0 s1 s2 t)
      (armLeaf ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length] 3) = t.leaf := by
  have hpos : t.arm.length ≠ 0 := by simp [Tail.arm]
  unfold armLeaf
  rw [dif_neg (by simpa using hpos)]
  simp only [fromArms, arms]
  exact t.getD_last

/-- The balanced labeling as an Ariadne hub-zero α-labeling, with its tail leaf distance. -/
theorem Pat.alpha_leaf {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) :
    ∃ f : SpiderVertex ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length] → ℕ,
      HubZero f ∧ AlphaCutoff f (kappa ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length]) ∧
      boundaryDistance (kappa ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length])
        (f (armLeaf ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length] 3)) =
        tailDist s0 s1 s2 t := by
  refine ⟨fromArms _ 0 (arms s0 s1 s2 t), rfl, h.alpha.alphaCutoff (hasShape4 s0 s1 s2 t), ?_⟩
  rw [fromArms_leaf3, ← lcut_eq_kappa (hasShape4 s0 s1 s2 t)]
  rfl

theorem lengthenArm_four (a b c n m : ℕ) :
    lengthenArm ![a, b, c, n] (3 : Fin 4) m = ![a, b, c, n + m] := by
  funext i
  fin_cases i <;> simp [lengthenArm]

/-- **C4 after the lift.**  Any admissible tail increment. -/
theorem Pat.extend {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M (tailDist s0 s1 s2 t)) :
    Alpha ![s0.arm.length, s1.arm.length, s2.arm.length, t.arm.length + M] := by
  obtain ⟨f, hz, ha, hb⟩ := h.alpha_leaf
  rcases hM with rfl | hM
  · exact ⟨f, hz, ha⟩
  · obtain ⟨g, hg, hga, -⟩ := leafExtension_exists (endpointAlphaPath M _ hM) ha hz hb
    exact Eq.mp (congrArg (fun L : Fin 4 → ℕ => ∃ g : SpiderVertex L → ℕ,
      HubZero g ∧ AlphaCutoff g (kappa L)) (lengthenArm_four _ _ _ _ M)) ⟨g, hg, hga⟩

/-- A balanced base: lengths `(a,b,c,n)`, tail leaf distance `r`. -/
def Base (a b c n r : ℕ) : Prop :=
  ∃ p : ℕ, ∃ s0 s1 s2 : Short, ∃ t : Tail, Pat p s0 s1 s2 t ∧ s0.arm.length = a ∧
    s1.arm.length = b ∧ s2.arm.length = c ∧ t.arm.length = n ∧ tailDist s0 s1 s2 t = r

theorem Base.lift {a b c n r : ℕ} (h : Base a b c n r) (s : ℕ) :
    Base (a + 2 * s) (b + 2 * s) (c + 2 * s) (n + s) r := by
  obtain ⟨p, s0, s1, s2, t, hp, rfl, rfl, rfl, rfl, rfl⟩ := h
  obtain ⟨hp', e0, e1, e2, e3, ed⟩ := hp.iter s
  exact ⟨p, _, _, _, _, hp', e0, e1, e2, e3, ed⟩

theorem Base.alpha {a b c n r : ℕ} (h : Base a b c n r) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M r) : Alpha ![a, b, c, n + M] := by
  obtain ⟨p, s0, s1, s2, t, hp, rfl, rfl, rfl, rfl, rfl⟩ := h
  exact hp.extend M hM

/-- Lift and extend in one statement. -/
theorem Base.supply {a b c n r : ℕ} (h : Base a b c n r) (s M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M r) :
    Alpha ![a + 2 * s, b + 2 * s, c + 2 * s, n + s + M] :=
  (h.lift s).alpha M hM

/-- From a checked `Pat` certificate. -/
theorem Base.of_pat {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) :
    Base s0.arm.length s1.arm.length s2.arm.length t.arm.length (tailDist s0 s1 s2 t) :=
  ⟨p, s0, s1, s2, t, h, rfl, rfl, rfl, rfl, rfl⟩

end AlphaSupply.Half
