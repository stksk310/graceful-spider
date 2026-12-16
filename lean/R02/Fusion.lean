import Std
namespace Fusion

-- Finite intervals are encoded by their exact image, including injectivity.
structure Exact {X : Type} (f : X → Int) (l r : Int) : Prop where
  bound : ∀ x, l ≤ f x ∧ f x ≤ r
  inj : ∀ {x y}, f x = f y → x = y
  onto : ∀ z, l ≤ z → z ≤ r → ∃ x, f x = z

def dist (x y : Int) := if x ≤ y then y-x else x-y
def crosses (s x y : Int) := (x ≤ s ∧ s < y) ∨ (y ≤ s ∧ s < x)
def diff {V E : Type} (f : V → Int) (a b : E → V) (e : E) :=
  dist (f (a e)) (f (b e))
structure LC {V E : Type} (f : V → Int) (a b : E → V)
    (root : V) (q A : Int) : Prop where
  vertex : Exact f 0 q
  edge : Exact (diff f a b) 1 q
  cut : f root ≤ A ∧ A ≤ q
  test : ∀ e, crosses A (f (a e)) (f (b e)) ↔ A-f root < diff f a b e

def flip (s q x : Int) := if x ≤ s then s-x else q+s+1-x
def withRoot {X : Type} (f : X → Int) : Option X → Int
  | none => 0
  | some x => f x

-- X is the exterior with its root deleted. Y includes the root.
def labels {X Y : Type} (f : X → Int) (g : Y → Int) (s q : Int) :
    X ⊕ Y → Int := Sum.elim (fun x => flip s q (f x)) (fun y => s + g y)

theorem vertices {X Y : Type} {f : X → Int} {g : Y → Int} {s n m : Int}
    (hf : Exact f 1 n) (hg : Exact g 0 m)
    (hs : 0 ≤ s ∧ s ≤ n ∧ 0 ≤ m) :
    Exact (labels f g s (n+m)) 0 (n+m) := by
  constructor
  · intro u
    cases u with
    | inl x =>
      have := hf.bound x
      simp only [labels,Sum.elim_inl,flip]; split <;> omega
    | inr y =>
      have := hg.bound y
      simp only [labels,Sum.elim_inr]; omega
  · intro u v he
    cases u with
    | inl x =>
      have bx := hf.bound x
      cases v with
      | inl x' =>
        have bx' := hf.bound x'
        apply congrArg Sum.inl
        apply hf.inj
        simp only [labels,Sum.elim_inl,flip] at he
        split at he <;> split at he <;> omega
      | inr y =>
        have := hg.bound y
        simp only [labels,Sum.elim_inl,Sum.elim_inr,flip] at he
        split at he <;> omega
    | inr y =>
      have by' := hg.bound y
      cases v with
      | inl x =>
        have := hf.bound x
        simp only [labels,Sum.elim_inl,Sum.elim_inr,flip] at he
        split at he <;> omega
      | inr y' =>
        apply congrArg Sum.inr
        apply hg.inj
        simp only [labels,Sum.elim_inr] at he
        omega
  · intro z hz hq
    by_cases hl : z < s
    · obtain ⟨x,hx⟩ := hf.onto (s-z) (by omega) (by omega)
      refine ⟨.inl x,?_⟩
      simp only [labels,Sum.elim_inl,flip]
      split <;> omega
    by_cases hh : z > s+m
    · obtain ⟨x,hx⟩ := hf.onto (n+m+s+1-z) (by omega) (by omega)
      refine ⟨.inl x,?_⟩
      simp only [labels,Sum.elim_inl,flip]
      split <;> omega
    obtain ⟨y,hy⟩ := hg.onto (z-s) (by omega) (by omega)
    refine ⟨.inr y,?_⟩
    simp only [labels,Sum.elim_inr]
    omega

def includeX {X Y : Type} (r : Y) : Option X → X ⊕ Y
  | none => .inr r
  | some x => .inl x
def endpoint {X Y E D : Type} (a : E → Option X) (c : D → Y) (r : Y) :
    E ⊕ D → X ⊕ Y := Sum.elim (fun e => includeX r (a e)) (fun d => .inr (c d))

theorem edges {E D : Type} {u : E → Int} {v : D → Int} {w : E ⊕ D → Int}
    {n m : Int} (hn : 0 ≤ n ∧ 0 ≤ m) (hu : Exact u 1 n) (hv : Exact v 1 m)
    (h1 : ∀ e, w (.inl e) = n+m+1-u e) (h2 : ∀ d, w (.inr d) = v d) :
    Exact w 1 (n+m) := by
  constructor
  · rintro (e|d)
    · have := hu.bound e; rw [h1]; omega
    · have := hv.bound d; rw [h2]; omega
  · rintro (e|d) (e'|d') he
    · apply congrArg Sum.inl
      apply hu.inj
      rw [h1,h1] at he
      omega
    · have := hu.bound e; have := hv.bound d'
      rw [h1,h2] at he; omega
    · have := hu.bound e'; have := hv.bound d
      rw [h1,h2] at he; omega
    · apply congrArg Sum.inr
      exact hv.inj (by rw [h2,h2] at he; exact he)
  · intro z hz hq
    by_cases h : z ≤ m
    · obtain ⟨d,hd⟩ := hv.onto z hz h
      exact ⟨.inr d,(h2 d).trans hd⟩
    obtain ⟨e,he⟩ := hu.onto (n+m+1-z) (by omega) (by omega)
    exact ⟨.inl e, by rw [h1]; omega⟩

