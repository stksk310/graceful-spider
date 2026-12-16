import Std

/- Principles used by the printed case proof. These theorems are independent
of the paper tables. They do not import or certify a particular finite tree. -/
namespace Rank
variable {n : Nat}
abbrev Vec (n : Nat) := Fin n → Int
structure Box (n : Nat) where
  low : Vec n
  high : Vec n

def Ordered (x : Vec n) := ∀ i j : Fin n, i ≤ j → x i ≤ x j
def Has (B : Box n) (x : Vec n) := ∀ i, B.low i ≤ x i ∧ x i ≤ B.high i
def left (B : Box n) (k : Fin n) (c : Int) : Box n :=
  ⟨B.low, fun i => if i ≤ k then min (B.high i) c else B.high i⟩
def right (B : Box n) (k : Fin n) (c : Int) : Box n :=
  ⟨fun i => if k ≤ i then max (B.low i) (c+1) else B.low i, B.high⟩

theorem left_iff (B : Box n) (x : Vec n) (k : Fin n) (c : Int) (h : Ordered x) :
    Has (left B k c) x ↔ Has B x ∧ x k ≤ c := by
  constructor
  · intro g
    have key := g k
    simp [left] at key
    refine ⟨?_,by omega⟩
    intro i
    have p := g i
    by_cases r : i ≤ k <;> simp [left,r] at p <;> omega
  · rintro ⟨g,hk⟩ i
    have p := g i
    by_cases r : i ≤ k
    · have := h i k r
      simp [left,r]; omega
    · simpa [left,r] using p

theorem right_iff (B : Box n) (x : Vec n) (k : Fin n) (c : Int) (h : Ordered x) :
    Has (right B k c) x ↔ Has B x ∧ c < x k := by
  constructor
  · intro g
    have key := g k
    simp [right] at key
    refine ⟨?_,by omega⟩
    intro i
    have p := g i
    by_cases r : k ≤ i <;> simp [right,r] at p <;> omega
  · rintro ⟨g,hk⟩ i
    have p := g i
    by_cases r : k ≤ i
    · have := h k i r
      simp [right,r]; omega
    · simpa [right,r] using p

inductive Proof (P : Vec n → Prop) : Box n → Prop where
  | leaf (B : Box n) (ok : ∀ x, Has B x → P x) : Proof P B
  | split (B : Box n) (k : Fin n) (c : Int)
      (a : Proof P (left B k c)) (b : Proof P (right B k c)) : Proof P B

theorem sound {P : Vec n → Prop} {B : Box n} (p : Proof P B)
    (x : Vec n) (h : Ordered x) (hx : Has B x) : P x := by
  induction p with
  | leaf B ok => exact ok x hx
  | split B k c _ _ l r =>
    by_cases t : x k ≤ c
    · exact l ((left_iff B x k c h).mpr ⟨hx,t⟩)
    · exact r ((right_iff B x k c h).mpr ⟨hx,by omega⟩)

def D (w p : Int) := 0 ≤ 2*p ∧ 2*p < w ∧ (p=0 ∨ w ≠ 4*p+1)
def safe (m a b t l u : Int) := m < a ∨ b < m ∨ t < l ∨ u < t

theorem direct (w z a b l u : Int)
    (h : 1 ≤ a ∧ a ≤ w ∧ w ≤ b ∧ b ≤ 12 ∧ 0 ≤ l ∧ l ≤ z ∧ z ≤ u ∧ 2*u < a)
    (f : safe 5 a b 1 l u) (g : safe 9 a b 2 l u) : D w z := by
  unfold safe at f g
  unfold D
  omega

theorem reflected (w z a b l u : Int)
    (h : 1 ≤ a ∧ a ≤ w ∧ w ≤ b ∧ b ≤ 12 ∧ b/2 ≤ l ∧ l ≤ z ∧ z ≤ u ∧ u < a)
    (f : safe 5 a b 3 l u) (g : safe 9 a b 6 l u) : D w (w-1-z) := by
  unfold safe at f g
  unfold D
  omega

theorem terminal (w z a l u : Int)
    (h : a ≤ w ∧ 0 ≤ l ∧ l ≤ z ∧ z ≤ u ∧ u < a) :
    (0 ≤ z ∧ z < w) ∧ (0 ≤ w-1-z ∧ w-1-z < w) := by omega

