import Eleven.RowSpec
import AlphaSupply.Complete

/- Even boundary of the five-row attachment. The proof below uses an
optional one-vertex prefix to keep the local arithmetic small. The stronger
prefix-free theorem for arbitrary bases is proved by exact_even.py. -/

namespace Spider.Pack.DenseSeven

set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

private def rows (u v w x y : Int) : List RowSpec :=
  [⟨u, 1, y, none⟩, ⟨v, -1, u+(v+(w+(x+y))), none⟩,
   ⟨w, 1, x+y, none⟩, ⟨x, -1, v+(w+(x+y)), none⟩, ⟨y, 0, w+(x+y), none⟩]

private def fits (s u v w x y : Int) :=
  RowSpec.guards (s+1) (rows u v w x y)

private theorem attach {A : Arms} (ha : Alpha A) {u v w x y : Int}
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hw : 1 ≤ w) (hx : 1 ≤ x) (hy : 1 ≤ y)
    (h : fits (cut A) u v w x y) : HZ (A ++ [u,v,w,x,y]) := by
  have z := RowSpec.finishAll allPaths (rows u v w x y) ha
    (by simp [rows,RowSpec.fits]; omega) h
    (by simp [rows,RowSpec.depths,RowSpec.gap,total]; shuffle)
    (by exact .refl [])
  simpa [rows,RowSpec.size,RowSpec.pre] using z


private def repair (s d e f g : Int) (third : Bool) : List RowSpec :=
  let w := if third then g-1 else g
  let x := if third then d else d-1
  let q := s+(e+(w+(x+f)))
  let top := 2*s+q+1
  [⟨s, 1, f, none⟩, ⟨e, -1, q, none⟩,
   ⟨w, if third then -1 else 1, x+f, if third then some top else none⟩,
   ⟨x, if third then -1 else 1, e+(w+(x+f)), if third then none else some top⟩,
   ⟨f, 0, w+(x+f), none⟩]

private theorem fixRows {A : Arms} (ha : Alpha A) (t d e f g : Int)
    (cutA : cut A = 2*t) (totalA : total A = 4*t) (ht : 1 ≤ t)
    (hd : 2*t ≤ d) (he : d ≤ e) (hf : e ≤ f) (hg : f ≤ g)
    (hm : g ≤ 3*t) (hp : 2*t < f) (hx : e ≠ 2*t)
    (hc : g = 4*(d+f-3*t-1-e/2)+1) : HZ (A ++ [2*t,e,g,d,f]) := by
  suffices aux : ∃ b, RowSpec.guards (2*t+1) (repair (2*t) d e f g b) by
    obtain ⟨b,h⟩ := aux
    have z := RowSpec.finishAll allPaths (repair (2*t) d e f g b) ha
      (by cases b <;> simp [repair,RowSpec.fits] <;> omega)
      (by rw [cutA]; exact h)
      (by cases b <;> simp [repair,RowSpec.depths,RowSpec.gap,total] <;> shuffle)
      (by cases b <;> simp [repair,RowSpec.pre,RowSpec.gap,I,totalA,total] <;> omega)
    cases b <;> simpa [repair,RowSpec.size,RowSpec.pre] using z
  by_cases p : d = 2*(d/2)
  · refine ⟨true, ?_⟩
    simp [repair,RowSpec.guards,RowSpec.first,RowSpec.gap,total,Guard,K,Rank.D]
    repeat' apply And.intro
    all_goals grind only
  · refine ⟨false, ?_⟩
    have pp : d = 2*(d/2)+1 := by omega
    simp [repair,RowSpec.guards,RowSpec.first,RowSpec.gap,total,Guard,K,Rank.D]
    repeat' apply And.intro
    all_goals grind only

