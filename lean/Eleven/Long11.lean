import Eleven.Select11

namespace Spider.Pack.Selection
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

theorem long11 {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 13 ≤ d ∧ 21 ≤ g)
    (large : a/2+b/2+c/2 < g)
    (cover : region a b c d e f g h i → success a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have shell := fourShell AlphaSupply.alphaBase h i j k (by omega) (by omega)
    (by omega) (by omega)
  by_cases far : 2*(a/2+b/2+c/2+d/2) < h
  · exact beyondHit p far
  have s := Spider11.Arith.split (a/2+b/2+c/2) d e f g h i j k (by omega) (by omega)
  unfold Spider11.Arith.Main at s
  dsimp only at s
  rcases s with t|t|t|t
  · have ha := AlphaSupply.alphaBase.four a b c d (by omega) (by omega)
      (by omega) (by omega) (by omega)
    have hz := Three.attach ha (x:=g) (y:=h) (z:=i)
      (by sm) (by sm) (by sm) (by sm) (by sm)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f j k
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
  · exact farHit p t
  · have hz : HZ [a,b,c,d,e,f,g] := middle (by omega)
    exact (Spider.attach shell hz).perm (by shuffle)
  · exact hit (by omega) t (cover t)

#print axioms long11
end Spider.Pack.Selection
