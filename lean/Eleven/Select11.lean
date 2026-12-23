import Eleven.Hit
import Eleven.Far

namespace Spider.Pack.Selection
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-- Integer arithmetic only. The last alternative is handled by adding legs of equal length. -/
def success (a b c d e f g h i : Int) : Prop :=
  fixed (cut [a,b,c]) (total [a,b,c]) d e f g h i ∨
  extra a b c d e f g h i ∨
  (a/2+b/2+c/2 = 3*(c/2) ∧ c = 2*(c/2) ∧ f = c ∧ g < 2*c)

def region (a b c d _e _f g _h i : Int) : Prop :=
  let H := a/2+b/2+c/2
  let S := H+d/2
  11 ≤ d ∧ d ≤ H ∧ H < g ∧ g ≤ S ∧ i ≤ 2*S ∧ 14 ≤ H

theorem hit {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 21 ≤ g)
    (r : region a b c d e f g h i)
    (ok : success a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  unfold region at r
  dsimp only at r
  rcases ok with q|q|q
  · have ha := AlphaSupply.alphaBase.three a b c (by omega) (by omega)
      (by omega) (by unfold Nine.exceptional; omega)
    exact fixedHit ha (j:=j) (k:=k) (by omega) q
  · exact extraHit p (by omega) q
  · obtain ⟨ua,ub,ud,ue,uf,hg⟩ := Spider11.Arith.repeated a b c d e f g (by omega) q
    have z := equalTail (single g (by omega)) (offset allPaths) (x:=c) 5 (by sm)
    have hz : HZ [g,c,c,c,c,c,c] := z
    rw [ua,ub,ud,ue,uf]
    exact (Spider.attach (fourShell AlphaSupply.alphaBase h i j k
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)

theorem middle {a b c d e f g : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧
        8 ≤ a/2+b/2+c/2 ∧ a/2+b/2+c/2 < d ∧ 14 ≤ d ∧ g ≤ a/2+b/2+c/2+d/2) :
    HZ [a,b,c,d,e,f,g] := by
  have abc := AlphaSupply.alphaBase.three a b c (by omega) (by omega) (by omega)
    (by unfold Nine.exceptional; omega)
  rcases Bridge.four (cut [a,b,c]) (odds [a,b,c]) f e g d (by sm) with
      (q|q)|(q|q)|q|q|q
  all_goals refine (extend abc ?_ (Tail.four q (by omega))).perm (by shuffle) <;> positive


#print axioms hit
#print axioms middle
end Spider.Pack.Selection
