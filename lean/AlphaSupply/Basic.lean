import AlphaSupply.Spec
import Ariadne.Core.Fusion
import Ariadne.Core.Reindex
import Ariadne.Seven.OneArm

/-!
# Basic transport lemmas for the α-supply

* offset-zero α-cores are exactly hub-zero α-labelings;
* arm permutations preserve `Alpha`;
* sequential fusion of one-arm α-cores.
-/
namespace AlphaSupply
open Ariadne

theorem HasAlphaCore.toAlpha {n : ℕ} {S : Fin n → ℕ} (h : HasAlphaCore S 0) : Alpha S := by
  obtain ⟨f, hf⟩ := h
  have h1 := offsetCore_zero_iff.mp hf.1
  refine ⟨f, h1.1, h1.2, kappa_le_edgeCount S, ?_⟩
  intro p
  simpa using hf.2 p

theorem Alpha.toCore {n : ℕ} {S : Fin n → ℕ} (h : Alpha S) : HasAlphaCore S 0 :=
  HasAlphaHubZero.to_alphaCore_zero h

theorem Alpha.reindex {n m : ℕ} {S : Fin n → ℕ} {T : Fin m → ℕ} (h : Alpha S)
    (e : Fin n ≃ Fin m) (he : ∀ i, T (e i) = S i) : Alpha T :=
  AlphaSupply.HasAlphaCore.toAlpha (HasAlphaCore.reindex h.toCore e he)

theorem fin2_cases (i : Fin 2) : i = 0 ∨ i = 1 := by
  have h : i.val = 0 ∨ i.val = 1 := by have := i.isLt; omega
  rcases h with h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Fin.ext h)

theorem alpha_swap2 {a b : ℕ} (h : Alpha ![a, b]) : Alpha ![b, a] :=
  h.reindex (Equiv.swap 0 1) (by intro i; rcases fin2_cases i with rfl | rfl <;> rfl)

@[simp] theorem kappa_one (a : ℕ) : kappa ![a] = a / 2 := by
  simp [kappa]

@[simp] theorem kappa_two (a b : ℕ) : kappa ![a, b] = a / 2 + b / 2 := by
  simp [kappa, Fin.sum_univ_two]

@[simp] theorem edgeCount_two (a b : ℕ) : edgeCount ![a, b] = a + b := by
  simp [edgeCount, Fin.sum_univ_two]

theorem append_one_one (a b : ℕ) : appendLengths ![a] ![b] = ![a, b] := by
  funext i
  rcases fin2_cases i with rfl | rfl <;> rfl

/-- Sequential fusion of two one-arm α-cores (C3.3 with C5). -/
theorem alpha_two_seq {a b : ℕ} (ha : 1 ≤ a) (hb : EndpointPathAdmissible b (a / 2)) :
    Alpha ![a, b] := by
  have h1 : HasAlphaCore ![a] 0 := oneArmAlphaCore a 0 ⟨by omega, Or.inl rfl⟩
  have h2 : HasAlphaCore ![b] (0 + kappa ![a]) := by
    simpa using oneArmAlphaCore b (a / 2) hb
  have h := HasAlphaCore.fuse_alphaCore h1 h2
  rw [append_one_one] at h
  exact AlphaSupply.HasAlphaCore.toAlpha h

end AlphaSupply
