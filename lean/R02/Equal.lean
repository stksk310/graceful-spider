import Graph
namespace Spider.Equal
open Fusion
abbrev Cell := Int × Int
def inside (k m : Int) (p : Cell) := 0 ≤ p.1 ∧ p.1 < k ∧ 1 ≤ p.2 ∧ p.2 ≤ m
def code (m : Int) (p : Cell) := p.1 * m + p.2

theorem ranges {k m : Int} (hm : 1 ≤ m) (p : Cell) (hp : inside k m p) :
 1 ≤ code m p ∧ code m p ≤ k*m := by
 unfold inside at hp
 have h := Int.mul_le_mul_of_nonneg_right hp.1 (show 0 ≤ m by omega)
 have g := Int.mul_le_mul_of_nonneg_right (show p.1 + 1 ≤ k by omega) (show 0 ≤ m by omega)
 rw [Int.add_mul,Int.one_mul] at g
 rw [Int.zero_mul] at h
 unfold code; omega

theorem separate {k m : Int} (hm : 1 ≤ m) {p q : Cell} (hp : inside k m p) (hq : inside k m q)
 (hlt : p.1 < q.1) : code m p < code m q := by
 have h := Int.mul_le_mul_of_nonneg_right (show p.1+1 ≤ q.1 by omega) (show 0 ≤ m by omega)
 rw [Int.add_mul,Int.one_mul] at h
 unfold code; unfold inside at *; omega

theorem unique {k m : Int} (hm : 1 ≤ m) {p q : Cell} (hp : inside k m p) (hq : inside k m q)
 (e : code m p = code m q) : p = q := by
 have h := separate hm hp hq
 have g := separate hm hq hp
 have u : p.1 = q.1 := by omega
 unfold code at e
 rw [u] at e
 exact Prod.ext u (by omega)

theorem decode {k m z : Int} (hm : 1 ≤ m) (hz : 1 ≤ z ∧ z ≤ k*m) :
 ∃ p, inside k m p ∧ code m p = z := by
 let i := (z-1)/m
 let r := (z-1)%m+1
 have e : i*m+r = z := by
   have a := Int.ediv_add_emod (z-1) m
   rw [Int.mul_comm] at a
   unfold i r; omega
 have hr : 1 ≤ r ∧ r ≤ m := by
   have := Int.emod_nonneg (z-1) (show m ≠ 0 by omega)
   have := Int.emod_lt_of_pos (z-1) (show 0 < m by omega)
   unfold r; omega
 refine ⟨(i,r),⟨?_,?_,hr⟩,e⟩
 · change 0 ≤ i
   by_cases t : i ≤ -1
   · have := Int.mul_le_mul_of_nonneg_right t (show 0 ≤ m by omega)
     rw [Int.neg_one_mul] at this; omega
   · omega
 · change i < k
   by_cases t : k ≤ i
   · have := Int.mul_le_mul_of_nonneg_right t (show 0 ≤ m by omega)
     omega
   · omega

def ok (k m i d : Int) := 0 ≤ i ∧ i < k ∧ 0 ≤ d ∧ d < m
def cell (edge : Bool) (k m i d : Int) : Cell :=
 if edge then
   if d = 0 then (i,m)
   else if k ≤ i+i+1 then (i+i+1-k,m-d) else (k-i-i-2,d)
 else if d%2 = 0 then (i,m-d/2) else (k-1-i,(d+1)/2)
