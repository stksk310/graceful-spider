import Odd
import Finite
import Route
namespace Spider
open Cert Cover E Test
theorem HZ.perm {A B : Arms} (h : HZ A) (p : A.Perm B) : HZ B := by
 obtain ⟨V,E,a,b,r,f,g,u,v,z⟩ := h
 exact ⟨_,_,_,_,_,_,g.perm p,sumPerm p ▸ u,sumPerm p ▸ v,z⟩

theorem partition24 (l : Arms) (h : ∀ a ∈ l, a = 2 ∨ a = 4) :
 ∃ i j, i+j = l.length ∧ (List.replicate i (2:Int) ++ List.replicate j (4:Int)).Perm l := by
 induction l with
 | nil => exact ⟨0,0,rfl,.refl _⟩
 | cons a t ih =>
   rw [List.forall_mem_cons] at h
   obtain ⟨i,j,hij,hp⟩ := ih h.2
   rcases h.1 with rfl|rfl
   · exact ⟨i+1,j,by simp; omega,hp.cons 2⟩
   · exact ⟨i,j+1,by simp; omega,List.perm_middle.trans (hp.cons 4)⟩

theorem hz24 {l : Arms} (hl : l.length = 9) (h : ∀ a ∈ l, a = 2 ∨ a = 4) : HZ l := by
 obtain ⟨i,j,t,p⟩ := partition24 l h
 apply HZ.perm _ p
 have hj : j = 9-i := by omega
 subst j
 rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 by omega) with
   rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
 · exact bin0
 · exact bin1
 · exact bin2
 · exact bin3
 · exact bin4
 · exact bin5
 · exact bin6
 · exact bin7
 · exact bin8
 · exact bin9

theorem hz4 (x : Int) (hx : 2 ≤ x ∧ x ≤ 6) : HZ (x :: List.replicate 8 4) := by
 rcases (show x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 by omega) with rfl|rfl|rfl|rfl|rfl
 · exact once2
 · exact once3
 · exact once4
 · exact once5
 · exact once6

theorem nineCases (y : X) (s : Nat) (h : Short 9 (ninePart y s)) (t : (nineT s).holds y) :
 HZ (ninePart y s) := by
 let w := spanE s 9
 have e : ninePart y s = w.map (E.val y) := rfl
 have allOk {l : List E} {f : E → Test} (g : (allT (l.map f)).holds y) :
     ∀ a ∈ l, (f a).holds y := by
   induction l with
   | nil => simp
   | cons x l ih =>
     change (f x).holds y ∧ (allT (l.map f)).holds y at g
     exact List.forall_mem_cons.mpr ⟨g.1,ih g.2⟩
 have head : 2 ≤ y s ∧ y s ≤ 12 := h.2 _ (by simp [ninePart])
 have rep (v : Int) (hq : (allT (w.tail.map fun a => eqT a (c v))).holds y) :
     ninePart y s = y s :: List.replicate 8 v := by
   have he : w.tail.map (E.val y) = List.replicate w.tail.length v := by
     apply List.map_eq_replicate_iff.mpr
     intro a ha
     have q := allOk hq a ha
     change a.val y ≤ v ∧ v ≤ a.val y at q
     exact Int.le_antisymm q.1 q.2
   exact congrArg (List.cons (y s)) he
 unfold nineT at t
 simp only [someT,List.foldr,Test.holds,no,E.val] at t
 rcases t with g|g|⟨g,u⟩|⟨g,u⟩|g
 · have b (x) (hx : x ∈ ninePart y s) : 2 ≤ x ∧ x ≤ 3 := by
     refine ⟨(h.2 _ hx).1,?_⟩
     rw [e] at hx
     obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
     exact allOk g a ha
   refine Odd.oddWidth ?_ (fun x hx => Int.le_trans (by decide) (b x hx).1) (r:=4) (by decide) (by rw [h.1]; decide)
   intro a ha d hd
   have := b a ha
   have := b d hd
   omega
 · apply hz24 h.1
   intro a ha
   rw [e] at ha
   obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
   have q := allOk g x hx
   change (x.val y ≤ 2 ∧ 2 ≤ x.val y) ∨ (x.val y ≤ 4 ∧ 4 ≤ x.val y) at q
   omega
 · rw [rep 4 g]; exact hz4 _ ⟨head.1,u⟩
 · change y s ≤ 6 ∧ 6 ≤ y s at u
   rw [rep 2 g,show y s = 6 by omega]
   exact big
 · omega
#print axioms nineCases
end Spider
