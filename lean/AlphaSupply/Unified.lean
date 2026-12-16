import AlphaSupply.Complete
import AlphaSupply.Bridge
import Ariadne.Six.Main
import Ariadne.Seven.Main
import Ariadne.Compact.Reorder

/-!
# One definition for six to ten legs

The six- and seven-leg theorems (`Ariadne.Six.six_graceful`,
`Ariadne.Seven.seven_graceful`) are stated with Ariadne's indexed spider:
the vertices are the hub and the pairs (arm, depth), and `GracefulSpider l`
asks for a labeling whose vertex labels are exactly `0, …, q` and whose edge
differences are exactly `1, …, q`.

The eight- to ten-leg theorem `graceful810_complete` is stated with R02's
`Spider.Graceful`, which allows any presentation built by `Spider.Shape`
(the canonical spider, hub unions, added unit legs and arm permutations).

This file shows that every `Spider.Shape` presentation is isomorphic to an
indexed spider with the same multiset of leg lengths, so that
`Spider.Graceful L` gives `GracefulSpider`.  It then states the theorems for
six to ten legs with the single definition `Ariadne.GracefulSpider`.
-/

namespace AlphaSupply.Unified
open Ariadne

/-- `u` and `v` are the two ends of the edge of the arm point `p`, in either order. -/
def Matches {k : ℕ} {l : Fin k → ℕ} (u v : SpiderVertex l) (p : ArmPoint l) : Prop :=
  (u = parent p ∧ v = some p) ∨ (v = parent p ∧ u = some p)

/-- The presentation `(a, b, r)` is isomorphic to the indexed spider `l`, with
the root `r` sent to the hub. -/
def Realizes {V E : Type} (a b : E → V) (r : V) {k : ℕ} (l : Fin k → ℕ) : Prop :=
  ∃ (φ : V ≃ SpiderVertex l) (ψ : E ≃ ArmPoint l),
    φ r = none ∧ ∀ e, Matches (φ (a e)) (φ (b e)) (ψ e)

/-! ## Appending arms, with the hub on the right -/

/-- Arm points of the left part and vertices of the right part (hub included)
are the vertices of the appended spider. -/
def mixEquiv {n m : ℕ} (S : Fin n → ℕ) (T : Fin m → ℕ) :
    ArmPoint S ⊕ SpiderVertex T ≃ SpiderVertex (appendLengths S T) where
  toFun v := match v with
    | Sum.inl p => some (appendPointLeft p)
    | Sum.inr u => appendVertexRight u
  invFun v := match v with
    | none => Sum.inr none
    | some p => match (appendPointEquiv S T).symm p with
      | Sum.inl a => Sum.inl a
      | Sum.inr b => Sum.inr (some b)
  left_inv v := by
    cases v with
    | inl p => simp [← appendPointEquiv_left, Equiv.symm_apply_apply]
    | inr u => cases u with
      | none => rfl
      | some b => simp [appendVertexRight, ← appendPointEquiv_right, Equiv.symm_apply_apply]
  right_inv v := by
    cases v with
    | none => rfl
    | some p =>
      obtain ⟨x, rfl⟩ := (appendPointEquiv S T).surjective p
      cases x <;> simp [appendVertexRight]

@[simp] theorem mixEquiv_inl {n m : ℕ} {S : Fin n → ℕ} {T : Fin m → ℕ} (p : ArmPoint S) :
    mixEquiv S T (Sum.inl p) = some (appendPointLeft p) := rfl

@[simp] theorem mixEquiv_inr {n m : ℕ} {S : Fin n → ℕ} {T : Fin m → ℕ} (u : SpiderVertex T) :
    mixEquiv S T (Sum.inr u) = appendVertexRight u := rfl

theorem Matches.left {n m : ℕ} {S : Fin n → ℕ} {T : Fin m → ℕ}
    {u v : SpiderVertex S} {p : ArmPoint S} (h : Matches u v p) :
    Matches (appendVertexLeft (T := T) u) (appendVertexLeft (T := T) v)
      (appendPointLeft (T := T) p) := by
  unfold Matches at h ⊢
  rw [append_parent_left]
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨by rw [h1], by rw [h2]; rfl⟩
  · exact Or.inr ⟨by rw [h1], by rw [h2]; rfl⟩

