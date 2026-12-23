import Eleven.Rows
namespace Spider.Pack.Selection
set_option maxHeartbeats 20000000
set_option maxRecDepth 10000
set_option linter.unusedVariables false

def fixed (s t d e f g h i : Int) : Prop :=
  row1 s t g f e h ∨
  row2 s t e f d g ∨
  row3 s t h e f g ∨
  row1 s t i f h g ∨
  row4 s t f h i g ∨
  row5 s t d h e g ∨
  row1 s t d g e f ∨
  row1 s t h f i g ∨
  row6 s t f g e h ∨
  row1 s t h e f g ∨
  row1 s t f g e h ∨
  row7 s t h f i g ∨
  row1 s t g e d h ∨
  row2 s t d h e g ∨
  row2 s t e h d g ∨
  row6 s t g f e h ∨
  row8 s t d h i g ∨
  row9 s t e h i g ∨
  row8 s t h f i g ∨
  row5 s t h e d g ∨
  row6 s t h e f g ∨
  row1 s t h g f i ∨
  row3 s t h g f i ∨
  row5 s t e f d g ∨
  row3 s t f i g h ∨
  row10 s t d h i g ∨
  row4 s t d h i g ∨
  row3 s t h f i g ∨
  row8 s t e h i g ∨
  row4 s t e h i g ∨
  row11 s t d h i g ∨
  row12 s t i f h g ∨
  row13 s t h f i g

def extra (a b c d e f g h i : Int) : Prop :=
  row14 (cut [a,b]) (total [a,b]) c g e i d ∨
  row15 (cut [a,b]) (total [a,b]) e d g f c ∨
  row16 (cut [a,b,c,f]) (total [a,b,c,f]) h g i ∨
  row17 (cut [a,b]) (total [a,b]) g h e i f ∨
  row18 (cut [a,b]) (total [a,b]) f h e i g ∨
  row15 (cut [a,b]) (total [a,b]) g c e f d ∨
  row19 (cut [a,b,c]) (total [a,b,c]) h f i g ∨
  row14 (cut [a,b]) (total [a,b]) c d g i f ∨
  row14 (cut [a,b]) (total [a,b]) c d g i e ∨
  row20 (cut [a,b,d,e]) (total [a,b,d,e]) h f i ∨
  row14 (cut [a,b]) (total [a,b]) c g f i e ∨
  row15 (cut [a,b]) (total [a,b]) f c g e d ∨
  row21 (cut [a,b]) (total [a,b]) f c g d e ∨
  row22 (cut [a,b]) (total [a,b]) f c g e d ∨
  row20 (cut [a,b,c,e]) (total [a,b,c,e]) h f i ∨
  row20 (cut [a,b,c,d]) (total [a,b,c,d]) h e i ∨
  row23 (cut [a,b,e,f]) (total [a,b,e,f]) h g i ∨
  row22 (cut [a,b]) (total [a,b]) f d g e c ∨
  row20 (cut [a,b,d,f]) (total [a,b,d,f]) h g i ∨
  row24 (cut [a,b]) (total [a,b]) e c g f d ∨
  row23 (cut [a,b,c,d]) (total [a,b,c,d]) i g h ∨
  row20 (cut [a,b,c,g]) (total [a,b,c,g]) h f i ∨
  row22 (cut [a,b]) (total [a,b]) e c g f d ∨
  row20 (cut [a,b,d,e]) (total [a,b,d,e]) i g h ∨
  row15 (cut [a,b]) (total [a,b]) d e g c f ∨
  row25 (cut [a,b]) (total [a,b]) g h c i f

