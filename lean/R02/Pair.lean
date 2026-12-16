import Nest
namespace Spider.Pack
open Fusion
theorem cover {l r : Bag} (h : l.Nodup) (s : ∀ x ∈ l, x ∈ r) (e : l.length=r.length) :
 r.Perm l := by
 induction l generalizing r with
 | nil => simp at e;rw [List.length_eq_zero_iff.mp e.symm]
 | cons x l ih =>
   obtain ⟨n,m⟩ := List.nodup_cons.mp h
   have a := s x (by simp)
   apply (List.perm_cons_erase a).trans
   apply List.Perm.cons
   apply ih m
   · intro y hy
     exact (List.mem_erase_of_ne (show y≠x by intro eq;subst y;contradiction)).mpr (s y (by simp [hy]))
   · rw [List.length_erase_of_mem a,← e];simp

def dbl (x : Int) := 2*x
def opp (p x : Int) := 2*p+1-2*x
def gap (p x : Int) := dist (dbl x) (opp p x)
theorem pairRange {p : Int} (hp : 0 ≤ p) (f : Int → Int)
 (h : ∀ z : Int, 1 ≤ z → z ≤ 2*p → z%2=1 → ∃ x, 1 ≤ x ∧ x ≤ p ∧ f x=z) :
 ((I 1 p).map dbl ++ (I 1 p).map f).Perm (I 1 (2*p)) := by
 apply cover (nodupI _ _)
 · intro z hz
   rw [memI] at hz
   rw [List.mem_append,List.mem_map,List.mem_map]
   by_cases he : z%2=0
   · exact .inl ⟨z/2,memI.mpr (by omega),by unfold dbl;omega⟩
   · obtain ⟨x,b,c,d⟩ := h z (by omega) (by omega) (by omega)
     exact .inr ⟨x,memI.mpr (by omega),d⟩
 · simp [I];omega
theorem oppRange {p : Int} (hp : 0≤p) :
 ((I 1 p).map dbl ++ (I 1 p).map (opp p)).Perm (I 1 (2*p)) := by
 apply pairRange hp
 intro z a b c
 exact ⟨(2*p+1-z)/2,by omega,by omega,by unfold opp;omega⟩
theorem gapRange {p : Int} (hp : 0≤p) :
 ((I 1 p).map dbl ++ (I 1 p).map (gap p)).Perm (I 1 (2*p)) := by
 apply pairRange hp
 intro z a b c
 by_cases h : (2*p+1+z)%4=0
 · exact ⟨(2*p+1+z)/4,by omega,by omega,by unfold gap dist dbl opp;split <;> omega⟩
 · exact ⟨(2*p+1-z)/4,by omega,by omega,by unfold gap dist dbl opp;split <;> omega⟩

def enc (p : Int) (flip : Bool) (x : Int) := if flip then opp p x else dbl x
def pairs (p : Int) (flip : Bool) : Bag → Bag
 | [] => []
 | x::xs => enc p flip x :: enc p (!flip) x :: pairs p (!flip) xs

macro "mix" : tactic => `(tactic| (apply List.perm_iff_count.mpr;intro z;simp only [List.count_append,List.count_cons,List.count_nil];omega))
theorem pairWalk (p : Int) (l : Bag) (flip : Bool) (a : Int) :
 (pairs p flip l).Perm (l.map dbl ++ l.map (opp p)) ∧
 (walk (enc p flip a) (pairs p flip l)).Perm ((walk a l).map dbl ++ l.map (gap p)) := by
 induction l generalizing flip a with
 | nil => exact ⟨.refl _,.refl _⟩
 | cons x xs ih =>
   obtain ⟨v,d⟩ := ih (!flip) x
   have u : dist (enc p flip a) (enc p flip x) = dbl (dist a x) := by
     cases flip <;> simp only [enc,Bool.false_eq_true,if_false,if_true,dist,dbl,opp] <;>
       repeat' first | omega | split
   have w : dist (enc p flip x) (enc p (!flip) x) = gap p x := by
     cases flip <;> simp [enc,gap,dist,dbl,opp] <;> repeat' first | omega | split
   simp only [pairs,walk,List.map_cons,u,w]
   constructor
   · apply (List.Perm.cons _ (List.Perm.cons _ v)).trans
     cases flip <;> simp [enc] <;> mix
   · apply (List.Perm.cons _ (List.Perm.cons _ d)).trans
     mix
end Spider.Pack
