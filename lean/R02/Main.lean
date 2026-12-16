import All
namespace Spider
open Cover
theorem adjacent (L : Arms) (h : L.Pairwise (· ≤ ·)) (i : Nat)
 (hi : i+1 < L.length) : L.getD i 0 ≤ L.getD (i+1) 0 := by
 simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,
    List.getElem?_eq_getElem (show i < L.length by omega),Option.getD_some]
 exact List.pairwise_iff_getElem.mp h _ _ _ _ (by omega)

theorem select (L : Arms) (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10)
 (p : Pos L) : Route L := by
 let cmp := fun a b : Int => decide (a ≤ b)
 let M := L.mergeSort cmp
 have hp : M.Perm L := List.mergeSort_perm _ _
 have hh := hp.length_eq
 have hs : M.Pairwise (· ≤ ·) := by
   have h := List.sorted_mergeSort (le := cmp) (by simp [cmp]; intros; omega)
      (by simp [cmp]; intros; omega) L
   simpa [cmp,M] using h
 have pm : Pos M := fun a ha => p a (hp.mem_iff.mp ha)
 have lo : 1 ≤ M.getD 0 0 := by
   have h0 : 0 < M.length := by omega
   simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h0,Option.getD_some]
   exact pm _ (List.getElem_mem _)
 let x := fun i => M.getD i 0
 have v := tabulate M 0
 apply Route.perm _ hp
 rcases n with h|h|h
 · rw [hh,h] at v
   rw [← v]
   exact eight (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7)
     (by refine ⟨lo,?_⟩; repeat' first | constructor | exact adjacent M hs _ (by omega))
 · rw [hh,h] at v
   rw [← v]
   exact nineArms (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7) (x 8)
     (by refine ⟨lo,?_⟩; repeat' first | constructor | exact adjacent M hs _ (by omega))
 · rw [hh,h] at v
   rw [← v]
   exact tenArms (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) (x 6) (x 7) (x 8) (x 9)
     (by refine ⟨lo,?_⟩; repeat' first | constructor | exact adjacent M hs _ (by omega))

theorem reduce810 (S : Supply) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Low L := (select L n p).realize S

theorem graceful810 (S : Supply) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := (reduce810 S L n p).graceful

#check select
#check graceful810
#print axioms select
#print axioms graceful810
end Spider