private theorem choose (t d e f g : Int) (ht : 1 ≤ t) (hd : 2*t ≤ d)
    (he : d ≤ e) (hf : e ≤ f) (hg : f ≤ g) (hm : g ≤ 3*t)
    (hp : 2*t < f) (ok : e ≠ 2*t → g ≠ 4*(d+f-3*t-1-e/2)+1) :
    fits (2*t) (2*t) e g d f ∨ fits (2*t) d f e (2*t) g ∨
    fits (2*t) f d (2*t) g e := by
  by_cases ha : e = 2*t
  · right; left
    simp [fits,rows,RowSpec.guards,RowSpec.first,RowSpec.gap,total,Guard,K,Rank.D]
    repeat' apply And.intro
    all_goals grind (splits := 100) only
  by_cases hb : d = 4*(3*t-(e+1)/2-g/2)+1
  · right; right
    simp [fits,rows,RowSpec.guards,RowSpec.first,RowSpec.gap,total,Guard,K,Rank.D]
    repeat' apply And.intro
    all_goals grind (splits := 100) only
  have hc := ok ha
  left
  simp [fits,rows,RowSpec.guards,RowSpec.first,RowSpec.gap,total,Guard,K,Rank.D]
  repeat' apply And.intro
  all_goals grind (splits := 100) only

/-- The boundary case when the shortest new length equals the even cut and all base lengths are even. -/
theorem addFive {A : Arms} (ha : Alpha A) (t d e f g : Int)
    (cutA : cut A = 2*t) (totalA : total A = 4*t) (ht : 1 ≤ t) (hd : 2*t ≤ d)
    (he : d ≤ e) (hf : e ≤ f) (hg : f ≤ g) (hm : g ≤ 3*t)
    (hp : 2*t < f) :
    HZ (A ++ [2*t,d,e,f,g]) := by
  by_cases hbad : e ≠ 2*t ∧ g = 4*(d+f-3*t-1-e/2)+1
  · exact (fixRows ha t d e f g cutA totalA ht hd he hf hg hm hp hbad.1 hbad.2).perm
      (.append_left _ (by shuffle))
  have h := choose t d e f g ht hd he hf hg hm hp (fun z z' => hbad ⟨z,z'⟩)
  have h0 : 1 ≤ 2*t := by omega
  have h1 : 1 ≤ d := by omega
  have h2 : 1 ≤ e := by omega
  have h3 : 1 ≤ f := by omega
  have h4 : 1 ≤ g := by omega
  rcases h with h|h|h
  · exact (attach ha h0 h2 h4 h1 h3 (by rw [cutA]; exact h)).perm
      (.append_left _ (by shuffle))
  · exact (attach ha h1 h3 h2 h0 h4 (by rw [cutA]; exact h)).perm
      (.append_left _ (by shuffle))
  · exact (attach ha h3 h1 h0 h4 h2 (by rw [cutA]; exact h)).perm
      (.append_left _ (by shuffle))

theorem seven (b : AlphaBase) (t d e f g : Int) (ht : 2 ≤ t)
    (hd : 2*t ≤ d) (he : d ≤ e) (hf : e ≤ f) (hg : f ≤ g) (hm : g ≤ 3*t) :
    HZ [2*t,2*t,2*t,d,e,f,g] := by
  by_cases hp : 2*t < f
  · exact addFive (b.two (2*t) (2*t) (by omega) (by omega) (by omega))
      t d e f g (by simp [cut];omega) (by simp [total];omega) (by omega) hd he hf hg hm hp
  · have p := equalTail (single g (by omega)) (offset allPaths) (x:=2*t) 5
      (by simp [cut];omega)
    rw [show d=2*t by omega,show e=2*t by omega,show f=2*t by omega]
    apply p.perm
    change [g,2*t,2*t,2*t,2*t,2*t,2*t].Perm _
    shuffle

theorem sevenAll (t d e f g : Int) (ht : 2 ≤ t)
    (hd : 2*t ≤ d) (he : d ≤ e) (hf : e ≤ f) (hg : f ≤ g) (hm : g ≤ 3*t) :
    HZ [2*t,2*t,2*t,d,e,f,g] :=
  seven AlphaSupply.alphaBase t d e f g ht hd he hf hg hm

#print axioms sevenAll
#print axioms addFive
#print axioms seven
end Spider.Pack.DenseSeven
