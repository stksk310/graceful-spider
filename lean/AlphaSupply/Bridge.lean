import Graph
import AlphaSupply.Spec
import Mathlib.Algebra.BigOperators.Fin

/-!
# Bridge: Ariadne hub-zero α-labelings give R02 `Spider.Alpha`

R02 (`Graph.lean`) states `Spider.Alpha L` for an integer arm list `L` through the
canonical site presentation `Shape.canonical L`.  Ariadne states
`HasAlphaHubZero S` for `S : Fin n → ℕ`.  Both describe the same object:
a hub-zero labeling whose nonhub labels are exactly `1..q`, whose edge
differences are exactly `1..q`, and whose every edge crosses the cut
`Σ ⌊ℓᵢ/2⌋`.  This file proves the direction needed by `fromAlpha`.
-/
namespace AlphaSupply
open Ariadne

/-- The natural-number arm function of an integer arm list. -/
def armS (L : List Int) : Fin L.length → ℕ := fun i => (L.get i).toNat

theorem armS_cons_zero (a : Int) (t : List Int) :
    armS (a :: t) ⟨0, by simp⟩ = a.toNat := rfl

theorem armS_cons_succ (a : Int) (t : List Int) (i : Fin t.length) :
    armS (a :: t) ⟨i.val + 1, by simp⟩ = armS t i := rfl

theorem edgeCount_armS (L : List Int) (hL : ∀ x ∈ L, 0 ≤ x) :
    Spider.total L = (edgeCount (armS L) : Int) := by
  induction L with
  | nil => simp [Spider.total, edgeCount]
  | cons a t ih =>
    have ha : 0 ≤ a := hL a (by simp)
    have ht : ∀ x ∈ t, 0 ≤ x := fun x hx => hL x (by simp [hx])
    simp only [Spider.total, edgeCount] at ih ⊢
    have hsum : (∑ i, armS (a :: t) i) = a.toNat + ∑ i : Fin t.length, armS t i :=
      Fin.sum_univ_succ (n := t.length) (armS (a :: t))
    rw [ih ht, hsum]
    push_cast
    omega

theorem kappa_armS (L : List Int) (hL : ∀ x ∈ L, 0 ≤ x) :
    Spider.cut L = (kappa (armS L) : Int) := by
  induction L with
  | nil => simp [Spider.cut, kappa]
  | cons a t ih =>
    have ha : 0 ≤ a := hL a (by simp)
    have ht : ∀ x ∈ t, 0 ≤ x := fun x hx => hL x (by simp [hx])
    simp only [Spider.cut, kappa] at ih ⊢
    have hsum : (∑ i, armS (a :: t) i / 2) = a.toNat / 2 + ∑ i : Fin t.length, armS t i / 2 :=
      Fin.sum_univ_succ (n := t.length) (fun i => armS (a :: t) i / 2)
    rw [ih ht, hsum]
    push_cast
    have : ((a.toNat / 2 : ℕ) : Int) = a / 2 := by
      rw [Int.natCast_ediv]; congr 1; omega
    omega

theorem getD_eq_get (L : List Int) (i : ℕ) (h : i < L.length) :
    L.getD i 0 = L.get ⟨i, h⟩ := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h]

/-- Sites of R02 are the arm points of Ariadne. -/
def toPt {L : List Int} (s : Spider.Site L) : ArmPoint (armS L) :=
  ⟨⟨s.i, s.idx⟩, ⟨s.d, by
    have h := s.lim
    rw [getD_eq_get L s.i s.idx] at h
    show s.d < (L.get ⟨s.i, s.idx⟩).toNat
    omega⟩⟩

def ofPt {L : List Int} (p : ArmPoint (armS L)) : Spider.Site L :=
  ⟨p.1.val, p.2.val, p.1.isLt, by
    have h : p.2.val < (L.get p.1).toNat := p.2.isLt
    rw [getD_eq_get L p.1.val p.1.isLt]
    simp only [Fin.eta]
    omega⟩

theorem toPt_ofPt {L : List Int} (p : ArmPoint (armS L)) : toPt (ofPt p) = p := by
  rcases p with ⟨⟨i, hi⟩, ⟨d, hd⟩⟩
  rfl

