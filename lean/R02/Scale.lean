import Pair
namespace Spider.Pack
open Fusion
inductive Sheet : Arms → Bag → Bag → Prop
 | nil : Sheet [] [] []
 | cons {L V D} (l : Bag) : Sheet L V D →
     Sheet ((l.length:Int)::L) (l++V) (walk 0 l ++ D)
 | perm {L V D W F} : Sheet L V D → List.Perm V W → List.Perm D F → Sheet L W F

def Labeled (L : Arms) := 0 ≤ total L ∧ Sheet L (I 1 (total L)) (I 1 (total L))
theorem Sheet.pack {L V D} (h : Sheet L V D) : Pack L V D := by
 induction h with
 | nil => exact empty
 | cons l _ ih => exact join (row l) ih
 | perm _ v d ih => exact reorder ih v d
theorem Labeled.hz {L} (h : Labeled L) : HZ L := finish h.2.pack h.1
theorem Labeled.unit {L} (h : Labeled L) : Labeled (1::L) := by
 have n := h.1
 refine ⟨by rw [total];omega,?_⟩
 rw [total,Int.add_comm 1,topI 1 n]
 have r := Sheet.cons [1+total L] h.2
 rw [walk,walk,show dist 0 (1+total L) = 1+total L by unfold dist;split <;> omega] at r
 exact r.perm List.perm_append_comm List.perm_append_comm

inductive Lift : Arms → Arms → Int → Prop
 | nil : Lift [] [] 0
 | cons {L B t} (x : Int) : Lift L B t → Lift (x::L) ((2*x)::B) t
 | bump {L B} (x : Int) : Lift L B 0 → Lift (x::L) ((2*x+1)::B) 1

theorem Lift.size {L B t} (h : Lift L B t) :
 total B = 2*total L+t ∧ (t=0 ∨ t=1) := by
 induction h with
 | nil => decide
 | cons _ _ ih => simp only [total];omega
 | bump _ _ ih => exact ⟨by simp only [total];omega,.inr rfl⟩

def merged (p t : Int) (V D : Bag) := D.map dbl ++ V.map (gap p) ++ I (2*p+1) t
def values (p t : Int) (V : Bag) := V.map dbl ++ V.map (opp p) ++ I (2*p+1) t
theorem grow {L V D B t} (h : Sheet L V D) (p : Int) (hp : 0≤p) (r : Lift L B t) :
 Pack B (values p t V) (merged p t V D) := by
 induction h generalizing B t with
 | nil => cases r;exact empty
 | perm _ u v ih =>
   exact reorder (ih r) (((u.map dbl).append (u.map (opp p))).append_right _)
     (((v.map dbl).append (u.map (gap p))).append_right _)
 | cons l _ ih =>
   have len (f : Bool) : ((pairs p f l).length:Int)=2*l.length := by
     have e := (pairWalk p l f 0).1.length_eq
     simp at e;omega
   cases r with
   | cons _ g =>
     obtain ⟨u,v⟩ := pairWalk p l false 0
     change (walk 0 _).Perm _ at v
     apply reorder (join (rowAs u v (len false)) (ih g)) <;>
       simp only [values,merged,List.map_append] <;> mix
   | bump _ g =>
     obtain ⟨u,v⟩ := pairWalk p l true 0
     have b : enc p true 0 = 2*p+1 := by simp [enc,opp]
     rw [b] at v
     have d : (walk 0 ((2*p+1)::pairs p true l)).Perm
       ((2*p+1)::((walk 0 l).map dbl ++ l.map (gap p))) := by
       rw [walk,show dist 0 (2*p+1)=2*p+1 by unfold dist;split <;> omega]
       exact .cons _ v
     have e : (((2*p+1)::pairs p true l).length:Int)=2*l.length+1 := by
       rw [List.length_cons,Int.natCast_succ,len]
     have i : I (2*p+1) 1 = [2*p+1] := by
       simpa using topI (2*p+1) (show (0:Int)≤0 by decide)
     apply reorder (join (rowAs (.cons _ u) d e) (ih g)) <;>
       simp only [values,merged,List.map_append,i,nilI] <;> mix

theorem double {L B t} (h : Labeled L) (r : Lift L B t) : HZ B := by
 have e := r.size
 apply finish _ (by have := h.1;omega)
 rw [e.1,sumI 1 (by have := h.1;omega : 0 ≤ 2*total L) (by omega),Int.add_comm 1]
 exact reorder (grow h.2 _ h.1 r) ((oppRange h.1).append_right _) ((gapRange h.1).append_right _)
#print axioms double
end Spider.Pack
