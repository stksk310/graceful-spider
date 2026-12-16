import Table
import Quads
namespace Spider.Pack

theorem smallFour {a b c d : Int} (ha : 1≤a) (hb : a≤b) (hc : b≤c) (hd : c≤d) (ht : d≤12) :
 HZ [a,b,c,d] := by
 have r := b_
 simp only [Box4] at r
 exact r a ha (by omega) b hb (by omega) c hc (by omega) d hd ht

theorem shortPlusUnits (L : Arms) (n : Nat) (h : L.length=4)
 (m : ∀ x ∈ L, 1≤x ∧ x≤12) : HZ (List.replicate n 1 ++ L) := by
 induction n with
 | succ n ih => exact ih.unit
 | zero =>
   have v := Cover.tabulate L 0
   rw [h] at v
   let x := fun i => L.getD i 0
   obtain ⟨a,b,c,d,p,i,j,k⟩ := sortFour (x 0) (x 1) (x 2) (x 3)
   have t : [a,b,c,d].Perm L := p.trans (List.Perm.of_eq v)
   exact (smallFour (m a (t.mem_iff.mp (by simp))).1 i j k
     (m d (t.mem_iff.mp (by simp))).2).perm t
#print axioms shortPlusUnits

theorem fourHZ (u : AlphaBase) (a b c d : Int) (ha : 1≤a) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d) :
 HZ [a,b,c,d] := by
 obtain ⟨i,j,k,l,p,r,s,t⟩ := sortFour a b c d
 have e := p.mem_iff.mp (List.mem_cons_self (a:=i) (l:=[j,k,l]))
 simp at e
 have g : 1≤i := by omega
 apply HZ.perm _ p
 by_cases m : l≤12
 · exact smallFour g r s t m
 · exact alphaHZ (u.four i j k l g r s t (by omega))

theorem extend {A T} (a : Alpha A) (p : Pos T) (t : Tail (cut A) (odds A) T) :
 HZ (A++T) := tails allPaths (offset allPaths) a p t

theorem fromAlpha (u : AlphaBase) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := graceful810 ⟨shells u,fourHZ u,extend⟩ L n p

#print AlphaBase
#check fromAlpha
#print axioms smallFour
#print axioms extend
#print axioms fourHZ
#print axioms fromAlpha
end Spider.Pack