theorem bound {k m i d} (b : Bool) (h : ok k m i d) : inside k m (cell b k m i d) := by
 unfold ok at h
 cases b <;> simp [cell,inside] <;> (repeat' split) <;> simp <;> omega
theorem inj {k m i d j e} (b : Bool) (h : ok k m i d) (g : ok k m j e)
 (a : cell b k m i d = cell b k m j e) : i=j ∧ d=e := by
 unfold ok at h g
 cases b <;> simp [cell] at a <;> (repeat' split at a) <;> simp at a <;> omega
theorem onto {k m} (b : Bool) (p : Cell) (h : inside k m p) :
 ∃ i d, ok k m i d ∧ cell b k m i d = p := by
 obtain ⟨u,r⟩ := p
 simp [inside] at h
 cases b
 · by_cases w : 2*r ≤ m
   · refine ⟨k-1-u,2*r-1,by unfold ok; omega,?_⟩
     simp [cell] <;> (repeat' split) <;> try simp
     all_goals omega
   · refine ⟨u,2*(m-r),by unfold ok; omega,?_⟩
     simp [cell] <;> (repeat' split) <;> try simp
     all_goals omega
 · by_cases v : r=m
   · exact ⟨u,0,by unfold ok; omega,by simp [cell,v]⟩
   by_cases w : (u+k)%2 = 0
   · refine ⟨(k-u-2)/2,r,by unfold ok; omega,?_⟩
     simp [cell]; (repeat' split) <;> simp <;> omega
   · refine ⟨(u+k-1)/2,m-r,by unfold ok; omega,?_⟩
     simp [cell]; (repeat' split) <;> simp <;> omega

def vertex (k m i d : Int) := code m (cell false k m i d)
theorem step {k m i d : Int} (h : ok k m i d) (hd : 0 < d) :
 dist (vertex k m i (d-1)) (vertex k m i d) = code m (cell true k m i d) := by
 have h0 : 0 ≤ m := by unfold ok at h; omega
 have hi : d ≠ 0 := by omega
 have hb : if k ≤ i+i+1 then k*m ≤ i*m+i*m+m else i*m+i*m+m+m ≤ k*m := by
   split
   · have t := Int.mul_le_mul_of_nonneg_right (show k ≤ i+i+1 by omega) h0
     simpa only [Int.add_mul,Int.one_mul] using t
   · have t := Int.mul_le_mul_of_nonneg_right (show i+i+1+1 ≤ k by omega) h0
     simpa only [Int.add_mul,Int.one_mul] using t
 unfold ok at h
 have tm : (2:Int)*m = m+m := by omega
 by_cases e : d%2=0
 · have p : (d-1)%2 ≠ 0 := by omega
   simp [vertex,cell,code,hi,p,e,dist,Int.sub_mul,Int.add_mul,tm]
   split at hb <;> (repeat' split) <;> simp only [Int.sub_mul,Int.add_mul,Int.one_mul,tm] <;> omega
 · have p : (d-1)%2 = 0 := by omega
   simp [vertex,cell,code,hi,p,e,dist,Int.sub_mul,Int.add_mul,tm]
   split at hb <;> (repeat' split) <;> simp only [Int.sub_mul,Int.add_mul,Int.one_mul,tm] <;> omega
abbrev family (k : Nat) (m : Int) := List.replicate k m
theorem size (k : Nat) (m : Int) : total (family k m) = (k:Int)*m := by
 induction k with
 | zero => simp [family,total]
 | succ k ih =>
   change total (m :: family k m) = _
   simp only [total,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]
   omega

variable {k : Nat} {m : Int}
theorem get (i : Nat) (hi : i < k) : (family k m).getD i 0 = m := by
 have h : i < (family k m).length := by simpa [family] using hi
 rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h]
 exact List.getElem_replicate h

theorem validSite (e : Site (family k m)) : ok k m e.i e.d := by
 have h := e.idx
 simp only [family,List.length_replicate] at h
 have u := e.lim
 rw [get _ h] at u
 unfold ok; omega

def lab (b : Bool) (e : Site (family k m)) := code m (cell b k m e.i e.d)

theorem exactLab (hm : 1 ≤ m) (b : Bool) :
    Exact (@lab k m b) 1 (total (family k m)) := by
 rw [size]
 constructor
 · intro e
   exact ranges hm _ (bound b (validSite e))
 · intro e f he
   have i := validSite e
   have j := validSite f
   have a := inj b i j (unique hm (bound b i) (bound b j) he)
   have h1 : e.i = f.i := by omega
   have h2 : e.d = f.d := by omega
   cases e; cases f; simp_all
 · intro z h1 h2
   obtain ⟨p,hp,hz⟩ := decode hm ⟨h1,h2⟩
   obtain ⟨i,d,hd,he⟩ := onto b p hp
   unfold ok at hd
   have hi : i.toNat < k := by omega
   let e : Site (family k m) := ⟨i.toNat,d.toNat,by simpa [family] using hi,by rw [get _ hi]; omega⟩
   refine ⟨e,?_⟩
   change code m (cell b k m (i.toNat : Int) (d.toNat : Int)) = z
   rw [Int.toNat_of_nonneg hd.1,Int.toNat_of_nonneg hd.2.2.1,he,hz]

theorem edge (hm : 1 ≤ m) :
 diff (withRoot (@lab k m false)) parent some = lab true := by
 funext e
 have h := validSite e
 unfold diff parent
 split
 · rename_i hz
   have v := (exactLab (k:=k) hm false).bound e
   have hpos := v.1
   change dist 0 (lab false e) = lab true e
   rw [show dist 0 (lab false e) = lab false e by unfold dist; split <;> omega]
   simp [lab,cell,hz]
 · rename_i hz
   change dist (vertex k m e.i ((e.d-1:Nat):Int)) (vertex k m e.i e.d) = _
   rw [Int.ofNat_sub (by omega : 1 ≤ e.d)]
   exact step h (by omega)

theorem equalHZ (k : Nat) (m : Int) (hm : 1 ≤ m) : HZ (List.replicate k m) := by
 let A := family k m
 have hv := exactLab (k:=k) hm false
 have he := exactLab (k:=k) hm true
 have hn : 0 ≤ total A := by
   rw [show A = family k m from rfl,size]
   exact Int.mul_nonneg (by omega) (by omega)
 refine ⟨_,_,_,_,_,withRoot (@lab k m false),Shape.canonical _,?_,?_,rfl⟩
 · constructor
   · rintro (_|e)
     · exact ⟨Int.le_refl _,hn⟩
     · exact ⟨Int.le_trans (by decide) (hv.bound e).1,(hv.bound e).2⟩
   · rintro (_|e) (_|f) h
     · rfl
     · change 0 = lab false f at h
       have := hv.bound f; omega
     · change lab false e = 0 at h
       have := hv.bound e; omega
     · exact congrArg some (hv.inj h)
   · intro z h1 h2
     by_cases hz : z=0
     · exact ⟨none,hz.symm⟩
     obtain ⟨e,he'⟩ := hv.onto z (by omega) h2
     exact ⟨some e,he'⟩
 · rw [edge hm]
   exact he

#print axioms equalHZ
end Spider.Equal
