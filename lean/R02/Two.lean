import Std

namespace Two

-- s = low cut of a hub-zero alpha prefix. o = number of odd arms.
def Alt (w p : Int) : Prop := 0 ≤ p ∧ 2*p < w ∧ w ≠ 4*p+1
def Last (w p : Int) : Prop := 0 ≤ p ∧ p < w

-- Two paths consume x then y. The sign of the first path determines
-- how many positions on the low side it consumes.
def Low (s x y : Int) : Prop :=
  Alt x (y-s-1) ∧ Last y (x+y-s-1-(x+1)/2)
def High (s x y : Int) : Prop :=
  Alt x s ∧ Last y (y-s-1-x/2)

-- Split off one edge of the x arm. Its endpoint after opening the gap is
-- P=2s+o+1+Q, Q=x-1+y. All coordinates here are absolute.
def FixLow (s o x y : Int) : Prop :=
  let Q := x-1+y
  let P := 2*s+o+1+Q
  Alt (x-1) (s+Q-(P-y)) ∧ Last y (Q-s-1-(x-1)/2)
def FixHigh (s o x y : Int) : Prop :=
  let Q := x-1+y
  let P := 2*s+o+1+Q
  Alt (x-1) (P-Q-s-1) ∧ Last y (y-s-1-x/2)

def Pair (s o u v : Int) : Prop :=
  (s < u ∧ u = v) ∨ Low s v u ∨ FixLow s o v u ∨ High s u v ∨ FixHigh s o u v

theorem medium (s o u v : Int)
    (h : 0 ≤ o ∧ o < s ∧ 4*o-3 ≤ u ∧ s < u ∧ u ≤ v ∧ v ≤ 2*s+1) :
    Pair s o u v := by
  unfold Pair
  by_cases he : u = v
  · exact .inl ⟨by omega, he⟩
  by_cases hr : v = 4*(u-s-1)+1
  · right; right; left
    unfold FixLow Alt Last
    dsimp
    omega
  · right; left
    unfold Low Alt Last
    omega

theorem high (s o u v : Int)
    (h : 0 ≤ o ∧ o < s ∧ 2*s+1 ≤ u ∧ u ≤ v) :
    Pair s o u v := by
  unfold Pair
  right; right; right
  by_cases hr : u = 4*s+1
  · right
    unfold FixHigh Alt Last
    dsimp
    omega
  · left
    unfold High Alt Last
    omega

theorem select (s o h i j : Int)
    (h0 : 0 ≤ o ∧ o < s ∧ 4*o-3 ≤ h ∧ s < h ∧ h ≤ i ∧ i ≤ j) :
    Pair s o h i ∨ Pair s o i j := by
  by_cases hi : i ≤ 2*s+1
  · exact .inl (medium s o h i (by omega))
  · exact .inr (high s o i j (by omega))

#print axioms medium
#print axioms high
#print axioms select
end Two
