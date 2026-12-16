import Row
namespace Spider.Pack
open Fusion
def shift (a k m x : Int) := if x < k then a+x else a+x+m
theorem shiftWalk {a k m p : Int} {l : Bag} (hm : 0 ≤ m) (h : m=0 ∨ Cross k p l) :
 walk (shift a k m p) (l.map (shift a k m)) = (walk p l).map (·+m) := by
 induction l generalizing p with
 | nil => rfl
 | cons x xs ih =>
   simp only [Cross,crosses] at h
   rw [List.map_cons,walk,walk,List.map_cons,ih (p:=x) (h.imp_right And.right)]
   congr 1
   unfold dist shift
   repeat' first | omega | split

def Link (pre : Bag) (v d : Int) := (pre=[] ∧ v=d) ∨ ∃ b, pre=[b] ∧ 0≤b ∧ b-v=d
theorem tile {a k m p w d : Int} {pre : Bag} (hw : 1 ≤ w) (hm : 0 ≤ m)
 (hk : 0 ≤ k) (hu : k ≤ w) (hd : 0 ≤ d)
 (h : Path w p k ∨ (m=0 ∧ Path w p (-1))) (t : Link pre (shift a k m p) d) :
 Outer [w+pre.length] (pre ++ (I a k ++ I (a+k+m) (w-k)))
 (pre ++ (d :: I (1+m) (w-1))) := by
 obtain ⟨l,hv,he,hc⟩ : ∃ l : Bag, (p::l).Perm (I 0 w) ∧
     (walk p l).Perm (I 1 (w-1)) ∧ (m=0 ∨ Cross k p l) := by
   rcases h with ⟨l,v,e,c⟩|⟨r,l,v,e,_⟩
   · exact ⟨l,v,e,.inr (c.resolve_left (by omega))⟩
   · exact ⟨l,v,e,.inl r⟩
 refine rowAs (l:=pre ++ (p::l).map (shift a k m)) ?_ ?_ ?_
 · apply List.Perm.append_left
   apply (hv.map _).trans
   have eq : I 0 w = I 0 k ++ I (0+k) (w-k) := by
     simpa only [show k+(w-k)=w by omega] using sumI 0 hk (show 0≤w-k by omega)
   rw [eq,List.map_append,mapI (b:=a) (by intros;unfold shift;split <;> omega),
     mapI (b:=a+k+m) (by intros;unfold shift;split <;> omega)]
 · have r := he.map (·+m)
   rw [mapI (b:=1+m) (by intros;omega)] at r
   rcases t with ⟨rfl,e⟩|⟨b,rfl,hb,e⟩
   · simp only [List.nil_append,List.map_cons,walk,shiftWalk hm hc]
     rw [show dist 0 (shift a k m p)=d by unfold dist;split <;> omega]
     exact .cons _ r
   · simp only [List.cons_append,List.nil_append,List.map_cons,walk,shiftWalk hm hc]
     rw [show dist 0 b=b by unfold dist;split <;> omega,
         show dist b (shift a k m p)=d by unfold dist;split <;> omega]
     exact .cons _ (.cons _ r)
 · have g := hv.length_eq
   simp [I] at g
   simp only [List.length_append,List.length_map,List.length_cons];omega
end Spider.Pack
