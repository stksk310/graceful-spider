import Std
/- The arithmetic content of the large 11-arm proof, after supplying abcd.
   Each disjunct describes the bounds for a construction in LARGE_JA.md.
   We do not assume that every four-arm list supplies an alpha labeling. -/
namespace Spider11.Arith

def Two (s o x y : Int) : Prop :=
  o < s ∧ s < x ∧ x ≤ y ∧ 4*o-3 ≤ x ∧ (2*s < x ∨ y ≤ 2*s+1)

def extend (s o w : Int) : Prop := o < s ∧ 2*s < w

/-- Four alternatives when the third-largest arm exceeds both 2S and Q. -/
def Far (S H Q R h i j k : Int) : Prop :=
  (extend S 4 i ∧ Two (S+i/2) 5 j k) ∨
  (extend R 4 k ∧ Two S 4 i j) ∨
  (extend S 4 i ∧ Two R 4 j k) ∨
  (extend (H+h/2) 4 k ∧ Two Q 4 i j)

theorem far (S H Q R h i j k : Int)
    (a : 21 ≤ h ∧ h ≤ i ∧ i ≤ j ∧ j ≤ k)
    (b : 11 ≤ S ∧ 3 ≤ H ∧ H ≤ S ∧ S ≤ Q ∧ Q ≤ R ∧ R ≤ 2*Q)
    (c : 2*S < i ∧ Q < i) :
    Far S H Q R h i j k := by
  unfold Far extend Two
  by_cases u : 2*(S+i/2) < j ∨ k ≤ 2*(S+i/2)+1
  · left
    omega
  right
  by_cases v : 2*R < k
  · left
    omega
  right
  by_cases w : R < j
  · left
    omega
  right
  omega

def Main (H d e f g h i j k : Int) : Prop :=
  let S := H+d/2
  let Q := d/2+e/2+f/2+g/2
  let R := e/2+f/2+g/2+h/2
  (S < g ∧ h ≤ 2*S ∧ i ≤ 2*h ∧ 4*4+2 ≤ g) ∨
  Far S H Q R h i j k ∨
  (8 ≤ H ∧ H < d ∧ 4*3+2 ≤ d ∧ g ≤ S) ∨
  (11 ≤ d ∧ d ≤ H ∧ H < g ∧ g ≤ S ∧ i ≤ 2*S ∧ 14 ≤ H)

theorem split (H d e f g h i j k : Int)
    (p : 3 ≤ H ∧ H ≤ 3*(d/2) ∧ H < g ∧ 21 ≤ g ∧ h ≤ 2*(H+d/2))
    (q : 2 ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ i ≤ j ∧ j ≤ k) :
    Main H d e f g h i j k := by
  unfold Main
  dsimp only
  by_cases u : H+d/2 < g ∧ i ≤ 2*h
  · left
    omega
  right
  by_cases v : H+d/2 < g ∨ 2*(H+d/2) < i
  · left
    apply far <;> omega
  right
  by_cases w : H < d
  · left
    omega
  right
  omega

#print axioms split
end Spider11.Arith

namespace Spider11.Arith

/-- Every pair, triple, and quadruple among these nine arms satisfies
    A2, A3 and the cut-14 criterion for A4, respectively. -/
theorem supply_bounds (a b c d g : Int)
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ a/2+b/2+c/2)
    (u : 21 ≤ g ∧ g ≤ a/2+b/2+c/2+d/2) :
    3 ≤ b ∧ 7 ≤ c ∧ 14 ≤ a/2+b/2+c/2+d/2 := by
  omega

/-- Only two statistics of a,b are required to evaluate any row used here. -/
theorem aggregate (a b c d : Int)
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d) :
    let H := a/2+b/2+c/2
    let o := a+b+c-2*H
    0 ≤ o ∧ o ≤ 3 ∧ H ≤ 3*(d/2) ∧ 2*H+o ≤ 3*d ∧
    H ≤ 3*(c/2) ∧ 2*H+o ≤ 3*c ∧ 2+c/2 ≤ H ∧
    0 ≤ o-c+2*(c/2) ∧ o-c+2*(c/2) ≤ 2 := by
  dsimp
  omega

/-- The single exception in the aggregate proof has six equal arms. -/
theorem repeated (a b c d e f g : Int)
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g)
    (r : a/2+b/2+c/2 = 3*(c/2) ∧ c = 2*(c/2) ∧ f = c ∧ g < 2*c) :
    a = c ∧ b = c ∧ d = c ∧ e = c ∧ f = c ∧ g/2 < c := by
  omega

#print axioms supply_bounds
#print axioms aggregate
#print axioms repeated
end Spider11.Arith