theorem Matches.right {n m : ℕ} {S : Fin n → ℕ} {T : Fin m → ℕ}
    {u v : SpiderVertex T} {p : ArmPoint T} (h : Matches u v p) :
    Matches (appendVertexRight (S := S) u) (appendVertexRight (S := S) v)
      (appendPointRight (S := S) p) := by
  unfold Matches at h ⊢
  rw [append_parent_right]
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨by rw [h1], by rw [h2]; rfl⟩
  · exact Or.inr ⟨by rw [h1], by rw [h2]; rfl⟩

/-- The nonroot part of a rooted isomorphism. -/
theorem removeNone_spec {X : Type} {k : ℕ} {l : Fin k → ℕ}
    (φ : Option X ≃ SpiderVertex l) (h0 : φ none = none) (x : X) :
    φ (some x) = some (Equiv.removeNone φ x) := by
  rw [Equiv.removeNone_some]
  rcases hx : φ (some x) with _ | y
  · rw [← h0] at hx
    exact absurd (φ.injective hx) (by simp)
  · exact ⟨y, rfl⟩

/-! ## Every `Shape` presentation is an indexed spider -/

theorem ofFn_armS (L : List Int) : List.ofFn (armS L) = L.map Int.toNat := by
  have h : armS L = Int.toNat ∘ L.get := rfl
  rw [h, ← List.map_ofFn, List.ofFn_get]

/-- The canonical presentation. -/
def siteEquiv (L : List Int) : Spider.Site L ≃ ArmPoint (armS L) where
  toFun := toPt
  invFun := ofPt
  left_inv := ofPt_toPt
  right_inv := toPt_ofPt

/-- The unit arm. -/
def unitArm : Fin 1 → ℕ := fun _ => 1

def unitPt : ArmPoint unitArm := ⟨0, ⟨0, by decide⟩⟩

def unitEquiv : PUnit.{1} ≃ ArmPoint unitArm where
  toFun _ := unitPt
  invFun _ := PUnit.unit
  left_inv _ := rfl
  right_inv p := by
    rcases p with ⟨i, d⟩
    have hi : i = 0 := Subsingleton.elim _ _
    subst hi
    have hd : d = ⟨0, by decide⟩ := by
      apply Fin.ext
      have h : d.val < 1 := d.isLt
      show d.val = 0
      omega
    subst hd
    rfl