/-- The first 33 routes work over a supply base with any number of legs. -/
theorem fixedHit {A : Arms} (ha : Alpha A) {d e f g h i j k : Int}
    (p : 2 ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 13 ≤ k)
    (ok : fixed (cut A) (total A) d e f g h i) :
    Low (A ++ [d,e,f,g,h,i,j,k]) := by
  rcases ok with ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run1 ha g f e h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=h) (v:=i) (j:=j) (k:=k) (run2 ha e f d g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run3 ha h e f g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run1 ha i f h g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run4 ha f h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=f) (v:=i) (j:=j) (k:=k) (run5 ha d h e g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=h) (v:=i) (j:=j) (k:=k) (run1 ha d g e f (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run1 ha h f i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run6 ha f g e h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run1 ha h e f g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run1 ha f g e h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run7 ha h f i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=f) (v:=i) (j:=j) (k:=k) (run1 ha g e d h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=f) (v:=i) (j:=j) (k:=k) (run2 ha d h e g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=f) (v:=i) (j:=j) (k:=k) (run2 ha e h d g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run6 ha g f e h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=e) (v:=f) (j:=j) (k:=k) (run8 ha d h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=f) (j:=j) (k:=k) (run9 ha e h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run8 ha h f i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=f) (v:=i) (j:=j) (k:=k) (run5 ha h e d g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=i) (j:=j) (k:=k) (run6 ha h e f g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run1 ha h g f i (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run3 ha h g f i (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=h) (v:=i) (j:=j) (k:=k) (run5 ha e f d g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run3 ha f i g h (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=e) (v:=f) (j:=j) (k:=k) (run10 ha d h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=e) (v:=f) (j:=j) (k:=k) (run4 ha d h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run3 ha h f i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=f) (j:=j) (k:=k) (run8 ha e h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=f) (j:=j) (k:=k) (run4 ha e h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=e) (v:=f) (j:=j) (k:=k) (run11 ha d h i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run12 ha i f h g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)
  · exact finish (u:=d) (v:=e) (j:=j) (k:=k) (run13 ha h f i g (by omega) ok)
      (by omega) (by omega) (by omega) (by omega) (by shuffle)

theorem extraHit {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
         h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 21 ≤ g)
    (small : d ≤ a/2+b/2+c/2 ∧ g ≤ a/2+b/2+c/2+d/2)
    (ok : extra a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have hab : Alpha [a,b] := AlphaSupply.alphaBase.two _ _ (by omega) (by omega) (by omega)
  have habc : Alpha [a,b,c] := AlphaSupply.alphaBase.three _ _ _ (by omega) (by omega)
    (by omega) (by unfold Nine.exceptional; omega)
  have habcf : Alpha [a,b,c,f] := quad (by omega)
  have habde : Alpha [a,b,d,e] := quad (by omega)
  have habce : Alpha [a,b,c,e] := quad (by omega)
  have habcd : Alpha [a,b,c,d] := quad (by omega)
  have habef : Alpha [a,b,e,f] := quad (by omega)
  have habdf : Alpha [a,b,d,f] := quad (by omega)
  have habcg : Alpha [a,b,c,g] := quad (by omega)
  rcases ok with ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok|ok
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase f h j k
      (by omega) (by omega) (by omega) (by omega)) (run14 hab c g e i d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run15 hab e d g f c (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d e j k
      (by omega) (by omega) (by omega) (by omega)) (run16 habcf h g i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c d j k
      (by omega) (by omega) (by omega) (by omega)) (run17 hab g h e i f (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c d j k
      (by omega) (by omega) (by omega) (by omega)) (run18 hab f h e i g (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run15 hab g c e f d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d e j k
      (by omega) (by omega) (by omega) (by omega)) (run19 habc h f i g (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase e h j k
      (by omega) (by omega) (by omega) (by omega)) (run14 hab c d g i f (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase f h j k
      (by omega) (by omega) (by omega) (by omega)) (run14 hab c d g i e (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c g j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habde h f i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d h j k
      (by omega) (by omega) (by omega) (by omega)) (run14 hab c g f i e (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run15 hab f c g e d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run21 hab f c g d e (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run22 hab f c g e d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d g j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habce h f i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase f g j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habcd h e i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c d j k
      (by omega) (by omega) (by omega) (by omega)) (run23 habef h g i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run22 hab f d g e c (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c e j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habdf h g i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run24 hab e c g f d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase e f j k
      (by omega) (by omega) (by omega) (by omega)) (run23 habcd i g h (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d e j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habcg h f i (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run22 hab e c g f d (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase c f j k
      (by omega) (by omega) (by omega) (by omega)) (run20 habde i g h (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) (run15 hab d e g c f (by omega) ok)).perm (by shuffle)
  · exact (Spider.attach (fourShell AlphaSupply.alphaBase d e j k
      (by omega) (by omega) (by omega) (by omega)) (run25 hab g h c i f (by omega) ok)).perm (by shuffle)

#print axioms fixedHit
#print axioms extraHit
end Spider.Pack.Selection