-- A graph is described by two endpoint maps, with no restriction on arity.
theorem fuse {X Y E D : Type} (f : X → Int) (g : Y → Int)
    (a b : E → Option X) (c d : D → Y) (r : Y) (s n m : Int)
    (hs : 0 ≤ s ∧ s ≤ n ∧ 0 ≤ m)
    (hf : Exact f 1 n) (hg : Exact g 0 m) (hr : g r = 0)
    (he : Exact (diff (withRoot f) a b) 1 n)
    (hd : Exact (diff g c d) 1 m)
    (ha : ∀ e, crosses s (withRoot f (a e)) (withRoot f (b e))) :
    LC (labels f g s (n+m)) (endpoint a c r) (endpoint b d r)
      (.inr r) (n+m) (s+m) := by
  let L := labels f g s (n+m)
  let w := diff L (endpoint a c r) (endpoint b d r)
  have trans (x : Option X) : L (includeX r x) = flip s (n+m) (withRoot f x) := by
    cases x with
    | none => simp [L,labels,includeX,withRoot,flip,hr,hs.1]
    | some x => rfl
  have root : L (.inr r) = s := by simp [L,labels,hr]
  have ub (x : Option X) : 0 ≤ withRoot f x ∧ withRoot f x ≤ n := by
    cases x with
    | none => change 0 ≤ (0 : Int) ∧ 0 ≤ n; omega
    | some z => exact ⟨Int.le_trans (by decide) (hf.bound z).1,(hf.bound z).2⟩
  have ext (e : E) :
      w (.inl e) = n+m+1 - diff (withRoot f) a b e ∧
      crosses (s+m) (L (includeX r (a e))) (L (includeX r (b e))) := by
    have ax := ub (a e)
    have bx := ub (b e)
    have h := ha e
    have k := he.bound e
    change dist (L (includeX r (a e))) (L (includeX r (b e))) = _ ∧ _
    rw [trans,trans]
    unfold crosses at h ⊢
    unfold diff at k ⊢
    unfold dist at k ⊢
    rcases h with h|h
    · simp only [flip, if_pos h.1, if_neg (Int.not_le.mpr h.2)]
      split at k <;> split <;> omega
    · simp only [flip, if_pos h.1, if_neg (Int.not_le.mpr h.2)]
      split at k <;> split <;> omega
  have core (t : D) : w (.inr t) = diff g c d t := by
    change dist (s+g (c t)) (s+g (d t)) = dist _ _
    unfold dist; split <;> split <;> omega
  refine ⟨vertices hf hg hs, edges (by omega) he hd (fun e => (ext e).1) core, ?_, ?_⟩
  · change L (.inr r) ≤ _ ∧ _
    rw [root]; omega
  · rintro (e|t)
    · change crosses (s+m) (L (includeX r (a e))) (L (includeX r (b e))) ↔
        s+m-L (.inr r) < w (.inl e)
      rw [root,(ext e).1]
      have := he.bound e
      exact iff_of_true (ext e).2 (by omega)
    · change crosses (s+m) (s+g (c t)) (s+g (d t)) ↔ s+m-L (.inr r) < w (.inr t)
      rw [root,core]
      have := hg.bound (c t); have := hg.bound (d t); have := hd.bound t
      unfold crosses
      omega
#print axioms fuse
end Fusion

namespace Fusion

def push (s x : Int) := if x ≤ s then x else x+1

def insert {X : Type} (f : X → Int) (s : Int) : Option X → Int
  | none => s+1
  | some x => push s (f x)

theorem filled {X : Type} {f : X → Int} {l r s : Int}
    (hf : Exact f l r) (hs : l ≤ s+1 ∧ s ≤ r) :
    Exact (insert f s) l (r+1) := by
  constructor
  · rintro (_|x)
    · simp only [insert]; omega
    · have := hf.bound x
      simp only [insert,push]; split <;> omega
  · rintro (_|x) (_|y) h
    · rfl
    · simp only [insert,push] at h; split at h <;> omega
    · simp only [insert,push] at h; split at h <;> omega
    · apply congrArg some
      apply hf.inj
      simp only [insert,push] at h
      split at h <;> split at h <;> omega
  · intro z hz hr
    by_cases a : z ≤ s
    · obtain ⟨x,h⟩ := hf.onto z hz (by omega)
      exact ⟨some x,by simp [insert,push,h,a]⟩
    by_cases b : z = s+1
    · exact ⟨none,b.symm⟩
    obtain ⟨x,h⟩ := hf.onto (z-1) (by omega) (by omega)
    exact ⟨some x,by simp only [insert,push]; split <;> omega⟩

