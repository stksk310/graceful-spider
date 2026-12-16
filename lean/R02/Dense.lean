import Std
namespace Bridge

def alt (x p : Int) := 0 ≤ p ∧ 2*p < x ∧ x ≠ 4*p+1
def last (x p : Int) := 0 ≤ p ∧ p < x

-- Order (x,y,z,t). Root differences are Q3, Q0, Q2, Q1.
-- r_i is the zero-based rank of its prefixed edge, or -1 if there is none.
def J (s o x y z t r0 r1 r2 : Int) : Prop :=
  let X := if r0 < 0 then x else x-1
  let Y := if r1 < 0 then y else y-1
  let Z := if r2 < 0 then z else z-1
  let l := if r0 < 0 then (x+1)/2 else (x-1)/2
  let m := y/2
  let n := if r2 < 0 then (z+1)/2 else (z-1)/2
  let P := if r0 < 0 then t-s-1 else t-s-1-o-r0
  let Q := if r1 < 0 then s+l-X else s+o+r1-l
  let R := if r2 < 0 then Z+t-s-1-l-m else Z+t-s-1+l+m-X-Y-o-r2
  alt X P ∧ alt Y Q ∧ alt Z R ∧ last t (Y+Z+t-s-1-l-m-n)

set_option maxHeartbeats 4500000
set_option maxRecDepth 8192
theorem four (s o x y z t : Int)
    (hz : 0 ≤ o ∧ 4*o+2 ≤ t ∧ s < t ∧ t ≤ y ∧ y ≤ x ∧ x ≤ z ∧ z ≤ s+t/2) :
   (J s o x y z t 0 (-1) (-1) ∨ J s o x y z t 1 0 (-1)) ∨
   (J s o x y z t (-1) 0 (-1) ∨ J s o x y z t (-1) 0 1) ∨
   J s o x y z t (-1) (-1) (-1) ∨ J s o x y z t (-1) (-1) 0 ∨
   J s o t y z x (-1) (-1) (-1) := by
  by_cases ha : x = 4*(t-s-1)+1
  · left
    by_cases hb : y = 4*(s-x/2)+1
    · right; simp [J,alt,last]; omega
    · left; simp [J,alt,last]; omega
  right
  by_cases hb : y = 4*(s-x/2)+1
  · left; simp [J,alt,last]; omega
  right
  by_cases hc : z = 4*(z+t-s-1-(x+1)/2-y/2)+1
  · right
    by_cases he : z+t-s-2+(x+1)/2+y/2-x-y-o < 0
    · right
      have heq : x = z-1 ∧ y = z-2 ∧ z-3 ≤ t := by omega
      simp [J,alt,last]; omega
    · left; simp [J,alt,last]; omega
  · left; simp [J,alt,last]; omega

theorem border (s d e f : Int)
    (hz : 10 ≤ s ∧ s%2 = 0 ∧ s ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ s+s/2 ∧ s < e) :
    J s 0 s e d f (-1) (-1) (-1) ∨ J s 0 s d f e (-1) (-1) (-1) ∨
    J s 0 e s f d (-1) (-1) (-1) := by
  by_cases he : d = s
  · left; simp [J,alt,last]; omega
  simp [J,alt,last]; omega

def T (s x y z : Int) : Prop :=
  alt x (z-s-1) ∧ alt y (s-x/2) ∧ last z ((y+1)/2+z-s-1-(x+1)/2)

def fixedFirst (s o x y z : Int) : Prop :=
  let Q := x-1+y+z
  let b := 2*s+o+1+Q
  alt (x-1) (s+Q-(b-z)) ∧ alt y (s+(x-1)/2+y+z-Q) ∧
    last z (y+z-s-1-(x-1)/2-y/2)

theorem three (s o x y z : Int)
    (h : 0 ≤ o ∧ 4*o-3 ≤ x ∧ 2 ≤ x ∧ s < x ∧ x ≤ y ∧ y ≤ z ∧ z ≤ s+x/2)
    (hne : x ≠ z) :
    T s x y z ∨ T s y z x ∨ T s z x y ∨
    (∃ r : Int, 1 ≤ r ∧ s = 3*r ∧ x = 4*r ∧ y = 4*r+1 ∧ z = 4*r+1 ∧
       fixedFirst s o y x z) := by
  by_cases a : T s x y z
  · exact .inl a
  right
  by_cases b : T s y z x
  · exact .inl b
  right
  by_cases c : T s z x y
  · exact .inl c
  right
  have hh : 1 ≤ x/4 ∧ s = 3*(x/4) ∧ x = 4*(x/4) ∧ y = 4*(x/4)+1 ∧ z = 4*(x/4)+1 := by
    unfold T alt last at a b c
    omega
  refine ⟨x/4, hh.1, hh.2.1, hh.2.2.1, hh.2.2.2.1, hh.2.2.2.2, ?_⟩
  simp [fixedFirst,alt,last]; omega

theorem split (a b c d e f g h : Int)
    (hs : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ 13 ≤ f) :
    let s := a/2+b/2
    let t := s+c/2
    let p := t+f/2
    let o := a+b+c+f-2*p
    (p < h ∧ 0 ≤ o ∧ o < p ∧ 4*o-3 ≤ h) ∨
    (h ≤ p ∧ 7 ≤ t ∧ t < f ∧
      (a = 4 ∧ b = 4 ∧ c = 6 → f = h ∧ b/2+c/2+d/2 < f)) ∨
    (f ≤ t ∧ 10 ≤ c ∧ ((s < c ∧ 0 ≤ a+b-2*s ∧ a+b-2*s ≤ 2 ∧ 3 ≤ b) ∨
      (a = s ∧ b = s ∧ c = s ∧ s%2 = 0 ∧ f/2 < c))) := by
  dsimp
  omega

#print axioms four
#print axioms border
#print axioms three
#print axioms split
end Bridge
-- Sharpness is only for the seven offers in 'four'.
namespace Bridge
theorem lower (o : Int) (h : 1 ≤ o) :
    let s := 4*o
    let t := s+1
    let x := 6*o
    (s < t ∧ t ≤ x ∧ x ≤ s+t/2) ∧
    ¬ (J s o x t x t 0 (-1) (-1) ∨ J s o x t x t 1 0 (-1) ∨
       J s o x t x t (-1) 0 (-1) ∨ J s o x t x t (-1) 0 1 ∨
       J s o x t x t (-1) (-1) (-1) ∨ J s o x t x t (-1) (-1) 0 ∨
       J s o t t x x (-1) (-1) (-1)) := by
  dsimp
  simp [J,alt,last]
  omega
#print axioms lower
end Bridge
namespace Bridge
theorem lowerThree (r : Int) (h : 1 ≤ r) :
    let s := 3*r
    let x := 4*r
    let y := x+1
    (s < x ∧ y ≤ s+x/2) ∧
    ¬ (T s x y y ∨ T s y y x ∨ T s y x y ∨ fixedFirst s (r+1) y x y) := by
  dsimp
  simp [T,fixedFirst,alt,last]; omega
#print axioms lowerThree
end Bridge