-- Stability of signed sums under interval addition.
theorem accumulate (a b l u z y : Int) (h : a ≤ z ∧ z ≤ b) (k : l ≤ y ∧ y ≤ u) :
    (a+l ≤ z+y ∧ z+y ≤ b+u) ∧ (a-u ≤ z-y ∧ z-y ≤ b-l) ∧
    (a/2 ≤ z/2 ∧ z/2 ≤ b/2) ∧ ((a+1)/2 ≤ (z+1)/2 ∧ (z+1)/2 ≤ (b+1)/2) := by
  omega

-- No fixed cap on the arm lengths. l,u are *exact* inclusive z bounds.
def avoids (a b l u : Int) (r : Int) : Prop :=
  ∀ t : Int, 1 ≤ t → a ≤ 4*t+1 → 4*t+1 ≤ b → l ≤ r*t → r*t ≤ u → False

def separated (a b l u r : Int) : Prop :=
  min ((b-1)/4) (u/r) < max (max 1 ((a+2)/4)) ((l+r-1)/r)

theorem hole_iff (a b l u r : Int) (hr : r = 1 ∨ r = 3) :
    avoids a b l u r ↔ separated a b l u r := by
  unfold separated avoids
  rcases hr with h|h <;> subst r
  · constructor
    · intro H
      apply Classical.byContradiction; intro g
      exact H (min ((b-1)/4) u) (by omega) (by omega) (by omega) (by omega) (by omega)
    · intro h t ht ha hb hl hu
      omega
  · constructor
    · intro H
      apply Classical.byContradiction; intro g
      exact H (min ((b-1)/4) (u/3)) (by omega) (by omega) (by omega) (by omega) (by omega)
    · intro h t ht ha hb hl hu
      omega

theorem direct_iff (a b l u : Int) (hab : a ≤ b) (hlu : l ≤ u) :
    (∀ w z, a ≤ w → w ≤ b → l ≤ z → z ≤ u → D w z) ↔
    0 ≤ l ∧ 2*u < a ∧ separated a b l u 1 := by
  rw [← hole_iff a b l u 1 (Or.inl rfl)]
  constructor
  · intro H
    have s := H a l (by omega) hab (by omega) hlu
    have t := H a u (by omega) hab hlu (by omega)
    unfold D at s t
    refine ⟨by omega, by omega, ?_⟩
    intro k hk ha hb hl hu
    have g := H (4*k+1) k ha hb (by omega) (by omega)
    unfold D at g
    omega
  · rintro ⟨hl, hu, h⟩ w z hw hw' hz hz'
    unfold D
    refine ⟨by omega, by omega, ?_⟩
    apply Classical.byContradiction; intro hh
    exact h z (by omega) (by omega) (by omega) (by omega) (by omega)

theorem reflected_iff (a b l u : Int) (hab : a ≤ b) (hlu : l ≤ u) :
    (∀ w z, a ≤ w → w ≤ b → l ≤ z → z ≤ u → D w (w-1-z)) ↔
    b/2 ≤ l ∧ u < a ∧ separated a b l u 3 := by
  rw [← hole_iff a b l u 3 (Or.inr rfl)]
  constructor
  · intro H
    have s := H b l hab (by omega) (by omega) hlu
    have t := H a u (by omega) hab hlu (by omega)
    unfold D at s t
    refine ⟨by omega, by omega, ?_⟩
    intro k hk ha hb hl hu
    have g := H (4*k+1) (3*k) ha hb hl hu
    unfold D at g
    omega
  · rintro ⟨hl, hu, h⟩ w z hw hw' hz hz'
    unfold D
    refine ⟨by omega, by omega, ?_⟩
    apply Classical.byContradiction; intro hh
    exact h (w-1-z) (by omega) (by omega) (by omega) (by omega) (by omega)

#print axioms hole_iff
#print axioms direct_iff
#print axioms reflected_iff

#print axioms left_iff
#print axioms right_iff
#print axioms sound
#print axioms direct
#print axioms reflected
#print axioms terminal
#print axioms accumulate
end Rank
