import Trace
import Half
namespace Spider.Pack
open Fusion
theorem extract {L : Arms} {X E : Type} {a b : E → X} {z : X}
 (g : Shape L a b z) (p : Pos L) (f : X → Int) (h : f z=0) : Trace L a b z f := by
 induction g with
 | canonical L => exact canon L p f h
 | @join A B X Y D F a b c d r _ _ i j =>
   obtain ⟨u,hu,vu,du⟩ := i (fun x hx => p x (List.mem_append_left _ hx)) (fun x => f (includeX r x)) h
   obtain ⟨v,hv,vv,dv⟩ := j (fun x hx => p x (List.mem_append_right _ hx)) (fun x => f (.inr x)) h
   refine ⟨u++v,by rw [List.map_append,hu,hv],?_,?_⟩
   · rintro (x|y)
     · have m := (vu (some x)).resolve_left (by simp)
       rw [List.flatMap_append]
       exact .inr (List.mem_append_left _ m)
     · rcases vv y with rfl|e
       · exact .inl rfl
       · rw [List.flatMap_append];exact .inr (List.mem_append_right _ e)
   · rintro (e|e) <;> rw [List.flatMap_append]
     · exact List.mem_append_left _ (du e)
     · exact List.mem_append_right _ (dv e)
 | @leaf A X E a b r _ ih =>
   obtain ⟨u,hu,vu,du⟩ := ih (fun x hx => p x (by simp [hx])) (fun x => f (some x)) h
   refine ⟨[f none]::u,by rw [List.map_cons,hu];rfl,?_,?_⟩
   · rintro (_|x)
     · exact .inr (.head _)
     · rcases vu x with rfl|e
       · exact .inl rfl
       · exact .inr (.tail _ e)
   · rintro (_|e)
     · change dist (f (some r)) (f none) ∈ dist 0 (f none) :: _
       rw [h];exact .head _
     · exact .tail _ (du e)
 | perm _ perm ih =>
   obtain ⟨u,hu,vu,du⟩ := ih (fun x hx => p x (perm.mem_iff.mp hx)) f h
   obtain ⟨t,ht,e⟩ := relist perm hu
   exact ⟨t,ht,fun x => (vu x).imp_right (e.flatMap_right id).mem_iff.mp,
     fun x => (e.flatMap_right (walk 0)).mem_iff.mp (du x)⟩

theorem toRows {L} (p : Pos L) (g : HZ L) : Labeled L := by
 obtain ⟨_,_,a,b,z,f,s,u,v,h⟩ := g
 obtain ⟨r,e,m,d⟩ := extract s p f h
 have q := rowsSheet r
 rw [e] at q
 have w := lengths q
 have n := u.bound z
 refine ⟨by omega,q.perm (cover (nodupI _ _) ?_ ?_) (cover (nodupI _ _) ?_ ?_)⟩
 · intro x hx
   rw [memI] at hx
   obtain ⟨y,rfl⟩ := u.onto x (by omega) (by omega)
   exact (m y).resolve_left (by intro a;subst y;omega)
 · simp only [I,List.length_map,List.length_range];omega
 · intro x hx
   rw [memI] at hx
   obtain ⟨y,rfl⟩ := v.onto x (by omega) (by omega)
   exact d y
 · simp only [I,List.length_map,List.length_range];omega

structure Three : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : ∀ a b c d : Int, 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → HZ [a,b,c,d]
 extend : ∀ {A T}, Alpha A → Pos T → Tail (cut A) (odds A) T → HZ (A++T)

def inputs (u : Three) : Inputs where
 shell := u.shell
 four := by
   intro a b c d ha hb hc hd
   apply toRows _ (u.four a b c d ha hb hc hd)
   simp [Pos,ha,hb,hc,hd]
 extend := u.extend

theorem graceful810 (u : Three) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := fromThree (inputs u) L n p

#print axioms toRows
#print axioms graceful810
end Spider.Pack
