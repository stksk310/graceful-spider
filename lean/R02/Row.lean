import Hole
namespace Spider.Pack
open Fusion
def walk (a : Int) : Bag → Bag
 | [] => []
 | x::xs => dist a x :: walk x xs
def delta (a : Int) (l : Bag) (j : Nat) :=
 dist (if j=0 then a else l.getD (j-1) 0) (l.getD j 0)
theorem walkIndex (a : Int) (l : Bag) : (List.range l.length).map (delta a l) = walk a l := by
 induction l generalizing a with
 | nil => rfl
 | cons x xs ih =>
   rw [List.length_cons,List.range_succ_eq_map,List.map_cons,List.map_map,walk,← ih]
   have h : delta a (x::xs) ∘ Nat.succ = delta x xs := by
     funext j;cases j <;> rfl
   rw [h];rfl
theorem valIndex (l : Bag) : (List.range l.length).map (fun j => l.getD j 0) = l :=
 Cover.tabulate l 0

theorem row (l : Bag) : Outer [(l.length:Int)] l (walk 0 l) := by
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
 refine ⟨_,_,_,_,f,Shape.canonical _,⟨_,allx,?_⟩,_,allx,?_⟩
 · rw [List.map_map]
   change (xs.attach.map fun i => l.getD i.val 0).Perm l
   rw [List.attach_map_val (f:= fun j => l.getD j 0)]
   exact List.Perm.of_eq (valIndex l) 
 · rw [List.map_map]
   have eq : diff (withRoot f) parent some ∘ mk = fun i => delta 0 l i.val := by
     funext i
     simp only [Function.comp_apply,diff,delta,parent,mk]
     split <;> rfl
   rw [eq,List.attach_map_val (f:=delta 0 l)]
   change ((List.range l.length).map _).Perm _
   rw [walkIndex]

theorem rowAs {l V D : Bag} {w : Int} (v : l.Perm V) (e : (walk 0 l).Perm D)
 (h : (l.length:Int)=w) : Outer [w] V D := by
 obtain ⟨X,E,a,b,f,g,⟨xs,m,p⟩,⟨es,r,t⟩⟩ := row l
 subst w
 exact ⟨_,_,_,_,_,g,⟨_,m,p.trans v⟩,_,r,t.trans e⟩

theorem empty : Pack [] [] [] := by
 have u (x : Site []) : False := by have := x.idx; simp at this
 refine ⟨_,_,_,_,_,fun _ => 0,Shape.canonical [],rfl,⟨[],?_,.refl _⟩,[],fun x => (u x).elim,.refl _⟩
 rintro (_|x)
 · exact .inl rfl
 · exact (u x).elim

def Cross (k : Int) (a : Int) : Bag → Prop
 | [] => True
 | x::xs => crosses (k-1) a x ∧ Cross k x xs

def Path (w p k : Int) : Prop :=
 ∃ l : Bag, (p::l).Perm (I 0 w) ∧ (walk p l).Perm (I 1 (w-1)) ∧
    (k < 0 ∨ Cross k p l)
end Spider.Pack
