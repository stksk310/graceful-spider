import Mirror
namespace Spider.Pack
open Fusion
theorem splitI (a b c n : Int) (h : 0≤b ∧ 0≤c ∧ b+c=n) :
 I a n = I a b ++ I (a+b) c := h.2.2 ▸ sumI a h.1 h.2.1

theorem prefixPairs {c k h : Int} {V D : Bag} (hc : 0≤c)
 (hh : 2*c<h) (hk : k<0 ∨ (c<k ∧ k≤h-c))
 (seed : Chain 0 k (0::V) D) :
 Chain c k (I 0 (c+1) ++ I (h-c) c ++ V) (I (h-2*c) (2*c) ++ D) := by
 suffices aux : ∀ j : Nat, (j:Int)≤c → Chain j k (I 0 (j+1:Int) ++ I (h-j) j ++ V) (I (h-2*(j:Int)) (2*(j:Int)) ++ D) by
   simpa [Int.toNat_of_nonneg hc] using aux c.toNat (by omega)
 intro j
 induction j with
 | zero => intro _;simpa [show I 0 1=[0] by rfl] using seed
 | succ j ih =>
   intro hj
   rw [Int.natCast_succ] at hj ⊢
   have hc : 0 ≤ (j:Int) := by omega
   obtain ⟨l,u,v,w⟩ := ih (by omega)
   generalize (j:Int) = c at *
   let x := h-(c+1)
   refine ⟨x::c::l,?_,?_,?_⟩
   · apply (List.Perm.cons _ (List.Perm.cons _ u)).trans
     have q : I (h-(c+1)) (c+1)=x::I (h-c) c := by
       have t := lowI x hc;rw [Int.add_comm 1 c,show x+1=h-c by unfold x;omega] at t;exact t
     rw [topI 0 (show 0≤c+1 by omega),q,Int.zero_add];mix
   · rw [walk,walk,show dist (c+1) x=h-2*(c+1) by unfold dist x;split <;> omega,
       show dist x c=h-2*(c+1)+1 by unfold dist x;split <;> omega]
     apply (List.Perm.cons _ (List.Perm.cons _ v)).trans
     rw [splitI _ 2 (2*c) (2*(c+1)) (by omega),show h-2*(c+1)+2=h-2*c by omega]
     have ex (z : Int) : I z 2=[z,z+1] := by
       have a := topI z (show (0:Int)≤1 by decide)
       have b := topI z (show (0:Int)≤0 by decide)
       simp at b
       simpa [b] using a
     rw [ex];simp
   · simp only [Cross,crosses];unfold x;rcases w with e|e
     · exact .inl e
     · by_cases a : k<0
       · exact .inl a
       exact .inr ⟨by omega,by omega,e⟩

theorem oddFront {n m c k : Int} (hc : 0≤c) (hm : c<m) (e : n=m+2*c+1)
 (h : Path m c k) (t : k<0 ∨ (k=(m+1)/2 ∧ 2*c<m)) :
 Path n c (if k<0 then -1 else (n+1)/2) := by
 let b := if k<0 then (-1:Int) else (n+1)/2
 have q := complement (c+1) h
 rw [show c+1+m-1-c=m by omega,show (if k<0 then (-1:Int) else c+1+m-k)=b by unfold b;split <;> omega] at q
 obtain ⟨l,u,v,w⟩ := q
 have seed : Chain 0 b (0::I (c+1) m) (I 1 m) := by
   refine ⟨m::l,.cons _ u,?_,?_⟩
   · rw [walk,show dist 0 m=m by unfold dist;split <;> omega]
     apply (List.Perm.cons _ v).trans
     have j := topI 1 (show 0≤m-1 by omega)
     rw [show m-1+1=m by omega,show 1+(m-1)=m by omega] at j
     rw [j];mix
   · by_cases a : b<0
     · exact .inl a
     exact .inr ⟨by unfold crosses;unfold b at *;split at * <;> omega,w.resolve_left a⟩
 obtain ⟨r,hr,dr,cr⟩ := prefixPairs (h:=n) hc (by omega) (by unfold b;split <;> omega) seed
 refine ⟨r,hr.trans ?_,dr.trans ?_,cr⟩
 · rw [splitI 0 (c+1) (m+c) n (by omega),Int.zero_add,splitI _ m c (m+c) (by omega),
     show c+1+m=n-c by omega];mix
 · rw [splitI 1 m (2*c) (n-1) (by omega),show 1+m=n-2*c by omega];mix
end Spider.Pack
