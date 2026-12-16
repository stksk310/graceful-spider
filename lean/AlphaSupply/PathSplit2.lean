import AlphaSupply.Basic
import Ariadne.Core.PathSplit

/-!
# Splitting an α-path at its zero into a two-arm hub-zero spider

A path `v₀ … v_{b+c}` whose vertex `v_b` carries label `0` is the same graph as
the two-arm spider `S(b,c)` with hub `v_b`.  Labels and edge differences are
transported along this identification.
-/
namespace AlphaSupply
open Ariadne

def splitIndex (b c : ℕ) : SpiderVertex ![b, c] → ℕ
  | none => b
  | some ⟨i, d⟩ => if i = 0 then b - 1 - d.val else b + 1 + d.val

def splitEdgeIndex (b c : ℕ) (p : ArmPoint ![b, c]) : ℕ :=
  if p.1 = 0 then b - 1 - p.2.val else b + p.2.val

theorem splitIndex_bounds (b c : ℕ) (v : SpiderVertex ![b, c]) :
    splitIndex b c v < b + c + 1 := by
  rcases v with _ | ⟨i, d⟩
  · simp only [splitIndex]; omega
  · rcases fin2_cases i with rfl | rfl
    · have hd : d.val < b := d.isLt
      simp only [splitIndex, if_true]; omega
    · have hd : d.val < c := d.isLt
      simp only [splitIndex, show (1 : Fin 2) ≠ 0 by decide, if_false]; omega

