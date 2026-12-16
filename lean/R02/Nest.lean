import Tile
namespace Spider.Pack
def Run (a : Int) (T : Arms) (Q : Int) (P R H : Bag) : Prop :=
 0 ≤ Q ∧ total T = Q+P.length ∧ ∃ D : Bag, Pack T (I a Q ++ P) D ∧
 (D ++ H).Perm (I 1 Q ++ R ++ P)

theorem startRun (a : Int) : Run a [] 0 [] [] [] :=
 ⟨by decide,rfl,[],empty,.refl _⟩

theorem step {a k m w d y : Int} {pre P R H T : Bag} (hw : 1 ≤ w)
 (hk : 0 ≤ k) (hu : k ≤ w) (hy : y=w+pre.length)
 (r : Outer [w+pre.length] (pre ++ (I a k ++ I (a+k+m) (w-k)))
 (pre ++ (d :: I (1+m) (w-1)))) (t : Run (a+k) T m P R H) :
 Run a (y::T) (w+m) (pre++P) (d::R) ((w+m)::H) := by
 subst y
 obtain ⟨hm,ht,D,g,e⟩ := t
 refine ⟨by omega,by rw [total,List.length_append];omega,_,reorder (join r g) ?_ (.refl _),?_⟩
 · have eq : I a (w+m) = I a k ++ I (a+k) m ++ I (a+k+m) (w-k) := by
     rw [← sumI a hk hm,Int.add_assoc a k m,← sumI a (show 0≤k+m by omega) (show 0≤w-k by omega),
         show k+m+(w-k)=w+m by omega]
   rw [eq]
   apply List.perm_iff_count.mpr;intro z
   simp only [List.count_append];omega
 · have eq : I 1 (w+m) = I 1 m ++ I (1+m) (w-1) ++ [w+m] := by
     have b := topI 1 (show 0≤m+(w-1) by omega)
     rw [sumI 1 hm (show 0≤w-1 by omega),show m+(w-1)+1=w+m by omega,
       show 1+(m+(w-1))=w+m by omega] at b
     exact b
   rw [eq]
   apply List.perm_iff_count.mpr;intro z
   have b := List.perm_iff_count.mp e z
   simp only [List.count_append,List.count_cons,List.count_nil] at b ⊢
   omega

theorem endRun {A T : Arms} {Q : Int} {P R H : Bag} (ha : Alpha A)
 (r : Run (cut A+1) T Q P R H) (e : R.Perm H)
 (p : P.Perm (I (total A+Q+1) P.length)) : HZ (A++T) := by
 obtain ⟨hq,ht,D,g,u⟩ := r
 refine close ha hq (by omega : 0 ≤ (P.length:Int)) ht (reorder g (p.append_left _) ?_)
 apply List.perm_iff_count.mpr;intro z
 have b := List.perm_iff_count.mp u z
 have c := List.perm_iff_count.mp e z
 have f := List.perm_iff_count.mp p z
 simp only [List.count_append] at b ⊢
 omega
end Spider.Pack
