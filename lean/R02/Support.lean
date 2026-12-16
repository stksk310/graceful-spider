import Normalize
import Tree6
import Tree9
import Tree10
namespace Cover

def word (n : Nat) (y : X) := (List.range n).map y
def Short (n : Nat) (L : List Int) := L.length = n ∧ ∀ a ∈ L, 2 ≤ a ∧ a ≤ 12
def Witness (n : Nat) (r : Nat → Test) (L : List Int) :=
 ∃ y, (word n y).Perm L ∧ ∃ f, (r f).holds y

theorem tabulate {α : Type} (L : List α) (d : α) : (List.range L.length).map (fun j => L.getD j d) = L := by
 apply List.ext_getElem (by simp)
 intro i hi hj
 simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]

theorem coverList {n : Nat} {r r' : Nat → Test} {t : Tree}
    (hn : 0 < n) (cert : verify n r t (fun _ => (2,12)) = true)
    (bridge : ∀ x f, (r f).holds x = (r' f).holds x)
    (L : List Int) (h : Short n L) : Witness n r' L := by
 let leI : Int → Int → Bool := fun a b => decide (a ≤ b)
 let M := L.mergeSort leI
 have hp : M.Perm L := List.mergeSort_perm _ _
 have hm := hp.length_eq.trans h.1
 have hs : M.Pairwise (fun a b => a ≤ b) := by
   have t' := List.sorted_mergeSort (le := leI) (by simp [leI]; intros; omega)
      (by simp [leI]; intros; omega) L
   simpa [M,leI] using t'
 let x : X := fun i => M.getD i 0
 have get (i) (hi : i < M.length) : x i = M[i] := by
   simp [x,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi]
 have hsort : Sorted n x := by
   intro i j hij hj
   by_cases e : i = j
   · subst i; exact Int.le_refl _
   rw [get i (by omega),get j (by omega)]
   exact List.pairwise_iff_getElem.mp hs _ _ _ _ (by omega)
 have hb : InBox n x (fun _ => (2,12)) := by
   intro i hi
   rw [get i (by omega)]
   exact h.2 _ (hp.mem_iff.mp (List.getElem_mem _))
 obtain ⟨p,hp',f,hf⟩ := sound t hn hsort hb cert
 let y : X := fun i => x (pos p i)
 refine ⟨y,?_,f,(bridge y f).mp hf⟩
 have hl := hp'.length_eq.trans (List.length_range)
 have e : word n y = p.map x := by
   have g := congrArg (List.map x) (tabulate p 0)
   rw [hl] at g
   simpa [word,List.map_map,y,pos,Function.comp_def] using g
 rw [e]
 apply (hp'.map x).trans
 have hw : word n x = M := hm ▸ tabulate M 0
 change (word n x).Perm L
 rw [hw]
 exact hp

theorem six (L : List Int) (h : Short 6 L) : Witness 6 rules6P L :=
  coverList (by decide) check6 rules6_eq L h
theorem nine (L : List Int) (h : Short 9 L) : Witness 9 rules9 L :=
  coverList (by decide) check9 (fun _ _ => rfl) L h
theorem ten (L : List Int) (h : Short 10 L) : Witness 10 rules10P L :=
  coverList (by decide) check10 rules10_eq L h

-- Boolean coefficients as support predicates on words modulo permutation.
def support (n : Nat) (r : Nat → Test) (L : List Int) := Short n L ∧ Witness n r L
theorem sixthIdentity : support 6 rules6P = Short 6 :=
 funext fun L => propext ⟨And.left,fun h => ⟨h,six L h⟩⟩
theorem tenthIdentity : support 10 rules10P = Short 10 :=
 funext fun L => propext ⟨And.left,fun h => ⟨h,ten L h⟩⟩
#print axioms sixthIdentity
#print axioms nine
#print axioms tenthIdentity
end Cover
