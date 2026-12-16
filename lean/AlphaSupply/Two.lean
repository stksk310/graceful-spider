import AlphaSupply.PathSplit2
import AlphaSupply.Two.Small
import Ariadne.Core.EndpointPaths
import Ariadne.Core.LeafExtension

/-!
# A2: every two-arm spider except `S(2,2)` has a hub-zero α-labeling

Proof (no search):

1. *Sequential fusion.*  For `a ≤ b`, fuse the one-arm α-core `αO(U_a,0)` with
   `αO(U_b,⌊a/2⌋)`; the latter exists iff `b ≥ 2⌊a/2⌋+1` and `b ≠ 4⌊a/2⌋+1`
   (C4.1, `endpointAlphaPath`).  The sorted failures are exactly
   `a = b` even, `(2t, 4t+1)` and `(2t+1, 4t+1)` with `t ≥ 1`.
2. *Equal even arms* `(2t,2t)`, `t ≥ 4`: the endpoint path `A(4t+1,t+1)` has its
   zero at index `2t` (`endpointAlphaPath_equal_even_zero`); split it there.
   `t = 2,3` are kernel-checked witnesses; `t = 1` is the excluded `(2,2)`.
3. *Resonances* `(2t,4t+1)` and `(2t+1,4t+1)`, `t ≥ 2` for the odd one:
   fuse the leaf `S(1)` (label 1) in front of `αO(U_w,0)`; the leaf of the
   one-arm gets label `w+1`, at boundary distance `⌈w/2⌉`.  The α leaf
   extension (`leafExtension_exists`) by `m = 4t` with `A(4t,⌈w/2⌉)` lengthens it
   to `4t+1`.  `(3,5)` is a kernel-checked witness.
-/
namespace AlphaSupply
open Ariadne

/-- An offset-zero α-core, as a statement about the same labeling. -/
theorem IsAlphaCore.toAlphaCutoff {n : ℕ} {S : Fin n → ℕ} {f : SpiderVertex S → ℕ}
    (hf : IsAlphaCore f 0) : HubZero f ∧ AlphaCutoff f (kappa S) := by
  have h1 := offsetCore_zero_iff.mp hf.1
  exact ⟨h1.1, h1.2, kappa_le_edgeCount S, fun p => by simpa using hf.2 p⟩

/-- The one-arm spider `S(1)` with its leaf labelled `1`. -/
def oneLabel : SpiderVertex ![1] → ℕ
  | none => 0
  | some _ => 1

theorem oneLabel_core : IsAlphaCore oneLabel 0 := by decide

theorem armLeaf_one_append (w : ℕ) :
    armLeaf (appendLengths ![1] ![w]) 0 =
      appendVertexLeft (T := ![w]) (some (⟨0, ⟨0, by decide⟩⟩ : ArmPoint ![1])) := by
  have h : appendLengths ![1] ![w] 0 = 1 := rfl
  unfold armLeaf
  rw [dif_neg (by rw [h]; omega)]
  rfl

/-- `S(1,w)` with hub `0`, α-cut `⌊w/2⌋`, and the short leaf labelled `w+1`. -/
theorem alpha_one_leaf (w : ℕ) (hw : 1 ≤ w) :
    ∃ f : SpiderVertex (appendLengths ![1] ![w]) → ℕ, HubZero f ∧
      AlphaCutoff f (kappa (appendLengths ![1] ![w])) ∧
      f (armLeaf (appendLengths ![1] ![w]) 0) = w + 1 := by
  obtain ⟨g, hg⟩ := oneArmAlphaCore w 0 ⟨by omega, Or.inl rfl⟩
  have hk : kappa ![1] = 0 := by decide
  have hg' : IsAlphaCore g (0 + kappa ![1]) := by rw [hk]; exact hg
  have h := IsAlphaCore.fuse_alphaCore oneLabel_core hg'
  refine ⟨_, (IsAlphaCore.toAlphaCutoff h).1, (IsAlphaCore.toAlphaCutoff h).2, ?_⟩
  rw [armLeaf_one_append, fusionLabel_left]
  have he : edgeCount ![w] = w := by simp [edgeCount]
  rw [he]
  simp only [hk, oneLabel, insertHigh]
  rw [if_neg (by omega)]
  omega

theorem lengthen_one_append (w m : ℕ) :
    lengthenArm (appendLengths ![1] ![w]) 0 m = ![1 + m, w] := by
  funext i
  rcases fin2_cases i with rfl | rfl
  · simp only [lengthenArm, if_true]; rfl
  · simp only [lengthenArm]; rw [if_neg (by decide)]; rfl