theorem ofPt_toPt {L : List Int} (s : Spider.Site L) : ofPt (toPt s) = s := by
  rcases s with ⟨i, d, idx, lim⟩
  rfl

theorem toPt_injective {L : List Int} : Function.Injective (@toPt L) := by
  intro s t h
  rw [← ofPt_toPt s, ← ofPt_toPt t, h]

theorem parent_toPt {L : List Int} (s : Spider.Site L) :
    Ariadne.parent (toPt s) = (Spider.parent s).map toPt := by
  unfold Ariadne.parent Spider.parent
  by_cases h : s.d = 0
  · simp [toPt, h]
  · simp only [toPt, h, dif_neg, not_false_eq_true, Option.map_some]

theorem absDiff_cast (x y : ℕ) : ((absDiff x y : ℕ) : Int) = Fusion.dist (x : Int) (y : Int) := by
  unfold absDiff Fusion.dist
  split <;> omega

/-- **Bridge.**  An Ariadne hub-zero α-labeling of `armS L` is an R02 `Alpha L`. -/
theorem alpha_of_hasAlphaHubZero (L : List Int) (hL : ∀ x ∈ L, 0 ≤ x)
    (h : HasAlphaHubZero (armS L)) : Spider.Alpha L := by
  obtain ⟨f, hz, ⟨⟨hv, he⟩, hk, hc⟩⟩ := h
  have hN := edgeCount_armS L hL
  have hK := kappa_armS L hL
  let F : Spider.Site L → Int := fun s => (f (some (toPt s)) : Int)
  have hWR : ∀ s : Spider.Site L,
      Fusion.withRoot F (Spider.parent s) = (f (Ariadne.parent (toPt s)) : Int) := by
    intro s
    rw [parent_toPt]
    cases Spider.parent s with
    | none => simp only [Fusion.withRoot, Option.map_none]; rw [show f none = 0 from hz]; rfl
    | some x => rfl
  have hnz : ∀ p : ArmPoint (armS L), f (some p) ≠ 0 := by
    intro p h0
    rw [← hz] at h0
    exact absurd (hv.2.1 h0) (by simp)
  refine ⟨Spider.Site L, Spider.Site L, Spider.parent, some, F,
    Spider.Shape.canonical L, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hK]; exact Int.natCast_nonneg _
  · rw [hK, hN]; exact_mod_cast hk
  · -- vertices
    refine ⟨?_, ?_, ?_⟩
    · intro s
      have h1 := hv.1 (some (toPt s))
      have h2 := hnz (toPt s)
      simp only [F, hN]
      constructor <;> omega
    · intro s t hst
      simp only [F, Nat.cast_inj] at hst
      exact toPt_injective (Option.some_injective _ (hv.2.1 hst))
    · intro z hz1 hz2
      rw [hN] at hz2
      obtain ⟨v, hfv⟩ := hv.2.2 ⟨z.toNat, by omega⟩
      cases v with
      | none => rw [hz] at hfv; simp at hfv; omega
      | some p =>
        refine ⟨ofPt p, ?_⟩
        simp only [F, toPt_ofPt, hfv]
        omega
  · -- edges
    have hd : ∀ s : Spider.Site L,
        Fusion.diff (Fusion.withRoot F) Spider.parent some s = (edgeLabel f (toPt s) : Int) := by
      intro s
      simp only [Fusion.diff]
      rw [hWR]
      simp only [Fusion.withRoot, F, edgeLabel]
      exact (absDiff_cast _ _).symm
    refine ⟨?_, ?_, ?_⟩
    · intro s
      rw [hd, hN]
      have := he.1 (toPt s)
      constructor <;> omega
    · intro s t hst
      rw [hd, hd, Nat.cast_inj] at hst
      exact toPt_injective (he.2.1 hst)
    · intro z hz1 hz2
      rw [hN] at hz2
      obtain ⟨p, hp⟩ := he.2.2 ⟨z.toNat - 1, by omega⟩
      dsimp only at hp
      refine ⟨ofPt p, ?_⟩
      rw [hd, toPt_ofPt, hp]
      omega
  · -- crossing
    intro s
    have := hc (toPt s)
    rw [hWR]
    simp only [Fusion.withRoot, F, Fusion.crosses, hK]
    unfold Crosses at this
    omega

end AlphaSupply
