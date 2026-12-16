import Cfour
namespace Spider.Pack
open Fusion
theorem crossesAt {k a : Int} {l : Bag} (h : Cross k a l) (j : Nat) (hj : j<l.length) :
 crosses (k-1) (if j=0 then a else l.getD (j-1) 0) (l.getD j 0) := by
 induction l generalizing a j with
 | nil => contradiction
 | cons x xs ih =>
   cases j with
   | zero => exact h.1
   | succ j =>
     have b := ih h.2 j (by simp at hj;omega)
     cases j <;> exact b

theorem single (m : Int) (h : 1≤m) : Alpha [m] := by
 obtain ⟨l,v,d,c⟩ := alphaPath (m+1) 0 (by unfold Rank.D;omega)
 rw [Int.add_comm m 1,lowI 0 (by omega),Int.zero_add] at v
 have u := v.cons_inv
 rw [show m+1-1=m by omega] at d
 have len := u.length_eq
 simp [I] at len
 have eqm : (l.length:Int)=m := by omega
 let L : Arms := [(l.length:Int)]
 let xs := List.range l.length
 let mk : {i // i ∈ xs} → Site L := fun i =>
   ⟨0,i.val,by simp [L],by
     change (i.val:Int) < (l.length:Int)
     have := List.mem_range.mp i.property; omega⟩
 let f : Site L → Int := fun p => l.getD p.d 0
 have allx : ∀ x, x ∈ xs.attach.map mk := by
    rintro ⟨i,d,hi,hd⟩
    change i < 1 at hi
    obtain rfl : i = 0 := by omega
    change (d:Int) < (l.length:Int) at hd
    let a : {i // i ∈ xs} := ⟨d,List.mem_range.mpr (by omega)⟩
    exact List.mem_map.mpr ⟨a,List.mem_attach _ _,rfl⟩
 have vv : Enum f l := by
   refine ⟨_,allx,?_⟩
   rw [List.map_map]
   change (xs.attach.map fun i => l.getD i.val 0).Perm l
   rw [List.attach_map_val (f:= fun j => l.getD j 0)]
   exact List.Perm.of_eq (valIndex l)
 have dd : Enum (diff (withRoot f) parent some) (walk 0 l) := by
   refine ⟨_,allx,?_⟩
   rw [List.map_map]
   have eq : diff (withRoot f) parent some ∘ mk = fun i => delta 0 l i.val := by
     funext i
     simp only [Function.comp_apply,diff,delta,parent,mk]
     split <;> rfl
   rw [eq,List.attach_map_val (f:=delta 0 l)]
   change ((List.range l.length).map _).Perm _
   rw [walkIndex]
 rw [← eqm]
 change Alpha L
 have t : total L=m := by simp [total,L,eqm]
 have b : cut L=(m+1+1)/2-1 := by simp [cut,L];omega
 obtain ⟨_,vx,vy⟩ := vv
 obtain ⟨_,dx,dy⟩ := dd
 refine ⟨_,_,_,_,f,Shape.canonical L,by omega,by omega,
    Enum.toExact ⟨_,vx,vy.trans u⟩ (by omega),Enum.toExact ⟨_,dx,dy.trans d⟩ (by omega),?_⟩
 intro e
 have g := e.lim
 have i := e.idx
 change e.i < 1 at i
 rw [show e.i=0 by omega] at g
 change (e.d:Int)<(l.length:Int) at g
 have a := crossesAt (c.resolve_left (by omega)) e.d (by omega)
 rw [b]
 unfold parent
 split <;> rename_i hd
 · rw [if_pos hd] at a;exact a
 · rw [if_neg hd] at a;exact a
#print axioms single
end Spider.Pack