def newA {V E : Type} (a : E → V) (r : V) : Option E → Option V
  | none => some r
  | some e => some (a e)
def newB {V E : Type} (b : E → V) : Option E → Option V
  | none => none
  | some e => some (b e)

theorem shift (u v A t : Int) (ht : crosses A u v ↔ t < dist u v) :
    dist (push A u) (push A v) = push t (dist u v) ∧
    (crosses A (push A u) (push A v) ↔ t < push t (dist u v)) := by
  unfold crosses dist at ht
  unfold crosses push dist
  by_cases hu : u ≤ A <;> by_cases hv : v ≤ A <;>
    simp only [hu,hv,if_true,if_false] <;>
    split at ht <;> (repeat' first | split | omega) <;> simp <;> omega

theorem addUnit {V E : Type} {f : V → Int} {a b : E → V} {r : V} {q A : Int}
    (h : LC f a b r q A) :
    LC (insert f A) (newA a r) (newB b) (some r) (q+1) A := by
  have h0 := h.vertex.bound r
  have h1 := h.cut
  have h2 : insert f A (some r) = f r := by simp [insert,push,h1.1]
  have h3 : diff (insert f A) (newA a r) (newB b) = insert (diff f a b) (A-f r) := by
    funext e
    cases e with
    | none =>
      change dist (insert f A (some r)) (A+1) = A-f r+1
      rw [h2]; unfold dist; split <;> omega
    | some e => exact (shift _ _ _ _ (h.test e)).1
  constructor
  · exact filled h.vertex (by omega)
  · rw [h3]; exact filled h.edge (by omega)
  · rw [h2]; omega
  · intro e
    rw [h2,h3]
    cases e with
    | none =>
      change crosses A (insert f A (some r)) (A+1) ↔ A-f r < A-f r+1
      rw [h2]; unfold crosses; omega
    | some e => exact (shift _ _ _ _ (h.test e)).2

#print axioms addUnit
end Fusion

namespace Fusion
-- Opening an interval at k in a zero-based path. The remaining middle
-- segment is represented here by an arbitrary exact labeling g.
def opened (k m x : Int) := if x < k then x else x+m

theorem slots {V W : Type} {f : V → Int} {g : W → Int}
    {w k m : Int} (hz : 0 ≤ k ∧ k ≤ w ∧ 0 ≤ m)
    (hf : Exact f 0 (w-1)) (hg : Exact g 0 (m-1)) :
    Exact (Sum.elim (fun x => opened k m (f x)) (fun y => k+g y)) 0 (w+m-1) := by
  constructor
  · rintro (x|y)
    · have := hf.bound x
      simp only [Sum.elim_inl,opened]; split <;> omega
    · have := hg.bound y
      simp only [Sum.elim_inr]; omega
  · rintro (x|y) (x'|y') he
    · apply congrArg Sum.inl; apply hf.inj
      simp only [Sum.elim_inl,opened] at he
      split at he <;> split at he <;> omega
    · have := hg.bound y'
      simp only [Sum.elim_inl,Sum.elim_inr,opened] at he
      split at he <;> omega
    · have := hg.bound y
      simp only [Sum.elim_inl,Sum.elim_inr,opened] at he
      split at he <;> omega
    · apply congrArg Sum.inr; apply hg.inj
      simp only [Sum.elim_inr] at he; omega
  · intro z h₀ h₁
    by_cases h : z < k
    · obtain ⟨x,hx⟩ := hf.onto z h₀ (by omega)
      exact ⟨.inl x,by simp [opened,hx,h]⟩
    by_cases h' : k+m ≤ z
    · obtain ⟨x,hx⟩ := hf.onto (z-m) (by omega) (by omega)
      exact ⟨.inl x,by simp only [Sum.elim_inl,opened]; split <;> omega⟩
    obtain ⟨y,hy⟩ := hg.onto (z-k) (by omega) (by omega)
    exact ⟨.inr y,by simp only [Sum.elim_inr]; omega⟩

theorem internal {V E : Type} (f : V → Int) (a b : E → V) (w k m : Int)
    (hm : 0 ≤ m) (he : Exact (diff f a b) 1 (w-1))
    (hc : ∀ e, crosses (k-1) (f (a e)) (f (b e))) :
    Exact (diff (fun x => opened k m (f x)) a b) (m+1) (m+w-1) := by
  have eq (e : E) :
      diff (fun x => opened k m (f x)) a b e = diff f a b e + m := by
    have h := hc e
    unfold crosses at h
    simp only [diff, opened, dist]
    split <;> (repeat' first | split | omega)
  constructor
  · intro e; rw [eq]; have := he.bound e; omega
  · intro x y h; apply he.inj; rw [eq,eq] at h; omega
  · intro z h₀ h₁
    obtain ⟨e,h⟩ := he.onto (z-m) (by omega) (by omega)
    exact ⟨e,by rw [eq]; omega⟩

#print axioms slots
#print axioms internal
end Fusion