theorem realize {L : Spider.Arms} {V E : Type} {a b : E → V} {r : V}
    (h : Spider.Shape L a b r) :
    ∃ (k : ℕ) (l : Fin k → ℕ), (List.ofFn l).Perm (L.map Int.toNat) ∧ Realizes a b r l := by
  induction h with
  | canonical L =>
    refine ⟨L.length, armS L, by rw [ofFn_armS], Equiv.optionCongr (siteEquiv L),
      siteEquiv L, rfl, fun s => Or.inl ⟨?_, rfl⟩⟩
    show Option.map toPt (Spider.parent s) = parent (toPt s)
    rw [parent_toPt]
  | @join A B X Y D F a b c d r _ _ ihA ihB =>
    obtain ⟨kA, lA, pA, φA, ψA, hA0, hAe⟩ := ihA
    obtain ⟨kB, lB, pB, φB, ψB, hB0, hBe⟩ := ihB
    refine ⟨kA + kB, appendLengths lA lB, ?_, ?_⟩
    · show (List.ofFn (Fin.append lA lB)).Perm _
      rw [List.ofFn_fin_append, List.map_append]
      exact pA.append pB
    · refine ⟨(Equiv.sumCongr (Equiv.removeNone φA) φB).trans (mixEquiv lA lB),
        (Equiv.sumCongr ψA ψB).trans (appendPointEquiv lA lB), ?_, ?_⟩
      · simp [hB0, appendVertexRight]
      · have hx : ∀ o : Option X,
            (Equiv.sumCongr (Equiv.removeNone φA) φB).trans (mixEquiv lA lB)
              (Fusion.includeX r o) = appendVertexLeft (T := lB) (φA o) := by
          intro o
          cases o with
          | none => simp [Fusion.includeX, hA0, hB0, appendVertexRight, appendVertexLeft]
          | some x =>
            simp [Fusion.includeX, removeNone_spec φA hA0 x, appendVertexLeft]
        intro e
        cases e with
        | inl e =>
          simp only [Fusion.endpoint, Sum.elim_inl, hx, Equiv.trans_apply,
            Equiv.sumCongr_apply, Sum.map_inl, appendPointEquiv_left]
          exact (hAe e).left
        | inr e =>
          simp only [Fusion.endpoint, Sum.elim_inr, Equiv.trans_apply,
            Equiv.sumCongr_apply, Sum.map_inr, mixEquiv_inr, appendPointEquiv_right]
          exact (hBe e).right
  | @leaf A V E a b r _ ih =>
    obtain ⟨k, l, pl, φ, ψ, h0, he⟩ := ih
    refine ⟨1 + k, appendLengths unitArm l, ?_, ?_⟩
    · show (List.ofFn (Fin.append unitArm l)).Perm _
      rw [List.ofFn_fin_append]
      exact List.Perm.cons _ pl
    · let φ' : Option V ≃ SpiderVertex (appendLengths unitArm l) :=
        ((Equiv.optionEquivSumPUnit.{0, 0} V).trans (Equiv.sumComm V PUnit.{1})).trans
          ((Equiv.sumCongr unitEquiv φ).trans (mixEquiv unitArm l))
      let ψ' : Option E ≃ ArmPoint (appendLengths unitArm l) :=
        ((Equiv.optionEquivSumPUnit.{0, 0} E).trans (Equiv.sumComm E PUnit.{1})).trans
          ((Equiv.sumCongr unitEquiv ψ).trans (appendPointEquiv unitArm l))
      have hs : ∀ v, φ' (some v) = appendVertexRight (φ v) := fun v => rfl
      refine ⟨φ', ψ', by rw [hs, h0]; rfl, ?_⟩
      intro e
      cases e with
      | none =>
        refine Or.inl ⟨?_, rfl⟩
        show φ' (some r) = parent (appendPointLeft (T := l) unitPt)
        rw [hs, h0, append_parent_left]
        rfl
      | some e =>
        show Matches (φ' (some (a e))) (φ' (some (b e))) (appendPointRight (ψ e))
        rw [hs, hs]
        exact (he e).right
  | perm _ p ih =>
    obtain ⟨k, l, pl, hl⟩ := ih
    exact ⟨k, l, pl.trans (p.map _), hl⟩

/-! ## Transfer of graceful labelings -/

