import Eleven.Graceful11
import AlphaSupply.Unified
/- The result for six to eleven legs under the single definition `Ariadne.GracefulSpider`. -/
namespace AlphaSupply.Unified
open Ariadne
theorem graceful11 {n : ℕ} (hn : n = 11) (l : Fin n → ℕ)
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
    gracefulSpider_of_graceful L hnn (Spider.graceful11_complete L (by rw [hlen]; exact hn) hpos)
  have hmap : L.map Int.toNat = List.ofFn l := by
    simp only [L, List.map_ofFn]
    congr 1
  rw [hmap] at hp
  have hk : k = n := by simpa using hp.length_eq
  subst hk
  exact hg.of_list_perm hp

/-- **Every spider with six to eleven legs of positive lengths is graceful.** -/
theorem graceful6to11 {n : ℕ} (hn : 6 ≤ n ∧ n ≤ 11) (l : Fin n → ℕ)
    (hl : Positive l) : GracefulSpider l := by
  by_cases h : n = 11
  · exact graceful11 h l hl
  · exact graceful6to10 (by omega) l hl

#print axioms graceful6to11
end AlphaSupply.Unified
