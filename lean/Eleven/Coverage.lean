import AlphaSupply.Leaf

/- Arbitrary arity. The tail to extend is placed first in the list.
   The list-shape conversion follows AlphaSupply.CloseReach. -/
namespace Spider.TailCoverage
open Ariadne AlphaSupply

def Seed (ls : List ℕ) (p : ℕ × ℕ) : Prop :=
  ∃ (a : List ℕ) (xs : List (List ℕ)), LAlpha (a :: xs) ∧ a ≠ [] ∧
    xs.map List.length = ls ∧ a.length = p.1 ∧
    boundaryDistance (lcut (a :: xs)) (a.getLastD 0) = p.2

def Reaches (p : ℕ × ℕ) (g : ℕ) : Prop :=
  g = p.1 ∨ p.1 + 2*p.2 < g ∧ (p.2 = 0 ∨ g ≠ p.1 + 4*p.2 + 1)

instance (p : ℕ × ℕ) (g : ℕ) : Decidable (Reaches p g) := by
  unfold Reaches
  infer_instance

private theorem shape (xs : List (List ℕ)) : HasShape (xs.map List.length).get xs := by
  refine ⟨by simp, ?_⟩
  intro i
  have hi : i.val < xs.length := by simpa using i.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some,
      List.get_eq_getElem, List.getElem_map]

private theorem longer (l M : ℕ) (ls : List ℕ) :
    lengthenArm (l :: ls).get (0 : Fin (ls.length + 1)) M = ((l + M) :: ls).get := by
  funext i
  refine Fin.cases ?_ (fun j => ?_) i
  · rfl
  · simp [lengthenArm]

theorem Seed.alpha {ls : List ℕ} {p : ℕ × ℕ} {g : ℕ}
    (seed : Seed ls p) (reach : Reaches p g) : Alpha (g :: ls).get := by
  obtain ⟨a, xs, h, hne, rfl, ht, hr⟩ := seed
  have hs := shape (a :: xs)
  rcases reach with eq | ext
  · rw [eq, ← ht]
    exact h.toAlpha hs
  have hd : boundaryDistance (kappa ((a :: xs).map List.length).get)
      (fromArms ((a :: xs).map List.length).get 0 (a :: xs)
        (armLeaf ((a :: xs).map List.length).get (0 : Fin ((xs.map List.length).length + 1)))) = p.2 := by
    rw [← lcut_eq_kappa hs, armLeaf, dif_neg (by simpa using hne)]
    change boundaryDistance _ (a.getD (a.length - 1) 0) = _
    rwa [Plain.getD_last a hne]
  have hm : EndpointPathAdmissible (g - a.length) p.2 := ⟨by omega, by omega⟩
  obtain ⟨f, hz, ha, _⟩ := leafExtension_exists (endpointAlphaPath _ _ hm)
    (h.alphaCutoff hs) rfl hd
  have e : g = a.length + (g - a.length) := by omega
  rw [e, ← longer]
  exact ⟨f, hz, ha⟩

theorem cover (ls : List ℕ) (B : List (ℕ × ℕ)) (start last : ℕ)
    (rows : ∀ p ∈ B, Seed ls p)
    (upper : ∃ p ∈ B, p.1 + 4*p.2 + 1 ≤ last)
    (window : ∀ g ∈ List.range (last+1), start ≤ g → ∃ p ∈ B, Reaches p g)
    (g : ℕ) (hg : start ≤ g) : Alpha (g :: ls).get := by
  by_cases e : g ≤ last
  · obtain ⟨p, hp, hr⟩ := window g (List.mem_range.mpr (by omega)) hg
    exact (rows p hp).alpha hr
  · obtain ⟨p, hp, h⟩ := upper
    exact (rows p hp).alpha (.inr ⟨by omega, .inr (by omega)⟩)

#print axioms cover
end Spider.TailCoverage
