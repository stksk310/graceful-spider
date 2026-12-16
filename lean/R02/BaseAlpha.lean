import Single
namespace Spider.Pack
open Cover E Test
structure AlphaBase : Prop where
 two : ∀ a b : Int, 1≤a → 1≤b → (a≠2 ∨ b≠2) → Alpha [a,b]
 three : ∀ a b c : Int, 2≤a → a≤b → b≤c → ¬Nine.exceptional a b c → Alpha [a,b,c]
 four : ∀ a b c d : Int, 1≤a → a≤b → b≤c → c≤d → 13≤d → Alpha [a,b,c,d]

theorem alphaPerm {A B : Arms} (h : Alpha A) (p : A.Perm B) : Alpha B := by
 have e : cut A=cut B := by
   clear h
   induction p with
   | nil => rfl
   | cons _ _ ih => simp [cut,ih]
   | swap => simp only [cut];omega
   | trans _ _ i j => exact i.trans j
 obtain ⟨X,D,a,b,f,g,r⟩ := h
 exact ⟨X,D,a,b,f,g.perm p,by rw [← e,← sumPerm p];exact r⟩

theorem sortFour (a b c d : Int) :
 ∃ i j k l : Int, [i,j,k,l].Perm [a,b,c,d] ∧ i≤j ∧ j≤k ∧ k≤l := by
 let L := [a,b,c,d]
 let cmp := fun a b : Int => decide (a ≤ b)
 let M := L.mergeSort cmp
 have hp : M.Perm L := List.mergeSort_perm _ _
 have hh : M.length=4 := hp.length_eq
 have hs : M.Pairwise (· ≤ ·) := by
   have h := List.sorted_mergeSort (le := cmp) (by simp [cmp]; intros; omega)
      (by simp [cmp]; intros; omega) L
   simpa [cmp,M] using h
 have v := tabulate M 0
 rw [hh] at v
 refine ⟨M.getD 0 0,M.getD 1 0,M.getD 2 0,M.getD 3 0,(List.Perm.of_eq v).trans hp,?_,?_,?_⟩
 · exact adjacent M hs 0 (by omega)
 · exact adjacent M hs 1 (by omega)
 · exact adjacent M hs 2 (by omega)

theorem fourShell (u : AlphaBase) (a b c d : Int) (ha : 1≤a) (hb : 1≤b)
 (hc : 1≤c) (hd : 13≤d) : Alpha [a,b,c,d] := by
 obtain ⟨i,j,k,l,p,r,s,t⟩ := sortFour a b c d
 have e := p.mem_iff.mp (List.mem_cons_self (a:=i) (l:=[j,k,l]))
 have f : d ∈ [i,j,k,l] := p.mem_iff.mpr (by simp)
 simp at e f
 exact alphaPerm (u.four i j k l (by omega) r s t (by omega)) p

theorem alphaHZ {A} (h : Alpha A) : HZ A := by
 have t := close (T:=[]) (Q:=0) (t:=0) h (by decide) (by decide) rfl empty
 simpa using t
end Spider.Pack
