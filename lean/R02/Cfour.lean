import Prefix
namespace Spider.Pack
open Fusion
theorem evenFront {n m c : Int} (hc : 1≤c) (hm : m=4*c) (e : n=m+2*c+2)
 (h : Path m c ((m+1)/2)) : Path n c ((n+1)/2) := by
 let b := (n+1)/2
 let f := fun x => c+1+x
 have q := transform (p:=c) (k:=(m+1)/2) (V:=I 0 m) (D:=I 1 (m-1))
   (t:=b) f id (by
     intro x y _ _ g;unfold crosses at *
     simp only [f,id,dist,b];repeat' first | omega | split) h
 obtain ⟨l,u,v,w⟩ := q
 rw [mapI (b:=c+1) (by intros;unfold f;omega)] at u
 rw [List.map_id] at v
 have seed : Chain 0 b (0::(I (c+1) m ++ [n-1])) ((n-1)::I 1 m) := by
   refine ⟨(n-1)::f c::l,.cons _ ((List.Perm.cons _ u).trans (by mix)),?_,?_⟩
   · rw [walk,walk,show dist 0 (n-1)=n-1 by unfold dist;split <;> omega,
       show dist (n-1) (f c)=m by unfold dist f;split <;> omega]
     apply List.Perm.cons
     apply (List.Perm.cons _ v).trans
     have j := topI 1 (show 0≤m-1 by omega)
     rw [show m-1+1=m by omega,show 1+(m-1)=m by omega] at j
     rw [j];mix
   · exact .inr ⟨by unfold crosses b;omega,by unfold crosses b f;omega,
       w.resolve_left (by unfold b;omega)⟩
 obtain ⟨r,hr,dr,cr⟩ := prefixPairs (c:=c) (h:=n-1) (by omega) (by omega)
   (by unfold b;omega) seed
 refine ⟨r,hr.trans ?_,dr.trans ?_,cr⟩
 · rw [splitI 0 (c+1) (m+c+1) n (by omega),Int.zero_add,
     topI (c+1) (show 0≤m+c by omega),sumI (c+1) (show 0≤m by omega) (show 0≤c by omega),
     show c+1+m=n-1-c by omega,show c+1+(m+c)=n-1 by omega];mix
 · rw [show n-1=m+2*c+1 by omega,topI 1 (show 0≤m+2*c by omega),
     sumI 1 (show 0≤m by omega) (show 0≤2*c by omega),
     show 1+(m+2*c)=m+2*c+1 by omega,show m+2*c+1-2*c=1+m by omega];mix

theorem alphaPath (n c : Int) (h : Rank.D n c) : Path n c ((n+1)/2) := by
 unfold Rank.D at h
 by_cases a : n=1
 · exact (alternating (w:=n) (p:=c) (by omega) h).1
 by_cases b : 2*c>(n-1)/2
 · let d := (n-1)/2-c
   have r := alphaPath n d (by unfold Rank.D d;omega)
   have q := mirror (p:=d) (by omega) r (by unfold d;omega)
   rw [show (n-1)/2-d=c by unfold d;omega] at q
   exact q
 by_cases g : n-2*c-1=4*c+1 ∧ c≠0
 · exact evenFront (by omega) rfl (by omega) (alphaPath (4*c) c (by unfold Rank.D;omega))
 have r := alphaPath (n-2*c-1) c (by unfold Rank.D;omega)
 have t := oddFront (n:=n) (by omega) (by omega) (by omega) r (.inr ⟨rfl,by omega⟩)
 rw [if_neg (by omega)] at t
 exact t
termination_by (c.toNat,n.toNat)
decreasing_by all_goals simp_wf; have u := h.1; have v := h.2.1; omega

theorem lastPath (n c : Int) (h : 0≤c ∧ c<n) : Path n c (-1) := by
 by_cases b : 2*c≥n
 · have t := complement 0 (lastPath n (n-1-c) (by omega))
   rw [show 0+n-1-(n-1-c)=c by omega,if_pos (by decide)] at t
   exact t
 by_cases a : Rank.D n c
 · obtain ⟨l,u,v,_⟩ := alphaPath n c a
   exact ⟨l,u,v,.inl (by decide)⟩
 unfold Rank.D at a
 have r := lastPath (2*c) c (by omega)
 exact oddFront (by omega) (by omega) (by omega) r (.inl (by decide))
termination_by (n.toNat,c.toNat)
decreasing_by all_goals simp_wf;omega

theorem allPaths : PathsAll where
 alt := by
   intro n p _ h
   have a := alphaPath n p h
   have b := complement 0 a
   unfold Rank.D at h
   rw [Int.zero_add,if_neg (by omega),show n-(n+1)/2=n/2 by omega] at b
   exact ⟨a,b⟩
 last := fun _ h => lastPath _ _ h
#print axioms allPaths
end Spider.Pack