theorem splitIndex_injective (b c : ℕ) : Function.Injective (splitIndex b c) := by
  intro v w h
  rcases v with _ | ⟨i, d⟩ <;> rcases w with _ | ⟨j, e⟩
  · rfl
  · rcases fin2_cases j with rfl | rfl
    · have he : e.val < b := e.isLt
      simp only [splitIndex, if_true] at h; omega
    · have he : e.val < c := e.isLt
      simp only [splitIndex, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
  · rcases fin2_cases i with rfl | rfl
    · have hd : d.val < b := d.isLt
      simp only [splitIndex, if_true] at h; omega
    · have hd : d.val < c := d.isLt
      simp only [splitIndex, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
  · rcases fin2_cases i with rfl | rfl <;> rcases fin2_cases j with rfl | rfl
    · have hd : d.val < b := d.isLt
      have he : e.val < b := e.isLt
      simp only [splitIndex, if_true] at h
      have hde : d = e := Fin.ext (by omega)
      subst hde; rfl
    · have hd : d.val < b := d.isLt
      simp only [splitIndex, if_true, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
    · have he : e.val < b := e.isLt
      simp only [splitIndex, if_true, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
    · simp only [splitIndex, show (1 : Fin 2) ≠ 0 by decide, if_false] at h
      have hde : d = e := Fin.ext (by omega)
      subst hde; rfl

theorem splitEdgeIndex_bounds (b c : ℕ) (p : ArmPoint ![b, c]) :
    splitEdgeIndex b c p < b + c := by
  rcases p with ⟨i, d⟩
  rcases fin2_cases i with rfl | rfl
  · have hd : d.val < b := d.isLt
    simp only [splitEdgeIndex, if_true]; omega
  · have hd : d.val < c := d.isLt
    simp only [splitEdgeIndex, show (1 : Fin 2) ≠ 0 by decide, if_false]; omega

theorem splitEdgeIndex_injective (b c : ℕ) : Function.Injective (splitEdgeIndex b c) := by
  rintro ⟨i, d⟩ ⟨j, e⟩ h
  rcases fin2_cases i with rfl | rfl <;> rcases fin2_cases j with rfl | rfl
  · have hd : d.val < b := d.isLt
    have he : e.val < b := e.isLt
    simp only [splitEdgeIndex, if_true] at h
    have hde : d = e := Fin.ext (by omega)
    subst hde; rfl
  · have hd : d.val < b := d.isLt
    simp only [splitEdgeIndex, if_true, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
  · have he : e.val < b := e.isLt
    simp only [splitEdgeIndex, if_true, show (1 : Fin 2) ≠ 0 by decide, if_false] at h; omega
  · simp only [splitEdgeIndex, show (1 : Fin 2) ≠ 0 by decide, if_false] at h
    have hde : d = e := Fin.ext (by omega)
    subst hde; rfl

def splitLabel {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (v : SpiderVertex ![b, c]) : ℕ :=
  f ⟨splitIndex b c v, splitIndex_bounds b c v⟩

theorem split_vertices {b c : ℕ} {f : Fin (b + c + 1) → ℕ}
    (hf : ExactRange f 0 (b + c + 1)) :
    ExactRange (splitLabel f) 0 (edgeCount ![b, c] + 1) := by
  let g : SpiderVertex ![b, c] → Fin (b + c + 1) :=
    fun v => ⟨splitIndex b c v, splitIndex_bounds b c v⟩
  have gi : Function.Injective g := by
    intro v w h; exact splitIndex_injective b c (congrArg Fin.val h)
  have gs : Function.Surjective g :=
    ((Fintype.bijective_iff_injective_and_card g).2
      ⟨gi, by rw [card_spiderVertex]; simp⟩).2
  rw [edgeCount_two]
  refine ⟨fun v => hf.1 (g v), ?_, ?_⟩
  · intro v w h; exact gi (hf.2.1 h)
  · intro y; obtain ⟨i, hi⟩ := hf.2.2 y; obtain ⟨v, rfl⟩ := gs i
    exact ⟨v, hi⟩

theorem splitLabel_hub {b c : ℕ} (f : Fin (b + c + 1) → ℕ) :
    splitLabel f none = f ⟨b, by omega⟩ := rfl

theorem splitLabel_left {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (d : Fin b) :
    splitLabel f (some ⟨0, d⟩) = f ⟨b - 1 - d.val, by omega⟩ := by
  simp [splitLabel, splitIndex]

theorem splitLabel_right {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (d : Fin c) :
    splitLabel f (some ⟨1, d⟩) = f ⟨b + 1 + d.val, by omega⟩ := by
  simp [splitLabel, splitIndex]

theorem splitLabel_parent_left {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (d : Fin b) :
    splitLabel f (parent ⟨0, d⟩) = f ⟨b - d.val, by omega⟩ := by
  have hd := d.isLt
  unfold parent
  split
  · next h => simp only at h; rw [splitLabel_hub]; apply congrArg f; apply Fin.ext; dsimp; omega
  · next h => simp only at h; rw [splitLabel_left]; apply congrArg f; apply Fin.ext; dsimp; omega

theorem splitLabel_parent_right {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (d : Fin c) :
    splitLabel f (parent ⟨1, d⟩) = f ⟨b + d.val, by omega⟩ := by
  have hd := d.isLt
  unfold parent
  split
  · next h => simp only at h; rw [splitLabel_hub]; apply congrArg f; apply Fin.ext; dsimp; omega
  · next h => simp only at h; rw [splitLabel_right]; apply congrArg f; apply Fin.ext; dsimp; omega

theorem split_edge {b c : ℕ} (f : Fin (b + c + 1) → ℕ) (p : ArmPoint ![b, c]) :
    edgeLabel (splitLabel f) p =
      pathDifference f ⟨splitEdgeIndex b c p, by
        have := splitEdgeIndex_bounds b c p; omega⟩ := by
  rcases p with ⟨i, d⟩
  rcases fin2_cases i with rfl | rfl
  · have hd : d.val < b := d.isLt
    rw [edgeLabel, splitLabel_parent_left, splitLabel_left]
    unfold pathDifference pathLeft pathRight
    simp only [splitEdgeIndex, if_true]
    have e1 : (⟨b - 1 - d.val + 1, by omega⟩ : Fin (b + c + 1)) = ⟨b - d.val, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    simp only [e1]
    unfold absDiff; omega
  · have hd : d.val < c := d.isLt
    rw [edgeLabel, splitLabel_parent_right, splitLabel_right]
    unfold pathDifference pathLeft pathRight
    simp only [splitEdgeIndex, show (1 : Fin 2) ≠ 0 by decide, if_false]
    have e1 : (⟨b + d.val + 1, by omega⟩ : Fin (b + c + 1)) = ⟨b + 1 + d.val, by omega⟩ :=
      Fin.ext (by dsimp; omega)
    simp only [e1]

theorem split_edges {b c : ℕ} {f : Fin (b + c + 1) → ℕ}
    (hf : ExactRange (pathDifference f) 1 ((b + c + 1) - 1)) :
    ExactRange (edgeLabel (splitLabel f)) 1 (edgeCount ![b, c]) := by
  let g : ArmPoint ![b, c] → Fin ((b + c + 1) - 1) :=
    fun p => ⟨splitEdgeIndex b c p, by have := splitEdgeIndex_bounds b c p; omega⟩
  have gi : Function.Injective g := by
    intro v w h; exact splitEdgeIndex_injective b c (congrArg Fin.val h)
  have gs : Function.Surjective g :=
    ((Fintype.bijective_iff_injective_and_card g).2
      ⟨gi, by rw [card_armPoint]; simp⟩).2
  rw [edgeCount_two]
  have hc : (b + c + 1) - 1 = b + c := by omega
  refine ⟨?_, ?_, ?_⟩
  · intro p; rw [split_edge f p]
    change 1 ≤ pathDifference f (g p) ∧ pathDifference f (g p) < 1 + (b + c)
    have h1 := hf.1 (g p); omega
  · intro p q h
    rw [split_edge f p, split_edge f q] at h
    exact gi (hf.2.1 h)
  · intro y
    obtain ⟨i, hi⟩ := hf.2.2 ⟨y.val, by omega⟩
    obtain ⟨p, rfl⟩ := gs i
    exact ⟨p, by rw [split_edge f p]; exact hi⟩

/-- A path labeling with `0` at index `b`, crossing the cut `b/2 + c/2`,
is a hub-zero α-labeling of `S(b,c)`. -/
theorem alpha_of_path {b c : ℕ} {f : Fin (b + c + 1) → ℕ}
    (hv : ExactRange f 0 (b + c + 1))
    (he : ExactRange (pathDifference f) 1 ((b + c + 1) - 1))
    (hz : f ⟨b, by omega⟩ = 0)
    (hc : ∀ i : Fin ((b + c + 1) - 1), Crosses (b / 2 + c / 2) (f (pathLeft i)) (f (pathRight i))) :
    Alpha ![b, c] := by
  refine ⟨splitLabel f, hz, ⟨split_vertices hv, split_edges he⟩, ?_, ?_⟩
  · simp; omega
  · rintro ⟨i, d⟩
    rw [kappa_two]
    rcases fin2_cases i with rfl | rfl
    · have hd : d.val < b := d.isLt
      rw [splitLabel_parent_left]
      change Crosses _ _ (splitLabel f (some ⟨0, d⟩))
      rw [splitLabel_left]
      have h := hc ⟨b - 1 - d.val, by omega⟩
      unfold pathLeft pathRight at h
      have e1 : (⟨b - 1 - d.val + 1, by omega⟩ : Fin (b + c + 1)) = ⟨b - d.val, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      simp only [e1] at h
      unfold Crosses at *
      rcases h with h | h
      · exact Or.inr h
      · exact Or.inl h
    · have hd : d.val < c := d.isLt
      rw [splitLabel_parent_right]
      change Crosses _ _ (splitLabel f (some ⟨1, d⟩))
      rw [splitLabel_right]
      have h := hc ⟨b + d.val, by omega⟩
      unfold pathLeft pathRight at h
      have e1 : (⟨b + d.val + 1, by omega⟩ : Fin (b + c + 1)) = ⟨b + 1 + d.val, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      simp only [e1] at h
      exact h

/-- An endpoint α-path of `N = b+c+1` vertices with zero at index `b`. -/
theorem alpha_of_endpointPath {N b c r : ℕ} (P : EndpointAlphaPath N r)
    (hN : N = b + c + 1) (hb : b < N) (hz : P.label ⟨b, hb⟩ = 0) : Alpha ![b, c] := by
  subst hN
  have hbe : b % 2 = 0 := by
    have := (P.alternating ⟨b, hb⟩).1 (by rw [hz]; omega)
    simpa using this
  apply alpha_of_path P.vertices P.edges hz
  intro i
  have h := endpointPath_crosses P i
  have hk : (b + c + 1 - 1) / 2 = b / 2 + c / 2 := by omega
  rw [hk] at h
  exact h

end AlphaSupply
