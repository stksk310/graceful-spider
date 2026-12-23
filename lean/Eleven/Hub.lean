import AlphaSupply.Two

/- Adding one arm to a hub-zero alpha supply, including the resonant length.
   The artificial arm of length zero is just the hub, with no new vertices. -/
namespace Spider.LongArm
open Ariadne AlphaSupply

private def tip (d : ℕ) : SpiderVertex ![d] → ℕ
  | none => 0
  | some _ => 1

private theorem initial (d : ℕ) (hd : d ≤ 1) : IsAlphaCore (tip d) 0 := by
  rcases (show d = 0 ∨ d = 1 by omega) with rfl | rfl <;> decide

private theorem reattach {n : ℕ} (l : Fin n → ℕ) (d m : ℕ) :
    lengthenArm (appendLengths ![d] l) (Fin.castAdd n 0) m =
      appendLengths ![d + m] l := by
  funext i
  refine Fin.addCases ?_ ?_ i
  · intro j
    have : j = 0 := Subsingleton.elim _ _
    subst j
    simp [lengthenArm, appendLengths]
  · intro j
    have e : Fin.natAdd 1 j ≠ Fin.castAdd n (0 : Fin 1) := by
      intro h
      have := congrArg Fin.val h
      simp at this
    simp [lengthenArm, e, appendLengths]

private theorem grow {n : ℕ} {l : Fin n → ℕ} (h : Alpha l)
    (d m : ℕ) (hd : d ≤ 1)
    (hm : EndpointPathAdmissible m (if d = 0 then kappa l else edgeCount l - kappa l)) :
    Alpha (appendLengths ![d + m] l) := by
  obtain ⟨f, hf⟩ := h.toCore
  have hk : kappa ![d] = 0 := by rw [kappa_one]; omega
  have hf' : IsAlphaCore f (0 + kappa ![d]) := by rw [hk]; exact hf
  have c := IsAlphaCore.fuse_alphaCore (initial d hd) hf'
  have ⟨hz, ha⟩ := IsAlphaCore.toAlphaCutoff c
  let j := Fin.castAdd n (0 : Fin 1)
  have ej : appendLengths ![d] l j = d := by simp [j, appendLengths]
  have hv : boundaryDistance (kappa (appendLengths ![d] l))
      (fusionLabel (tip d) f (0 + kappa ![d]) (armLeaf (appendLengths ![d] l) j)) =
      (if d = 0 then kappa l else edgeCount l - kappa l) := by
    rw [kappa_appendLengths]
    rcases (show d = 0 ∨ d = 1 by omega) with rfl | rfl
    · rw [armLeaf, dif_pos ej]
      simp [fusionLabel_none, tip, insertHigh, boundaryDistance]
    · have leaf : armLeaf (appendLengths ![1] l) j =
          appendVertexLeft (T := l) (some (⟨0, ⟨0, by decide⟩⟩ : ArmPoint ![1])) := by
        rw [armLeaf, dif_neg (by omega)]
        simp [appendVertexLeft, appendPointLeft, j, appendLengths]
      rw [leaf, fusionLabel_left]
      have hl := kappa_le_edgeCount l
      simp [tip, insertHigh, boundaryDistance]
      split <;> omega
  obtain ⟨g, hg, hb, _⟩ := leafExtension_exists (endpointAlphaPath _ _ hm) ha hz hv
  rw [← reattach]
  exact ⟨g, hg, hb⟩

theorem addArm {n : ℕ} {l : Fin n → ℕ} {g : ℕ} (h : Alpha l)
    (hg : 2*kappa l < g) (ok : g ≠ 4*kappa l + 1 ∨ edgeCount l < 3*kappa l) :
    Alpha (appendLengths ![g] l) := by
  by_cases e : g = 4*kappa l + 1
  · have a : EndpointPathAdmissible (g-1) (edgeCount l - kappa l) :=
      ⟨by omega, .inr (by omega)⟩
    have t := grow h 1 (g-1) (by decide) a
    rwa [show 1 + (g - 1) = g by omega] at t
  · have a : EndpointPathAdmissible g (kappa l) := ⟨by omega, .inr e⟩
    simpa using grow h 0 g (by decide) a

private theorem width {n : ℕ} (l : Fin n → ℕ) :
    edgeCount l ≤ 2*kappa l + n := by
  induction n with
  | zero => simp [edgeCount, kappa]
  | succ n ih =>
    have rest := ih (fun i => l i.succ)
    simp only [edgeCount, kappa, Fin.sum_univ_succ] at rest ⊢
    omega

theorem large {n : ℕ} {l : Fin n → ℕ} {g : ℕ} (h : Alpha l)
    (hg : 2*kappa l < g) (hn : 4*n + 1 < g) :
    Alpha (appendLengths ![g] l) := by
  apply addArm h hg
  have e := width l
  omega

#print axioms addArm
#print axioms large
end Spider.LongArm
