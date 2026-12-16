import Graph
namespace Spider.Cert
open Fusion
abbrev Point := Nat × Nat
abbrev Rows := List (List Int)
def points (l : Arms) : List Point :=
 (List.range l.length).flatMap (fun i => (List.range (l.getD i 0).toNat).map fun j => (i,j))
def pt {l} (e : Site l) : Point := (e.i,e.d)
def readV (rows : Rows) (t : Point) := (rows.getD t.1 []).getD t.2 0
def readD (rows : Rows) (t : Point) :=
 dist (if t.2 = 0 then 0 else readV rows (t.1,t.2-1)) (readV rows t)
def interval (q : Int) := (List.range q.toNat).map fun (i : Nat) => (i:Int)+1
def check (l : Arms) (r : Rows) :=
 ((points l).map (readV r)).isPerm (interval (total l)) &&
 ((points l).map (readD r)).isPerm (interval (total l)) && decide (0 ≤ total l)

theorem inject {f : Point → Int} {d : List Point} (h : (d.map f).Nodup)
 {a b} (ha : a ∈ d) (hb : b ∈ d) (e : f a = f b) : a = b := by
 induction d with
 | nil => simp at ha
 | cons x l ih =>
   rw [List.map_cons,List.nodup_cons] at h
   rcases List.mem_cons.mp ha with rfl|xa <;> rcases List.mem_cons.mp hb with rfl|xb
   · rfl
   · exact False.elim (h.1 (List.mem_map.mpr ⟨_,xb,e.symm⟩))
   · exact False.elim (h.1 (List.mem_map.mpr ⟨_,xa,e⟩))
   · exact ih h.2 xa xb

theorem nodupInt (q : Int) : (interval q).Nodup := by
 unfold interval
 generalize q.toNat = n
 have aux (d : List Nat) (h : d.Nodup) : (d.map fun (i : Nat) => (i:Int)+1).Nodup := by
   induction d with
   | nil => exact List.nodup_nil
   | cons x l ih =>
     rw [List.nodup_cons] at h
     rw [List.map_cons,List.nodup_cons]
     refine ⟨?_,ih h.2⟩
     intro z
     obtain ⟨i,hi,t⟩ := List.mem_map.mp z
     exact h.1 ((show i = x by omega) ▸ hi)
 exact aux _ List.nodup_range

theorem ptMem {l} (e : Site l) : pt e ∈ points l := by
 exact List.mem_flatMap.mpr ⟨_,List.mem_range.mpr e.idx,
   List.mem_map.mpr ⟨e.d,List.mem_range.mpr (by have := e.lim; omega),rfl⟩⟩
theorem full {l : Arms} {f : Point → Int} (p : ((points l).map f).Perm (interval (total l))) :
 Exact (fun e : Site l => f (pt e)) 1 (total l) := by
 constructor
 · intro e
   obtain ⟨i,h,g⟩ := List.mem_map.mp (p.mem_iff.mp (List.mem_map.mpr ⟨_,ptMem e,rfl⟩))
   have := List.mem_range.mp h
   omega
 · intro a b h
   have t := inject (p.symm.nodup (nodupInt _)) (ptMem a) (ptMem b) h
   cases a; cases b; simp [pt] at t; simp [t.1,t.2]
 · intro z hz hu
   have h : z ∈ interval (total l) :=
     List.mem_map.mpr ⟨(z-1).toNat,List.mem_range.mpr (by omega),by omega⟩
   obtain ⟨p,hp,eq⟩ := List.mem_map.mp (p.mem_iff.mpr h)
   obtain ⟨i,hi,hp⟩ := List.mem_flatMap.mp hp
   obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hp
   have := List.mem_range.mp hj
   exact ⟨⟨i,j,List.mem_range.mp hi,by omega⟩,eq⟩

theorem certify (l : Arms) (r : Rows) (ok : check l r = true) : HZ l := by
 simp only [check,Bool.and_eq_true,List.isPerm_iff,decide_eq_true_eq] at ok
 have u := full ok.1.1
 have v := full ok.1.2
 let f : Site l → Int := fun e => readV r (pt e)
 refine ⟨_,_,_,_,_,withRoot f,.canonical _,?_,?_,rfl⟩
 · constructor
   · rintro (_|e)
     · exact ⟨Int.le_refl _,ok.2⟩
     · exact ⟨Int.le_trans (by decide) (u.bound e).1,(u.bound e).2⟩
   · rintro (_|a) (_|b) h
     · rfl
     · change 0 = readV r (pt b) at h
       have := u.bound b; omega
     · change readV r (pt a) = 0 at h
       have := u.bound a; omega
     · exact congrArg some (u.inj h)
   · intro z hz hu
     by_cases e : z=0
     · exact ⟨none,e.symm⟩
     obtain ⟨i,hi⟩ := u.onto z (by omega) hu
     exact ⟨some i,hi⟩
 · have eq : diff (withRoot f) parent some = fun e => readD r (pt e) := by
     funext e
     simp only [diff,parent,readD,pt]
     split <;> rfl
   rw [eq]; exact v
end Spider.Cert
