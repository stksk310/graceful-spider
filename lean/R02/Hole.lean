import Bag
namespace Spider.Pack
open Fusion
theorem mapEnum {X} {f : X → Int} {L : Bag} (p : Enum f L) (g : Int → Int) :
 Enum (g ∘ f) (L.map g) := by
 obtain ⟨xs,h,u⟩ := p
 exact ⟨xs,h,by rw [← List.map_map];exact u.map _⟩

theorem openAlpha {A} (h : Alpha A) (Q : Int) (hq : 0 ≤ Q) :
 Outer A (I 1 (cut A) ++ I (1+cut A+Q) (total A-cut A)) (I (1+Q) (total A)) := by
 obtain ⟨X,E,a,b,f,g,hs,hn,u,v,w⟩ := h
 let shift := fun x => if x ≤ cut A then x else x+Q
 refine ⟨X,E,a,b,shift ∘ f,g,?_,?_⟩
 · have m := mapEnum (toEnum (a:=1) (n:=total A) u (by omega)) shift
   have t : I 1 (total A) = I 1 (cut A) ++ I (1+cut A) (total A-cut A) := by
     simpa only [show cut A+(total A-cut A) = total A by omega] using sumI 1 hs (show 0 ≤ total A-cut A by omega)
   rw [t,List.map_append,mapI (b:=1) (by intros; unfold shift; split <;> omega),
       mapI (a:=1+cut A) (b:=1+cut A+Q) (by intros; unfold shift; split <;> omega)] at m
   exact m
 · have tr (z : Option X) : withRoot (shift ∘ f) z = shift (withRoot f z) := by
     cases z with
     | none => exact (if_pos hs).symm
     | some _ => rfl
   have e : diff (withRoot (shift ∘ f)) a b =
       (fun z => z+Q) ∘ diff (withRoot f) a b := by
     funext i
     have := w i
     unfold crosses at this
     simp only [diff,tr,Function.comp_apply,dist,shift]
     repeat' split
     all_goals omega
   rw [e]
   have m := mapEnum (toEnum (a:=1) (n:=total A) v (by omega)) (fun z => z+Q)
   rw [mapI (b:=1+Q) (by intros;omega)] at m
   exact m

-- Q is the number of edges remaining after the first edges are reserved.
theorem close {A T : Arms} {Q t : Int} (alpha : Alpha A) (hq : 0 ≤ Q) (ht : 0 ≤ t)
 (e : total T = Q+t)
 (p : Pack T (I (cut A+1) Q ++ I (total A+Q+1) t) (I 1 Q ++ I (total A+Q+1) t)) :
 HZ (A++T) := by
 have s : 0 ≤ cut A ∧ cut A ≤ total A := by
   obtain ⟨_,_,_,_,_,_,i,j,_⟩ := alpha;exact ⟨i,j⟩
 apply finish _ (by rw [sumApp,e];omega)
 apply reorder (join (openAlpha alpha Q hq) p)
 · have h : I 1 (total (A++T)) =
       I 1 (cut A) ++ I (cut A+1) Q ++ I (1+cut A+Q) (total A-cut A) ++ I (total A+Q+1) t := by
     rw [sumApp,e,show total A+(Q+t) = ((cut A+Q)+(total A-cut A))+t by omega,
       sumI _ (by omega : 0 ≤ cut A+Q+(total A-cut A)) ht,
       sumI _ (by omega : 0 ≤ cut A+Q) (by omega : 0 ≤ total A-cut A),
       sumI _ s.1 hq]
     rw [show 1+(cut A+Q+(total A-cut A))=total A+Q+1 by omega,
       show 1+(cut A+Q)=1+cut A+Q by omega,Int.add_comm 1 (cut A)]
   rw [h]
   apply List.perm_iff_count.mpr;intro z;simp only [List.count_append];omega
 · have h : I 1 (total (A++T)) = I 1 Q ++ I (1+Q) (total A) ++ I (total A+Q+1) t := by
     rw [sumApp,e,show total A+(Q+t)=Q+total A+t by omega,sumI _ (by omega : 0 ≤ Q+total A) ht,
       sumI _ hq (by omega : 0 ≤ total A),show 1+(Q+total A) = total A+Q+1 by omega]
   rw [h]
   apply List.perm_iff_count.mpr;intro z;simp only [List.count_append];omega
end Spider.Pack
