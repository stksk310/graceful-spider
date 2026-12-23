import Eleven.Long11
import Eleven.DenseFive
import Eleven.DenseSeven

namespace Spider.Pack.Selection
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

theorem dense {a b c d e f g : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧
        21 ≤ g ∧ g ≤ a/2+b/2+c/2) : HZ [a,b,c,d,e,f,g] := by
  by_cases less : a/2+b/2 < c
  · have ab := AlphaSupply.alphaBase.two a b (by omega) (by omega) (by omega)
    have hz := DenseFive.attach ab (t:=c) (x:=d) (y:=e) (z:=f) (w:=g)
      (by sm) (by sm) (by omega) (by sm)
    exact hz.perm (by shuffle)
  · have aa : a = c := by omega
    have bb : b = c := by omega
    have cc : c = 2*(c/2) := by omega
    have hz := DenseSeven.sevenAll (c/2) d e f g (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega)
    rw [← cc] at hz
    rw [aa,bb]
    exact hz

/-- The fourth leg is at least 13 and the seventh at least 21. All branches outside the
    selection region are unconditional; inside it only integer arithmetic at the given
    point is required. -/
theorem reduce11 {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 13 ≤ d ∧ 21 ≤ g)
    (cover : region a b c d e f g h i → success a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have shell := fourShell AlphaSupply.alphaBase h i j k (by omega) (by omega)
    (by omega) (by omega)
  by_cases small : g ≤ a/2+b/2+c/2
  · have hz : HZ [a,b,c,d,e,f,g] := dense (by omega)
    exact (Spider.attach shell hz).perm (by shuffle)
  exact long11 p (by omega) cover

#print axioms hit
#print axioms dense
#print axioms middle
#print axioms reduce11
end Spider.Pack.Selection