theorem natAbs_dist (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    ((absDiff x.toNat y.toNat : ℕ) : Int) = Fusion.dist x y := by
  rw [absDiff_cast]
  congr 1 <;> omega

theorem graceful_of_realizes {V E : Type} {a b : E → V} {r : V} {k : ℕ} {l : Fin k → ℕ}
    (hR : Realizes a b r l) (f : V → Int) (q : Int) (hq : q = (edgeCount l : Int))
    (hv : Fusion.Exact f 0 q) (he : Fusion.Exact (Fusion.diff f a b) 1 q) :
    GracefulSpider l := by
  obtain ⟨φ, ψ, _, hm⟩ := hR
  let g : SpiderVertex l → ℕ := fun v => (f (φ.symm v)).toNat
  have hg : ∀ v, (g v : Int) = f (φ.symm v) := fun v => by
    have := (hv.bound (φ.symm v)).1
    simp only [g]; omega
  have hedge : ∀ p, (edgeLabel g p : Int) = Fusion.diff f a b (ψ.symm p) := by
    intro p
    have h := hm (ψ.symm p)
    rw [Equiv.apply_symm_apply] at h
    have h1 := (hv.bound (a (ψ.symm p))).1
    have h2 := (hv.bound (b (ψ.symm p))).1
    unfold edgeLabel Fusion.diff
    rcases h with ⟨ha, hb⟩ | ⟨hb, ha⟩
    · simp only [g, ← ha, ← hb, Equiv.symm_apply_apply]
      exact natAbs_dist _ _ h1 h2
    · simp only [g, ← ha, ← hb, Equiv.symm_apply_apply]
      rw [natAbs_dist _ _ h2 h1]
      unfold Fusion.dist
      split <;> split <;> omega
  refine ⟨g, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · intro v
    have := hv.bound (φ.symm v)
    have := hg v
    omega
  · intro x y hxy
    have h : f (φ.symm x) = f (φ.symm y) := by rw [← hg, ← hg, hxy]
    exact φ.symm.injective (hv.inj h)
  · intro y
    obtain ⟨x, hx⟩ := hv.onto y.val (by omega) (by have := y.isLt; omega)
    refine ⟨φ x, ?_⟩
    have := hg (φ x)
    rw [Equiv.symm_apply_apply] at this
    omega
  · intro p
    have := he.bound (ψ.symm p)
    have := hedge p
    omega
  · intro x y hxy
    have h : Fusion.diff f a b (ψ.symm x) = Fusion.diff f a b (ψ.symm y) := by
      rw [← hedge, ← hedge, hxy]
    exact ψ.symm.injective (he.inj h)
  · intro y
    obtain ⟨x, hx⟩ := he.onto (1 + y.val) (by omega) (by have := y.isLt; omega)
    refine ⟨ψ x, ?_⟩
    have := hedge (ψ x)
    rw [Equiv.symm_apply_apply] at this
    omega

theorem total_eq_edgeCount (L : List Int) (hL : ∀ x ∈ L, 0 ≤ x) {k : ℕ} {l : Fin k → ℕ}
    (hp : (List.ofFn l).Perm (L.map Int.toNat)) : Spider.total L = (edgeCount l : Int) := by
  rw [edgeCount_armS L hL]
  congr 1
  unfold edgeCount
  rw [← List.sum_ofFn, ← List.sum_ofFn, hp.sum_eq, ofFn_armS]

/-- **Bridge.**  R02's `Spider.Graceful` gives an indexed graceful spider with
the same multiset of leg lengths. -/
theorem gracefulSpider_of_graceful (L : Spider.Arms) (hL : ∀ x ∈ L, 0 ≤ x)
    (h : Spider.Graceful L) :
    ∃ (k : ℕ) (l : Fin k → ℕ), (List.ofFn l).Perm (L.map Int.toNat) ∧ GracefulSpider l := by
  obtain ⟨V, E, a, b, r, f, hs, hv, he⟩ := h
  obtain ⟨k, l, hp, hR⟩ := realize hs
  exact ⟨k, l, hp, graceful_of_realizes hR f _ (total_eq_edgeCount L hL hp) hv he⟩

/-! ## The theorems with one definition -/

/-- Eight, nine or ten legs, stated with `Ariadne.GracefulSpider`. -/
theorem graceful810 {n : ℕ} (hn : n = 8 ∨ n = 9 ∨ n = 10) (l : Fin n → ℕ)
    (hl : Positive l) : GracefulSpider l := by
  let L : Spider.Arms := List.ofFn (fun i => (l i : Int))
  have hlen : L.length = n := List.length_ofFn
  have hpos : Spider.Pos L := by
    intro x hx
    obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hx
    have := hl i
    show 1 ≤ ((l i : ℕ) : Int)
    omega
  have hnn : ∀ x ∈ L, 0 ≤ x := fun x hx => by have := hpos x hx; omega
  obtain ⟨k, l', hp, hg⟩ :=
    gracefulSpider_of_graceful L hnn (graceful810_complete L (by rw [hlen]; exact hn) hpos)
  have hmap : L.map Int.toNat = List.ofFn l := by
    simp only [L, List.map_ofFn]
    congr 1
  rw [hmap] at hp
  have hk : k = n := by simpa using hp.length_eq
  subst hk
  exact hg.of_list_perm hp

/-- **Six to ten legs.**  Every spider with six, seven, eight, nine or ten legs
of positive lengths is graceful, with the single definition
`Ariadne.GracefulSpider`. -/
theorem graceful6to10 {n : ℕ} (hn : 6 ≤ n ∧ n ≤ 10) (l : Fin n → ℕ)
    (hl : Positive l) : GracefulSpider l := by
  rcases (by omega : n = 6 ∨ n = 7 ∨ (n = 8 ∨ n = 9 ∨ n = 10)) with h | h | h
  · subst h; exact Ariadne.Six.six_graceful l hl
  · subst h; exact Ariadne.Seven.seven_graceful l hl
  · exact graceful810 h l hl

#print axioms gracefulSpider_of_graceful
#print axioms graceful810
#print axioms graceful6to10

end AlphaSupply.Unified