/-- Leaf extension of the short arm of `S(1,w)`. -/
theorem alpha_resonant {w m : ℕ} (hw : 1 ≤ w)
    (hadm : EndpointPathAdmissible m ((w + 1) / 2)) : Alpha ![1 + m, w] := by
  obtain ⟨f, hz, hf, hleaf⟩ := alpha_one_leaf w hw
  have hb : boundaryDistance (kappa (appendLengths ![1] ![w]))
      (f (armLeaf (appendLengths ![1] ![w]) 0)) = (w + 1) / 2 := by
    rw [hleaf, kappa_appendLengths]
    have hk : kappa ![1] = 0 := by decide
    simp only [hk, kappa_one, boundaryDistance]
    split <;> omega
  obtain ⟨g, hgz, hg, -⟩ := leafExtension_exists (endpointAlphaPath m _ hadm) hf hz hb
  have hA : Alpha (lengthenArm (appendLengths ![1] ![w]) 0 m) := ⟨g, hgz, hg⟩
  rwa [lengthen_one_append] at hA

theorem alpha_even_resonance (t : ℕ) (ht : 1 ≤ t) : Alpha ![2 * t, 4 * t + 1] := by
  have h := alpha_resonant (w := 2 * t) (m := 4 * t) (by omega)
    ⟨by omega, Or.inr (by omega)⟩
  have e : 1 + 4 * t = 4 * t + 1 := by omega
  rw [e] at h
  exact alpha_swap2 h

theorem alpha_odd_resonance (t : ℕ) (ht : 2 ≤ t) : Alpha ![2 * t + 1, 4 * t + 1] := by
  have h := alpha_resonant (w := 2 * t + 1) (m := 4 * t) (by omega)
    ⟨by omega, Or.inr (by omega)⟩
  have e : 1 + 4 * t = 4 * t + 1 := by omega
  rw [e] at h
  exact alpha_swap2 h

theorem alpha_equal_even (t : ℕ) (ht : 4 ≤ t) : Alpha ![2 * t, 2 * t] := by
  have h : EndpointPathAdmissible (4 * t + 1) (t + 1) := ⟨by omega, Or.inr (by omega)⟩
  exact alpha_of_endpointPath (endpointAlphaPath (4 * t + 1) (t + 1) h) (by omega) (by omega)
    (endpointAlphaPath_equal_even_zero t ht h)

/-- A2 for sorted pairs. -/
theorem a2_sorted {a b : ℕ} (ha : 1 ≤ a) (hab : a ≤ b) (hne : ¬(a = 2 ∧ b = 2)) :
    Alpha ![a, b] := by
  by_cases hadm : EndpointPathAdmissible b (a / 2)
  · exact alpha_two_seq ha hadm
  · unfold EndpointPathAdmissible at hadm
    by_cases h1 : 2 * (a / 2) + 1 ≤ b
    · have h2 : a / 2 ≠ 0 ∧ b = 4 * (a / 2) + 1 := by
        constructor
        · intro h0; exact hadm ⟨h1, Or.inl h0⟩
        · by_contra h3; exact hadm ⟨h1, Or.inr h3⟩
      by_cases hpar : a % 2 = 0
      · obtain ⟨t, rfl, rfl⟩ : ∃ t, a = 2 * t ∧ b = 4 * t + 1 :=
          ⟨a / 2, by omega, by omega⟩
        exact alpha_even_resonance t (by omega)
      · obtain ⟨t, rfl, rfl⟩ : ∃ t, a = 2 * t + 1 ∧ b = 4 * t + 1 :=
          ⟨a / 2, by omega, by omega⟩
        by_cases ht : t = 1
        · subst ht; exact a2_3_5_alpha
        · exact alpha_odd_resonance t (by omega)
    · obtain ⟨t, rfl, rfl⟩ : ∃ t, a = 2 * t ∧ b = 2 * t := ⟨a / 2, by omega, by omega⟩
      by_cases ht2 : t = 2
      · subst ht2; exact a2_4_4_alpha
      by_cases ht3 : t = 3
      · subst ht3; exact a2_6_6_alpha
      exact alpha_equal_even t (by omega)

/-- **A2.** -/
theorem a2 : A2 := by
  intro a b ha hb hne
  have hne' : ¬(a = 2 ∧ b = 2) := by
    rintro ⟨rfl, rfl⟩; exact hne rfl
  by_cases hab : a ≤ b
  · exact a2_sorted ha hab hne'
  · exact alpha_swap2 (a2_sorted hb (by omega) (by omega))

end AlphaSupply
