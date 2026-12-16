import Std

namespace Nine

-- Three-arm exceptions in nondecreasing order, excluding the unit case.
def exceptional (a b c : Int) : Prop :=
  (a = 2 ∧ b = 2 ∧ (c = 2 ∨ c = 3 ∨ c = 4 ∨ c = 6)) ∨
  (a = 2 ∧ b = 3 ∧ c = 3) ∨ (a = 2 ∧ b = 4 ∧ c = 4) ∨
  (a = 3 ∧ b = 3 ∧ c = 3) ∨ (a = 3 ∧ b = 4 ∧ c = 4) ∨
  (a = 4 ∧ b = 4 ∧ (c = 4 ∨ c = 5 ∨ c = 6))

theorem exception_bound (a b c : Int) (he : exceptional a b c)
    (hh : 7 ≤ a/2 + b/2 + c/2) : a = 4 ∧ b = 4 ∧ c = 6 := by
  unfold exceptional at he
  omega

-- a ≤ b ≤ c ≤ d ≤ e ≤ f ≤ g ≤ h ≤ m, and f ≥ 13.
-- The hypotheses remove the ratio-six and one-path cases.
theorem nested_or_equal (a b c f g h m : Int)
    (hab : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ f)
    (hfg : 13 ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ m)
    (ht : 2*c < m) (hs : m ≤ a/2 + b/2 + c/2 + f/2) :
    let k := a/2 + b/2 + c/2
    let p := m-k-1
    let t := m+f/2-k-1
    (¬ exceptional a b c ∧ 0 ≤ p ∧ 2*p < f ∧ f ≠ 4*p+1 ∧
      0 ≤ t ∧ t < m ∧ t = f+m-(k+1+(f+1)/2)) ∨
    (f = g ∧ g = h ∧ h = m ∧ 2 < b ∧ a/2+b/2 < m) := by
  dsimp
  by_cases he : exceptional a b c
  · have ex := exception_bound a b c he (by omega)
    right
    omega
  · by_cases hr : f = 4*(m-(a/2+b/2+c/2)-1)+1
    · right
      omega
    · left
      exact ⟨he, by omega, by omega, hr, by omega, by omega, by omega⟩

#print axioms exception_bound
#print axioms nested_or_equal
end Nine

namespace Nine
theorem close_band (a b c d e f g h m : Int)
    (h0 : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧
      f ≤ g ∧ g ≤ h ∧ h ≤ m ∧ 13 ≤ f ∧ m ≤ 2*c) :
    let s := c/2+d/2
    (3 ≤ c ∧ 1 ≤ s ∧ s < f ∧ m ≤ 2*s+2) ∨
    (c = d ∧ d = e ∧ e = f ∧ 13 ≤ c ∧
      ((a = c ∧ b = c) ∨ (a < c ∧ a/2+c/2 < c))) := by
  dsimp
  omega
#print axioms close_band
end Nine
