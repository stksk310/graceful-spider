import Eleven.Plan
import Eleven.Split
import Eleven.Hub
import Eleven.Three

namespace Spider.Pack.Selection
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000

/-- Carries the four-leg supply and the long-leg extension over to a five-leg supply on integer lists. -/
theorem longFive {a b c d w : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ 13 ≤ d ∧ 21 ≤ w ∧
        2*(a/2+b/2+c/2+d/2) < w) : Alpha [w,a,b,c,d] := by
  have h : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]) := by
    rw [AlphaSupply.armS_four]
    exact AlphaSupply.a4 _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)
  have eq : AlphaSupply.armS [w,a,b,c,d] =
      Ariadne.appendLengths ![w.toNat] (AlphaSupply.armS [a,b,c,d]) := by
    funext i
    match i with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => rfl
    | ⟨4, _⟩ => rfl
  apply AlphaSupply.alpha_of_hasAlphaHubZero _ (by simp; omega)
  rw [eq]
  have hc := AlphaSupply.kappa_armS [a,b,c,d] (by simp; omega)
  simp only [cut] at hc
  apply LongArm.large h
  · omega
  · change 4*4+1 < w.toNat
    omega

theorem addPair {A : Arms} (ha : Alpha A) {x y : Int}
    (h : 0 ≤ odds A ∧ odds A < cut A ∧ cut A < x ∧ x ≤ y ∧
         4*odds A-3 ≤ x ∧ (2*cut A < x ∨ y ≤ 2*cut A+1)) : HZ (A ++ [x,y]) := by
  apply extend ha (by positive) ∘ Tail.pair
  by_cases hh : 2*cut A < x
  · exact Two.high _ _ _ _ (by omega)
  exact Two.medium _ _ _ _ (by omega)

theorem farHit {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 13 ≤ d ∧ 21 ≤ g)
    (hr : Spider11.Arith.Far (a/2+b/2+c/2+d/2) (a/2+b/2+c/2)
      (d/2+e/2+f/2+g/2) (e/2+f/2+g/2+h/2) h i j k) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  unfold Spider11.Arith.Far Spider11.Arith.extend Spider11.Arith.Two at hr
  have efgh := AlphaSupply.alphaBase.four e f g h (by omega) (by omega) (by omega) (by omega) (by omega)
  rcases hr with r|r|r|r
  · have hz := addPair (longFive (w:=i) (a:=a) (b:=b) (c:=c) (d:=d) (by omega))
      (x:=j) (y:=k) (by sm)
    exact (Spider.attach efgh hz).perm (by shuffle)
  · have hz := addPair (AlphaSupply.alphaBase.four a b c d (by omega) (by omega)
      (by omega) (by omega) (by omega)) (x:=i) (y:=j) (by sm)
    have ha : Alpha [k,e,f,g,h] := longFive (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)
  · have hz := addPair efgh (x:=j) (y:=k) (by sm)
    have ha : Alpha [i,a,b,c,d] := longFive (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)
  · have hz := addPair (AlphaSupply.alphaBase.four d e f g (by omega) (by omega)
      (by omega) (by omega) (by omega)) (x:=i) (y:=j) (by sm)
    have ha : Alpha [k,a,b,c,h] := longFive (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)

theorem beyondHit {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 13 ≤ d ∧ 21 ≤ g)
    (hr : 2*(a/2+b/2+c/2+d/2) < h) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have ha : Alpha [h,a,b,c,d] := longFive (by omega)
  rcases Two.select (cut [h,a,b,c,d]) (odds [h,a,b,c,d]) i j k (by sm) with q|q
  · have hz := extend ha (T:=[i,j]) (by positive) (Tail.pair q)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f g k
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
  · have hz := extend ha (T:=[j,k]) (by positive) (Tail.pair q)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f g i
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)

#print axioms longFive
#print axioms farHit
#print axioms beyondHit
end Spider.Pack.Selection
