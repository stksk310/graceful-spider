import Graph
namespace Spider.Odd
open Fusion
def narrow (l : Arms) := ∀ a ∈ l, ∀ b ∈ l, a ≤ b+1

theorem sums {l : Arms} (H : narrow l) (S : l.Pairwise (· ≥ ·))
 (i : Nat) (hi : i < l.length) :
 (l.length:Int)*(l.getD i 0 - 1) + i < total l ∧
 total l ≤ (l.length:Int)*l.getD i 0 + i := by
 induction l generalizing i with
 | nil => simp at hi
 | cons a l ih =>
   obtain ⟨ha,hs⟩ := List.pairwise_cons.mp S
   have hh : narrow l := fun x hx y hy => H x (by simp [hx]) y (by simp [hy])
   cases i with
   | zero =>
     have h : (l.length:Int)*(a-1) ≤ total l ∧ total l ≤ (l.length:Int)*a := by
       have e : ∀ x ∈ l, a-1 ≤ x ∧ x ≤ a := by
         intro x hx
         have := ha x hx
         have := H a (by simp) x (by simp [hx])
         omega
       clear ha H hh ih hs hi S
       induction l with
       | nil => simp [total]
       | cons b t g =>
         simp only [List.forall_mem_cons] at e
         have := g e.2
         simp only [List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul,total]
         omega
     simp [total,List.getD,Int.add_mul]
     omega
   | succ j =>
     have hj : j < l.length := by simp at hi; omega
     have := ih hh hs j hj
     have hm : l.getD j 0 ∈ l := by
       rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hj]
       exact List.getElem_mem _
     have h1 := ha _ hm
     have h2 := H a (by simp) _ (List.mem_cons_of_mem _ hm)
     change ((l.length+1:Nat):Int)*(l.getD j 0-1) + (↑(j+1:Nat):Int) < a+total l ∧
       a+total l ≤ ((l.length+1:Nat):Int)*l.getD j 0+(↑(j+1:Nat):Int)
     simp only [Int.natCast_succ,Int.add_mul,Int.one_mul]; omega

variable {l : Arms}
def slot (e : Site l) : Int := (e.d:Int)*l.length + e.i
theorem ix (e : Site l) : (e.i:Int) < l.length := by have := e.idx; omega
theorem position (H : narrow l) (S : l.Pairwise (· ≥ ·)) : Exact (@slot l) 0 (total l - 1) := by
 constructor
 · intro e
   have s := (sums H S _ e.idx).1
   rw [Int.mul_comm] at s
   have g := Int.mul_le_mul_of_nonneg_right (show (e.d:Int) ≤ l.getD e.i 0-1 by have := e.lim; omega)
     (show 0 ≤ (l.length:Int) by omega)
   have p := Int.mul_nonneg (show 0 ≤ (e.d:Int) by omega) (show 0 ≤ (l.length:Int) by omega)
   unfold slot; omega
 · intro a b eq
   have h := ix a
   have j := ix b
   unfold slot at eq
   have f (d t : Nat) (h : d < t) : (d:Int)*l.length + l.length ≤ (t:Int)*l.length := by
     have := Int.mul_le_mul_of_nonneg_right (show (d:Int)+1 ≤ t by omega)
        (show 0 ≤ (l.length:Int) by omega)
     simpa [Int.add_mul] using this
   have eqd : a.d = b.d := by
     by_cases t : a.d < b.d
     · have := f _ _ t; omega
     by_cases u : b.d < a.d
     · have := f _ _ u; omega
     omega
   rw [eqd] at eq
   have eqi : a.i = b.i := by omega
   cases a; cases b; simp_all
 · intro z hz hu
   have hlen : 0 < (l.length:Int) := by
     cases l <;> simp [total] at * <;> omega
   let i := z % l.length
   let d := z / l.length
   have he : d*l.length + i = z := by
     rw [Int.mul_comm]; exact Int.ediv_add_emod _ _
   have h0 : 0 ≤ i := Int.emod_nonneg _ (by omega)
   have hm : i < l.length := Int.emod_lt_of_pos _ hlen
   have hd : 0 ≤ d := Int.ediv_nonneg hz (by omega)
   have hi : i.toNat < l.length := by omega
   have dd : d < l.getD i.toNat 0 := by
     have s := (sums H S _ hi).2
     rw [Int.mul_comm] at s
     by_cases t : l.getD i.toNat 0 ≤ d
     · have := Int.mul_le_mul_of_nonneg_right t (show 0 ≤ (l.length:Int) by omega)
       omega
     omega
   refine ⟨⟨i.toNat,d.toNat,hi,by omega⟩,?_⟩
   simpa only [slot,Int.toNat_of_nonneg hd,Int.toNat_of_nonneg h0] using
     (show (d.toNat:Int)*l.length + (i.toNat:Int) = z by
       rw [Int.toNat_of_nonneg hd,Int.toNat_of_nonneg h0]; exact he)

def highlow (q j : Int) := if j%2=0 then q-j/2 else (j+1)/2
def edgeVal (q r j : Int) := if j < 2*r+1 then highlow q j else q-j+r
theorem zig (q : Int) : ∀ j, 0 ≤ j → j < q → 1 ≤ highlow q j ∧ highlow q j ≤ q := by
 intro j hj hq; unfold highlow; split <;> omega

theorem vertexExact (H : narrow l) (S : l.Pairwise (· ≥ ·)) :
 Exact (fun e : Site l => highlow (total l) (slot e)) 1 (total l) := by
 have p := position H S
 constructor
 · intro x; have := p.bound x; exact zig _ _ (by omega) (by omega)
 · intro x y e
   have := p.bound x
   have := p.bound y
   apply p.inj
   dsimp [highlow] at e
   repeat' split at e
   all_goals omega
 · intro z hz hu
   by_cases h : 2*z ≤ total l
   · obtain ⟨e,he⟩ := p.onto (2*z-1) (by omega) (by omega)
     exact ⟨e,by dsimp [highlow]; split <;> omega⟩
   · obtain ⟨e,he⟩ := p.onto (2*(total l-z)) (by omega) (by omega)
     exact ⟨e,by dsimp [highlow]; split <;> omega⟩

