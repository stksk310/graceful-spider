import Rank
namespace Cover
abbrev X := Nat → Int
abbrev B := Nat → Int × Int
def InBox (n : Nat) (x : X) (b : B) := ∀ i, i < n → (b i).1 ≤ x i ∧ x i ≤ (b i).2
def Sorted (n : Nat) (x : X) := ∀ i j, i ≤ j → j < n → x i ≤ x j
inductive E where
 | v (i : Nat)
 | c (a : Int)
 | plus (e f : E)
 | sub (e f : E)
 | half (e : E)
open E
def E.val (x : X) : E → Int
 | v i => x i
 | c a => a
 | plus e f => e.val x + f.val x
 | sub e f => e.val x - f.val x
 | half e => e.val x / 2
def E.range (b : B) : E → Int × Int
 | v i => b i
 | c a => (a,a)
 | plus e f => let a := e.range b; let d := f.range b; (a.1+d.1,a.2+d.2)
 | sub e f => let a := e.range b; let d := f.range b; (a.1-d.2,a.2-d.1)
 | half e => let a := e.range b; (a.1/2,a.2/2)
theorem E.bounds {x : X} {b : B} (h : ∀ i, (b i).1 ≤ x i ∧ x i ≤ (b i).2) (e : E) :
    (e.range b).1 ≤ e.val x ∧ e.val x ≤ (e.range b).2 := by
 induction e with
 | v i => exact h i
 | _ => simp only [E.val,E.range]; omega

inductive Test where
 | le (a b : E)
 | both (u v : Test)
 | either (u v : Test)
 | start (last rev : Bool) (w z : E)
open Test
def Test.holds (x : X) : Test → Prop
 | le a d => a.val x ≤ d.val x
 | both u t => u.holds x ∧ t.holds x
 | either u t => u.holds x ∨ t.holds x
 | start last rev w z =>
   let a := w.val x
   let p := if rev then a-1-z.val x else z.val x
   if last then 0 ≤ p ∧ p < a else Rank.D a p
def Test.check (b : B) : Test → Bool
 | le a d => decide ((a.range b).2 ≤ (d.range b).1)
 | both u t => u.check b && t.check b
 | either u t => u.check b || t.check b
 | start last rev w z =>
    let (a,d) := w.range b
    let (l,h) := z.range b
    decide (1 ≤ a ∧ d ≤ 12 ∧ 0 ≤ l ∧ h < a) &&
    (last || if rev then decide (d/2 ≤ l ∧ (5<a ∨ d<5 ∨ 3<l ∨ h<3) ∧ (9<a ∨ d<9 ∨ 6<l ∨ h<6))
             else decide (2*h<a ∧ (5<a ∨ d<5 ∨ 1<l ∨ h<1) ∧ (9<a ∨ d<9 ∨ 2<l ∨ h<2)))
theorem Test.sound {x : X} {b : B} (h : ∀ i, (b i).1 ≤ x i ∧ x i ≤ (b i).2) (u : Test)
    (ok : u.check b = true) : u.holds x := by
 induction u with
 | le a d =>
    have := a.bounds h
    have := d.bounds h
    simp [check] at ok
    simp only [holds]; omega
 | both u t i j =>
    simp only [check,Bool.and_eq_true] at ok
    exact And.intro (i ok.1) (j ok.2)
 | either u t i j =>
    simp only [check,Bool.or_eq_true] at ok
    exact Or.imp i j ok
 | start last rev w z =>
    have hw := w.bounds h
    have hz := z.bounds h
    cases last <;> cases rev <;> simp [check,holds] at ok ⊢
    · apply Rank.direct _ _ (w.range b).1 (w.range b).2 (z.range b).1 (z.range b).2
      all_goals try unfold Rank.safe
      all_goals omega
    · apply Rank.reflected _ _ (w.range b).1 (w.range b).2 (z.range b).1 (z.range b).2
      all_goals try unfold Rank.safe
      all_goals omega
    · omega
    · omega

inductive Tree where
 | cut (i : Nat) (c : Int) (l r : Tree)
 | leaf (p : List Nat) (f : Nat)
def left (b : B) (i : Nat) (c : Int) : B := fun j =>
  ((b j).1, if j ≤ i then min (b j).2 c else (b j).2)
def right (b : B) (i : Nat) (c : Int) : B := fun j =>
  (if i ≤ j then max (b j).1 (c+1) else (b j).1, (b j).2)
def pos (p : List Nat) (i : Nat) := p.getD i 0
def verify (n : Nat) (rules : Nat → Test) : Tree → B → Bool
 | .cut i z l r, b => decide (i < n) && verify n rules l (left b i z) && verify n rules r (right b i z)
 | .leaf p f, b => p.isPerm (List.range n) && (rules f).check (fun i => b (pos p i))
def Covered (n : Nat) (rules : Nat → Test) (x : X) :=
 ∃ p : List Nat, p.Perm (List.range n) ∧ ∃ f, (rules f).holds (fun i => x (pos p i))
theorem sound {n : Nat} {rules : Nat → Test} {x : X} {b : B} (t : Tree)
    (hn : 0 < n) (hs : Sorted n x) (hb : InBox n x b) (h : verify n rules t b = true) :
    Covered n rules x := by
 induction t generalizing b with
 | leaf p f =>
    simp only [verify,Bool.and_eq_true,List.isPerm_iff] at h
    refine ⟨p,h.1,f,Test.sound ?_ _ h.2⟩
    intro i
    apply hb
    unfold pos List.getD
    cases e : p[i]? with
    | none => exact hn
    | some j =>
       have hj := List.mem_of_getElem? e
       exact List.mem_range.mp (h.1.mem_iff.mp hj)
 | cut i c l r il ir =>
    simp only [verify,Bool.and_eq_true,decide_eq_true_eq] at h
    by_cases g : x i ≤ c
    · apply il (b := left b i c) _ h.1.2
      intro j hj
      have := hb j hj
      simp only [left]
      split
      · have := hs j i (by assumption) h.1.1; omega
      · omega
    · apply ir (b := right b i c) _ h.2
      intro j hj
      have := hb j hj
      simp only [right]
      split
      · have := hs i j (by assumption) hj; omega
      · omega
end Cover
