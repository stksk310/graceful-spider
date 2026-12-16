import AlphaSupply.Supply

/-!
# Plain four-arm sources with a tail port (C4 only)

`Src A0 A1 A2 A3 r` is a list-form four-arm hub-zero α-labeling whose fourth
arm (the *tail*) ends at a leaf of boundary distance `r` from the cut.  Unlike
`Half.Pat` no balanced entry is required: such a source only supports the C4
tail extension (`leafExtension_exists`), which lengthens the tail by any `M`
with `M = 0` or `EndpointPathAdmissible M r`.

This is the form of the R10 tiny families, the R10/R11 P22 sources and the
finite residual sources: every certificate is checked by `decide`.
-/
namespace AlphaSupply.Plain
open Ariadne Half

/-- A checked four-arm source with tail leaf distance `r`. -/
structure Src (A0 A1 A2 A3 : List ℕ) (r : ℕ) : Prop where
  alpha : LAlpha [A0, A1, A2, A3]
  ne : A3 ≠ []
  dist : boundaryDistance (lcut [A0, A1, A2, A3]) (A3.getLastD 0) = r

instance (A0 A1 A2 A3 : List ℕ) (r : ℕ) : Decidable (Src A0 A1 A2 A3 r) :=
  decidable_of_iff (LAlpha [A0, A1, A2, A3] ∧ A3 ≠ [] ∧
      boundaryDistance (lcut [A0, A1, A2, A3]) (A3.getLastD 0) = r)
    ⟨fun ⟨a, b, c⟩ => ⟨a, b, c⟩, fun ⟨a, b, c⟩ => ⟨a, b, c⟩⟩

theorem hasShape (A0 A1 A2 A3 : List ℕ) :
    HasShape ![A0.length, A1.length, A2.length, A3.length] [A0, A1, A2, A3] := by
  refine ⟨rfl, ?_⟩
  intro i
  fin_cases i <;> rfl

theorem getD_last (A : List ℕ) (hA : A ≠ []) : A.getD (A.length - 1) 0 = A.getLastD 0 := by
  have hpos : A.length - 1 < A.length := by
    have : A.length ≠ 0 := by simpa using hA
    omega
  rw [List.getLastD_eq_getLast?, List.getLast?_eq_getLast hA, List.getLast_eq_getElem,
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hpos]

theorem fromArms_leaf (A0 A1 A2 A3 : List ℕ) (hA : A3 ≠ []) :
    fromArms ![A0.length, A1.length, A2.length, A3.length] 0 [A0, A1, A2, A3]
      (armLeaf ![A0.length, A1.length, A2.length, A3.length] 3) = A3.getLastD 0 := by
  have hpos : A3.length ≠ 0 := by simpa using hA
  unfold armLeaf
  rw [dif_neg (by simpa using hpos)]
  simp only [fromArms]
  exact getD_last A3 hA

/-- **C4 from a plain source.** -/
theorem Src.extend {A0 A1 A2 A3 : List ℕ} {r : ℕ} (h : Src A0 A1 A2 A3 r) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M r) :
    Alpha ![A0.length, A1.length, A2.length, A3.length + M] := by
  have ha := h.alpha.alphaCutoff (hasShape A0 A1 A2 A3)
  have hb : boundaryDistance (kappa ![A0.length, A1.length, A2.length, A3.length])
      (fromArms ![A0.length, A1.length, A2.length, A3.length] 0 [A0, A1, A2, A3]
        (armLeaf ![A0.length, A1.length, A2.length, A3.length] 3)) = r := by
    rw [fromArms_leaf A0 A1 A2 A3 h.ne, ← lcut_eq_kappa (hasShape A0 A1 A2 A3)]
    exact h.dist
  rcases hM with rfl | hM
  · exact ⟨fromArms _ 0 [A0, A1, A2, A3], rfl, ha⟩
  · obtain ⟨g, hg, hga, -⟩ := leafExtension_exists (endpointAlphaPath M _ hM) ha rfl hb
    exact Eq.mp (congrArg (fun L : Fin 4 → ℕ => ∃ g : SpiderVertex L → ℕ,
      HubZero g ∧ AlphaCutoff g (kappa L)) (lengthenArm_four _ _ _ _ M)) ⟨g, hg, hga⟩

/-- A plain source of lengths `(a,b,c,n)` and tail leaf distance `r`. -/
def Leaf (a b c n r : ℕ) : Prop :=
  ∃ A0 A1 A2 A3 : List ℕ, Src A0 A1 A2 A3 r ∧ A0.length = a ∧ A1.length = b ∧
    A2.length = c ∧ A3.length = n

theorem Leaf.of_src {A0 A1 A2 A3 : List ℕ} {r : ℕ} (h : Src A0 A1 A2 A3 r) :
    Leaf A0.length A1.length A2.length A3.length r :=
  ⟨A0, A1, A2, A3, h, rfl, rfl, rfl, rfl⟩

theorem Leaf.alpha {a b c n r : ℕ} (h : Leaf a b c n r) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M r) : Alpha ![a, b, c, n + M] := by
  obtain ⟨A0, A1, A2, A3, hs, rfl, rfl, rfl, rfl⟩ := h
  exact hs.extend M hM

theorem Leaf.alpha0 {a b c n r : ℕ} (h : Leaf a b c n r) : Alpha ![a, b, c, n] :=
  h.alpha 0 (Or.inl rfl)

/-- Tail `N ≥ n` reached from a source of tail `n` by an admissible increment. -/
theorem Leaf.reach {a b c n r N : ℕ} (h : Leaf a b c n r) (hN : n + 2 * r + 1 ≤ N)
    (hne : r = 0 ∨ N ≠ n + 4 * r + 1) : Alpha ![a, b, c, N] := by
  have e : N = n + (N - n) := by omega
  rw [e]
  exact h.alpha (N - n) (Or.inr ⟨by omega, by omega⟩)

/-- A balanced base is in particular a plain source. -/
theorem Leaf.of_base {a b c n r : ℕ} (h : Base a b c n r) : Leaf a b c n r := by
  obtain ⟨p, s0, s1, s2, t, hp, rfl, rfl, rfl, rfl, rfl⟩ := h
  refine ⟨s0.arm, s1.arm, s2.arm, t.arm, ⟨hp.alpha, t.arm_ne_nil, ?_⟩, rfl, rfl, rfl, rfl⟩
  have : t.arm.getLastD 0 = t.leaf := by
    rw [List.getLastD_eq_getLast?, List.getLast?_eq_getLast t.arm_ne_nil, t.getLast_arm]
    rfl
  rw [this]
  rfl

end AlphaSupply.Plain