variable {r : Int}
theorem edgeExact (H : narrow l) (S : l.Pairwise (· ≥ ·)) (_hr : 0 ≤ r)
 (len : (l.length:Int) = 2*r+1) (qmin : 2*r+1 ≤ total l) :
 Exact (fun e : Site l => edgeVal (total l) r (slot e)) 1 (total l) := by
 have p := position H S
 constructor
 · intro x
   have := p.bound x
   dsimp [edgeVal,highlow]; split <;> try split
   all_goals omega
 · intro x y e
   have := p.bound x
   have := p.bound y
   apply p.inj
   dsimp [edgeVal,highlow] at e
   repeat' split at e
   all_goals omega
 · intro z hz hu
   by_cases h : z ≤ r
   · obtain ⟨e,he⟩ := p.onto (2*z-1) (by omega) (by omega)
     refine ⟨e,?_⟩
     dsimp [edgeVal,highlow]; repeat' split
     all_goals omega
   by_cases t : total l-r ≤ z
   · obtain ⟨e,he⟩ := p.onto (2*(total l-z)) (by omega) (by omega)
     refine ⟨e,?_⟩
     dsimp [edgeVal,highlow]; repeat' split
     all_goals omega
   obtain ⟨e,he⟩ := p.onto (total l+r-z) (by omega) (by omega)
   refine ⟨e,?_⟩
   dsimp [edgeVal]; split <;> omega

def f (e : Site l) := highlow (total l) (slot e)
theorem delta (H : narrow l) (S : l.Pairwise (· ≥ ·)) (len : (l.length:Int) = 2*r+1) :
 diff (withRoot (@f l)) parent some = fun e => edgeVal (total l) r (slot e) := by
 funext e
 have p := position H S
 have he := p.bound e
 have hd := ix e
 unfold diff parent
 split
 · rename_i h
   have hl : slot e < 2*r+1 := by simp [slot,h]; omega
   have hv := zig (total l) (slot e) he.1 (by omega)
   change dist 0 (highlow (total l) (slot e)) = _
   rw [edgeVal,if_pos hl]; unfold dist; split <;> omega
 · rename_i h
   let t : Site l := ⟨e.i,e.d-1,e.idx,by have := e.lim; omega⟩
   have ht := p.bound t
   have eq : slot t = slot e - (2*r+1) := by
     change ((e.d-1:Nat):Int)*l.length+e.i = _ 
     rw [Int.ofNat_sub (by omega : 1 ≤ e.d),Int.sub_mul]
     simp only [Int.natCast_one,Int.one_mul,slot]
     omega
   change dist (highlow (total l) (slot t)) (highlow (total l) (slot e)) = _
   rw [edgeVal,if_neg (by omega)]
   unfold highlow dist
   repeat' split
   all_goals omega

theorem build (H : narrow l) (S : l.Pairwise (· ≥ ·)) (P : Pos l) (hr : 0 ≤ r)
 (len : (l.length:Int) = 2*r+1) : HZ l := by
 have hq : (l.length:Int) ≤ total l := by
   clear S len H
   induction l with
   | nil => simp [total]
   | cons a l ih =>
     simp only [Pos,List.forall_mem_cons] at P
     have := ih P.2
     simp only [List.length_cons,Int.natCast_succ,total]; omega
 have hv := vertexExact H S
 refine ⟨_,_,_,_,_,withRoot (@f l),Shape.canonical _,?_,?_,rfl⟩
 · constructor
   · rintro (_|e)
     · change 0 ≤ (0:Int) ∧ _; simp [withRoot]; omega
     · exact ⟨Int.le_trans (by decide) (hv.bound e).1,(hv.bound e).2⟩
   · rintro (_|e) (_|x) h
     · rfl
     · change (0:Int) = highlow (total l) (slot x) at h
       have hx := hv.bound x; omega
     · change highlow (total l) (slot e) = 0 at h
       have hx := hv.bound e; omega
     · exact congrArg some (hv.inj h)
   · intro z h1 h2
     by_cases hz : z=0
     · exact ⟨none,hz.symm⟩
     obtain ⟨e,he'⟩ := hv.onto z (by omega) h2
     exact ⟨some e,he'⟩
 · rw [delta H S len]
   exact edgeExact H S hr len (by omega)

theorem oddWidth (H : narrow l) (P : Pos l) (hr : 0 ≤ r)
 (len : (l.length:Int) = 2*r+1) : HZ l := by
 let cmp := fun a b : Int => decide (a ≥ b)
 let m := l.mergeSort cmp
 have hp : m.Perm l := List.mergeSort_perm _ _
 have s : m.Pairwise (· ≥ ·) := by
   have h := List.sorted_mergeSort (le := cmp) (by simp [cmp]; intros; omega)
      (by simp [cmp]; intros; omega) l
   simpa [cmp,m] using h
 have hm : narrow m := fun a ha b hb => H a (hp.mem_iff.mp ha) b (hp.mem_iff.mp hb)
 obtain ⟨V,E,a,b,w,g,t,u,v,z⟩ := build hm s (fun _ ha => P _ (hp.mem_iff.mp ha)) hr
     (by rw [hp.length_eq]; exact len)
 exact ⟨_,_,_,_,_,_,t.perm hp,sumPerm hp ▸ u,sumPerm hp ▸ v,z⟩
#print axioms oddWidth
end Spider.Odd
