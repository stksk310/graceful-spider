import Std
namespace Band

def ok (w p : Int) : Prop := 0 ≤ p ∧ 2*p < w ∧ w ≠ 4*p + 1

-- J(x,y,z) uses the low, high and terminal paths, in this order.
def J (s x y z : Int) : Prop :=
  ok x (z-s-1) ∧ ok y (s-x/2) ∧
  0 ≤ (y+1)/2 + z-s-1-(x+1)/2 ∧ (y+1)/2 + z-s-1-(x+1)/2 < z

def R (s x y z : Int) : Prop :=
  ok x s ∧ ok y (z-s-x/2-1) ∧
  0 ≤ y/2 + z-s-x/2-1 ∧ y/2 + z-s-x/2-1 < z

-- For an ordered strong triple the only possible obstructions are resonances.
theorem fail (s x y z : Int) (ha : s ≥ 1 ∧ s < z ∧ z ≤ x ∧ x ≤ y ∧
    x ≤ 2*s+1 ∧ y ≤ 2*s+2) (h : ¬ J s x y z) :
    x = 4*(z-s-1)+1 ∨ y = 4*(s-x/2)+1 := by
  unfold J ok at h
  omega

set_option maxHeartbeats 1500000 in
theorem select (s u v w z : Int)
    (ha : s ≥ 1 ∧ s < u ∧ u ≤ v ∧ v ≤ w ∧ w ≤ z ∧ z ≤ 2*s+2) :
    u = w ∨ v = z ∨ R s w u z ∨ J s v w u ∨ J s v z u ∨
      J s w z u ∨ J s w z v ∨ J s u v w := by
  by_cases hw : w = 2*s+2
  · right; right; left
    unfold R ok
    omega
  have h1 := fail s v w u (by omega)
  have h2 := fail s v z u (by omega)
  have h3 := fail s w z u (by omega)
  have h4 := fail s w z v (by omega)
  have h5 : ¬ J s u v w →
      (u = 4*(w-s-1)+1 ∨ v = 4*(s-u/2)+1 ∨ 2*(w-s-1) ≥ u) := by
    unfold J ok
    omega
  by_cases b : J s v w u
  · exact Or.inr (Or.inr (Or.inr (Or.inl b)))
  by_cases c : J s v z u
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c))))
  by_cases d : J s w z u
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl d)))))
  by_cases e : J s w z v
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl e))))))
  by_cases f : J s u v w
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr f))))))
  have q1 := h1 b
  have q2 := h2 c
  have q3 := h3 d
  have q4 := h4 e
  have q5 := h5 f
  suffices u = w ∨ v = z by
    rcases this with hu | hv
    · exact .inl hu
    · exact .inr (.inl hv)
  omega

#print axioms select
end Band
