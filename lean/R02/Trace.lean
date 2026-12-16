import Scale
namespace Spider.Pack
open Fusion
abbrev Rows := List Bag
def size (l : Bag) : Int := l.length
theorem relist {A B : Arms} (h : A.Perm B) {r : Rows} (e : r.map size = A) :
 ∃ t : Rows, t.map size = B ∧ r.Perm t := by
 induction h generalizing r with
 | nil => exact ⟨r,e,.refl _⟩
 | cons x _ ih =>
   cases r with
   | nil => contradiction
   | cons y ys =>
     simp only [List.map_cons,List.cons.injEq] at e
     obtain ⟨t,a,b⟩ := ih e.2
     exact ⟨y::t,by rw [List.map_cons,e.1,a],.cons _ b⟩
 | swap =>
   match r with
   | [] | [_] => simp at e
   | x::y::l =>
     simp only [List.map_cons,List.cons.injEq] at e
     exact ⟨y::x::l,by simp [e.1,e.2.1,e.2.2],.swap _ _ _⟩
 | trans _ _ i j =>
   obtain ⟨t,a,b⟩ := i e
   obtain ⟨u,c,d⟩ := j a
   exact ⟨u,c,b.trans d⟩

theorem rowsSheet (r : Rows) :
 Sheet (r.map size) (r.flatMap id) (r.flatMap (walk 0)) := by
 induction r with
 | nil => exact .nil
 | cons l _ ih => exact .cons l ih
theorem lengths {L V D} (r : Sheet L V D) : (V.length:Int)=total L ∧ (D.length:Int)=total L := by
 induction r with
 | nil => decide
 | cons l _ ih =>
   have h := congrArg List.length (walkIndex 0 l)
   simp at h
   simp only [List.length_append,total];omega
 | perm _ u v ih => rw [← u.length_eq,← v.length_eq];exact ih

def Trace {X E : Type} (L : Arms) (a b : E → X) (z : X) (f : X → Int) :=
 ∃ r : Rows, r.map size = L ∧ (∀ x, x=z ∨ f x ∈ r.flatMap id) ∧
 (∀ e, diff f a b e ∈ r.flatMap (walk 0))

theorem canon (L : Arms) (p : Pos L) (f : Option (Site L) → Int) (h : f none=0) :
 Trace L parent some none f := by
 let val (i j : Nat) := if hi : i < L.length then
   if hj : (j:Int)<L.getD i 0 then f (some ⟨i,j,hi,hj⟩) else 0 else 0
 let line (i : Nat) := (List.range (L.getD i 0).toNat).map (val i)
 let r := (List.range L.length).map line
 have mem (x : Site L) : line x.i ∈ r :=
   List.mem_map.mpr ⟨x.i,List.mem_range.mpr x.idx,rfl⟩
 have atD (x : Site L) : (line x.i).getD x.d 0 = f (some x) := by
   have u := x.lim
   have a : x.d < (line x.i).length := by simp only [line,List.length_map,List.length_range];omega
   simp [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem a]
   simp only [line,List.getElem_map,List.getElem_range,val,dif_pos x.idx,dif_pos x.lim]
 refine ⟨r,?_,?_,?_⟩
 · unfold r;rw [List.map_map]
   apply Eq.trans _ (Cover.tabulate L 0)
   apply List.map_congr_left
   intro i hi
   have g := List.mem_range.mp hi
   have a : L.getD i 0 ∈ L := by
     simp [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem g]
   have := p _ a
   simp only [Function.comp_def,size,line,List.length_map,List.length_range];omega
 · rintro (_|x)
   · exact .inl rfl
   · right;apply List.mem_flatMap.mpr
     refine ⟨_,mem x,?_⟩
     change f (some x) ∈ line x.i
     rw [← valIndex (line x.i)]
     exact List.mem_map.mpr ⟨x.d,List.mem_range.mpr (by have := x.lim;simp only [line,List.length_map,List.length_range];omega),atD x⟩
 · intro x
   refine List.mem_flatMap.mpr ⟨_,mem x,?_⟩
   rw [← walkIndex]
   refine List.mem_map.mpr ⟨x.d,List.mem_range.mpr (by have := x.lim;simp only [line,List.length_map,List.length_range];omega),?_⟩
   unfold delta diff parent
   rw [atD x]
   split
   · rw [h]
   · exact congrArg (fun a => dist a (f (some x))) (atD ⟨x.i,x.d-1,x.idx,by have := x.lim;omega⟩)
end Spider.Pack
