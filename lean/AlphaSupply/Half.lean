import AlphaSupply.ListAlpha
import Mathlib.Data.List.Perm.Subperm
import Ariadne.Core.LeafSpec

/-!
# The balanced seven-port half step (R10 `PROOF_SEVEN_LIFT_JA.md` §6)

R10 proves that a hub-zero α-labeling of `S(a,b,c,n)` carrying the balanced
seven-port entry (`rho6`, frame `(R,C) = (3,3+p)`) yields one of
`S(a+2,b+2,c+2,n+1)` with the same entry and the same tail leaf distance:
one edge is attached at every port and the residual is transposed.

In label language (`q` the edge count, `c = q + 4 - p`) the step is
* frame labels: lows `≤ 3` are fixed, frame highs gain `7` (`phi`);
* residual labels and the seven new labels: `x ↦ c - x` (`rho`), the new label
  next to a port `x` being `c - x` as well.

Each short arm is `H0 ++ h :: (M ++ l :: L1)` (hub frame piece ending in the
port `h`, residual `M`, leaf frame piece starting at the port `l`), the tail is
`H0 ++ h :: M`.  `Pat` collects the decidable invariant; `Pat.step` proves it is
preserved, so any number of steps is available.
-/
namespace AlphaSupply.Half
open Ariadne List

/-- A short arm `H0 ++ h :: (M ++ l :: L1)`. -/
structure Short where
  H0 : List ℕ
  h : ℕ
  M : List ℕ
  l : ℕ
  L1 : List ℕ
deriving DecidableEq, Repr

/-- The tail `H0 ++ h :: M`. -/
structure Tail where
  H0 : List ℕ
  h : ℕ
  M : List ℕ
deriving DecidableEq, Repr

def Short.arm (s : Short) : List ℕ := s.H0 ++ s.h :: (s.M ++ s.l :: s.L1)
def Tail.arm (t : Tail) : List ℕ := t.H0 ++ t.h :: t.M

def Short.frame (s : Short) : List ℕ := s.H0 ++ s.h :: s.l :: s.L1
def Tail.frame (t : Tail) : List ℕ := t.H0 ++ [t.h]

def Short.pre (s : Short) : List ℕ := edgesFrom 0 (s.H0 ++ [s.h]) ++ edgesFrom s.l s.L1
def Tail.pre (t : Tail) : List ℕ := edgesFrom 0 (t.H0 ++ [t.h])

def Short.res (s : Short) : List ℕ := edgesFrom s.h (s.M ++ [s.l])
def Tail.res (t : Tail) : List ℕ := edgesFrom t.h t.M

def phi (x : ℕ) : ℕ := if x ≤ 3 then x else x + 7

def Short.step (c : ℕ) (s : Short) : Short :=
  ⟨s.H0.map phi, phi s.h, (s.h :: (s.M ++ [s.l])).map (c - ·), phi s.l, s.L1.map phi⟩

def Tail.step (c : ℕ) (t : Tail) : Tail :=
  ⟨t.H0.map phi, phi t.h, (t.h :: t.M).map (c - ·)⟩

/-- Edge count of the four-arm spider. -/
def Q (s0 s1 s2 : Short) (t : Tail) : ℕ :=
  s0.arm.length + s1.arm.length + s2.arm.length + t.arm.length

def arms (s0 s1 s2 : Short) (t : Tail) : List (List ℕ) := [s0.arm, s1.arm, s2.arm, t.arm]

/-- The balanced entry invariant. -/
structure Pat (p : ℕ) (s0 s1 s2 : Short) (t : Tail) : Prop where
  alpha : LAlpha (arms s0 s1 s2 t)
  big : 2 * p + 7 ≤ Q s0 s1 s2 t
  frame : ∀ x ∈ s0.frame ++ s1.frame ++ s2.frame ++ t.frame,
    x ≤ 3 ∨ Q s0 s1 s2 t ≤ x + 3 + p
  mid : ∀ x ∈ s0.M ++ s1.M ++ s2.M ++ t.M, 4 ≤ x ∧ x + 4 + p ≤ Q s0 s1 s2 t
  ports : [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].Perm
    [1, 2, 3, Q s0 s1 s2 t - p - 3, Q s0 s1 s2 t - p - 2, Q s0 s1 s2 t - p - 1, Q s0 s1 s2 t - p]
  pre : (s0.pre ++ s1.pre ++ s2.pre ++ t.pre).Perm (range' (Q s0 s1 s2 t - 3 - p) (p + 4))
  par : p = s0.arm.length % 2 + s1.arm.length % 2 + s2.arm.length % 2

instance (p : ℕ) (s0 s1 s2 : Short) (t : Tail) : Decidable (Pat p s0 s1 s2 t) :=
  decidable_of_iff (LAlpha (arms s0 s1 s2 t) ∧ 2 * p + 7 ≤ Q s0 s1 s2 t ∧
      (∀ x ∈ s0.frame ++ s1.frame ++ s2.frame ++ t.frame, x ≤ 3 ∨ Q s0 s1 s2 t ≤ x + 3 + p) ∧
      (∀ x ∈ s0.M ++ s1.M ++ s2.M ++ t.M, 4 ≤ x ∧ x + 4 + p ≤ Q s0 s1 s2 t) ∧
      [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].Perm
        [1, 2, 3, Q s0 s1 s2 t - p - 3, Q s0 s1 s2 t - p - 2, Q s0 s1 s2 t - p - 1,
          Q s0 s1 s2 t - p] ∧
      (s0.pre ++ s1.pre ++ s2.pre ++ t.pre).Perm (range' (Q s0 s1 s2 t - 3 - p) (p + 4)) ∧
      p = s0.arm.length % 2 + s1.arm.length % 2 + s2.arm.length % 2)
    ⟨fun ⟨a, b, c, d, e, f, g⟩ => ⟨a, b, c, d, e, f, g⟩,
      fun ⟨a, b, c, d, e, f, g⟩ => ⟨a, b, c, d, e, f, g⟩⟩

/-! ### Elementary list facts -/

theorem edgesFrom_append (z : ℕ) (a b : List ℕ) :
    edgesFrom z (a ++ b) = edgesFrom z a ++ edgesFrom (a.getLastD z) b := by
  induction a generalizing z with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.cons_append, edgesFrom, ih]
    cases xs with
    | nil => rfl
    | cons y ys => rfl

theorem edgesFrom_snoc (z : ℕ) (a : List ℕ) (y : ℕ) :
    edgesFrom z (a ++ [y]) = edgesFrom z a ++ [absDiff (a.getLastD z) y] := by
  rw [edgesFrom_append]; rfl

theorem length_edgesFrom' (z : ℕ) (a : List ℕ) : (edgesFrom z a).length = a.length :=
  length_edgesFrom z a

theorem getLastD_snoc (a : List ℕ) (y z : ℕ) : (a ++ [y]).getLastD z = y := by
  simp [List.getLastD_eq_getLast?]

theorem getLastD_map_snoc (f : ℕ → ℕ) (a : List ℕ) (y z : ℕ) :
    ((a ++ [y]).map f).getLastD z = f y := by
  rw [List.map_append]; simp [List.getLastD_eq_getLast?]

/-- Reflection preserves differences. -/
theorem edgesFrom_reflect (c : ℕ) : ∀ (z : ℕ) (X : List ℕ), z ≤ c → (∀ x ∈ X, x ≤ c) →
    edgesFrom (c - z) (X.map (c - ·)) = edgesFrom z X := by
  intro z X hz hX
  induction X generalizing z with
  | nil => rfl
  | cons x xs ih =>
    have hx := hX x (by simp)
    simp only [List.map_cons, edgesFrom]
    rw [ih x hx (fun y hy => hX y (by simp [hy]))]
    congr 1
    unfold absDiff; omega

/-- A frame label for edge count `Q` and odd-short count `p`. -/
def FrameOK (Q p x : ℕ) : Prop := x ≤ 3 ∨ (Q ≤ x + 3 + p ∧ x ≤ Q)

/-- `phi` adds `7` to every prefix edge. -/
theorem edgesFrom_phi (Q p : ℕ) (hQ : 2 * p + 7 ≤ Q) : ∀ (z : ℕ) (X : List ℕ),
    FrameOK Q p z → (∀ x ∈ X, FrameOK Q p x) → (∀ e ∈ edgesFrom z X, Q ≤ e + 3 + p) →
    edgesFrom (phi z) (X.map phi) = (edgesFrom z X).map (· + 7) := by
  intro z X hz hX he
  induction X generalizing z with
  | nil => rfl
  | cons x xs ih =>
    have hx := hX x (by simp)
    simp only [List.map_cons, edgesFrom]
    have he0 := he (absDiff z x) (by simp [edgesFrom])
    rw [ih x hx (fun y hy => hX y (by simp [hy]))
      (fun e h => he e (by simp only [edgesFrom, List.mem_cons]; exact Or.inr h))]
    congr 1
    unfold FrameOK at hz hx
    unfold phi absDiff at *
    split <;> split <;> omega

theorem phi_injective : Function.Injective phi := by
  intro x y h; unfold phi at h; split at h <;> split at h <;> omega

theorem perm_range'_of_nodup {l : List ℕ} {a n : ℕ} (hnd : l.Nodup)
    (hb : ∀ x ∈ l, a ≤ x ∧ x < a + n) (hlen : n ≤ l.length) : l.Perm (range' a n) := by
  apply (hnd.subperm (fun x hx => ?_)).perm_of_length_le (by simpa using hlen)
  rw [List.mem_range'_1]; exact hb x hx


/-! ### Arm-level identities -/

theorem Short.arm_eq (s : Short) :
    s.arm = (s.H0 ++ [s.h]) ++ ((s.M ++ [s.l]) ++ s.L1) := by
  simp [Short.arm]

theorem Tail.arm_eq (t : Tail) : t.arm = (t.H0 ++ [t.h]) ++ t.M := by
  simp [Tail.arm]

theorem Short.armEdges_eq (s : Short) :
    armEdges s.arm = edgesFrom 0 (s.H0 ++ [s.h]) ++ (s.res ++ edgesFrom s.l s.L1) := by
  rw [Short.arm_eq, armEdges, edgesFrom_append 0 (s.H0 ++ [s.h]), getLastD_snoc,
    edgesFrom_append s.h (s.M ++ [s.l]) s.L1, getLastD_snoc]
  rfl

theorem Tail.armEdges_eq (t : Tail) :
    armEdges t.arm = edgesFrom 0 (t.H0 ++ [t.h]) ++ t.res := by
  rw [Tail.arm_eq, armEdges, edgesFrom_append 0 (t.H0 ++ [t.h]), getLastD_snoc]
  rfl

theorem Short.length_arm (s : Short) :
    s.arm.length = s.H0.length + s.M.length + s.L1.length + 2 := by
  simp [Short.arm]; omega

theorem Tail.length_arm (t : Tail) : t.arm.length = t.H0.length + t.M.length + 1 := by
  simp [Tail.arm]; omega

theorem Short.length_step (c : ℕ) (s : Short) : (s.step c).arm.length = s.arm.length + 2 := by
  simp [Short.length_arm, Short.step]; omega

theorem Tail.length_step (c : ℕ) (t : Tail) : (t.step c).arm.length = t.arm.length + 1 := by
  simp [Tail.length_arm, Tail.step]; omega

/-- The band edge at a port. -/
def band (c y : ℕ) : ℕ := absDiff (phi y) (c - y)

theorem Short.res_step (c : ℕ) (s : Short) (hh : s.h ≤ c) (hl : s.l ≤ c)
    (hM : ∀ x ∈ s.M, x ≤ c) :
    (s.step c).res = band c s.h :: (s.res ++ [band c s.l]) := by
  simp only [Short.res, Short.step]
  rw [edgesFrom_snoc]
  have hlast : ((s.h :: (s.M ++ [s.l])).map (c - ·)).getLastD (phi s.h) = c - s.l := by
    rw [← List.cons_append, getLastD_map_snoc]
  rw [hlast, List.map_cons, edgesFrom,
    edgesFrom_reflect c s.h _ hh (by
      intro x hx; simp only [List.mem_append, List.mem_singleton] at hx
      rcases hx with hx | rfl
      · exact hM x hx
      · exact hl)]
  have hb : absDiff (c - s.l) (phi s.l) = band c s.l := by unfold band absDiff; omega
  rw [hb]
  rfl

theorem Tail.res_step (c : ℕ) (t : Tail) (hh : t.h ≤ c) (hM : ∀ x ∈ t.M, x ≤ c) :
    (t.step c).res = band c t.h :: t.res := by
  simp only [Tail.res, Tail.step, List.map_cons, edgesFrom]
  rw [edgesFrom_reflect c t.h _ hh hM]
  rfl

theorem phi_zero : phi 0 = 0 := rfl

theorem Short.pre_step (Q p c : ℕ) (hQ : 2 * p + 7 ≤ Q) (s : Short)
    (hF : ∀ x ∈ s.frame, FrameOK Q p x) (hE : ∀ e ∈ s.pre, Q ≤ e + 3 + p) :
    (s.step c).pre = s.pre.map (· + 7) := by
  simp only [Short.pre, Short.step, List.map_append]
  have hf : ∀ x ∈ s.H0 ++ [s.h], FrameOK Q p x := by
    intro x hx; apply hF; simp only [Short.frame, List.mem_append, List.mem_cons] at hx ⊢
    tauto
  have h1 := edgesFrom_phi Q p hQ 0 (s.H0 ++ [s.h]) (Or.inl (by omega)) hf
    (fun e he => hE e (by simp only [Short.pre, List.mem_append]; exact Or.inl he))
  have h2 := edgesFrom_phi Q p hQ s.l s.L1 (hF _ (by simp [Short.frame]))
    (fun x hx => hF x (by simp [Short.frame, hx]))
    (fun e he => hE e (by simp only [Short.pre, List.mem_append]; exact Or.inr he))
  rw [phi_zero, List.map_append, List.map_cons, List.map_nil] at h1
  rw [h1, h2]

theorem Tail.pre_step (Q p c : ℕ) (hQ : 2 * p + 7 ≤ Q) (t : Tail)
    (hF : ∀ x ∈ t.frame, FrameOK Q p x) (hE : ∀ e ∈ t.pre, Q ≤ e + 3 + p) :
    (t.step c).pre = t.pre.map (· + 7) := by
  simp only [Tail.pre, Tail.step]
  have h1 := edgesFrom_phi Q p hQ 0 (t.H0 ++ [t.h]) (Or.inl (by omega)) hF hE
  rw [phi_zero, List.map_append, List.map_cons, List.map_nil] at h1
  exact h1


/-! ### Alternation -/

theorem altFrom_append (K d : ℕ) (a b : List ℕ) :
    AltFrom K d (a ++ b) ↔ AltFrom K d a ∧ AltFrom K (d + a.length) b := by
  induction a generalizing d with
  | nil => simp [AltFrom]
  | cons x xs ih =>
    simp only [List.cons_append, AltFrom, ih, List.length_cons]
    rw [show d + (xs.length + 1) = d + 1 + xs.length by omega]
    constructor
    · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, h3⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩

theorem altFrom_same {K K' : ℕ} {f : ℕ → ℕ} : ∀ {d d' : ℕ} {X : List ℕ},
    AltFrom K d X → (∀ x ∈ X, (x ≤ K ↔ f x ≤ K')) → d % 2 = d' % 2 →
    AltFrom K' d' (X.map f) := by
  intro d d' X h hf hd
  induction X generalizing d d' with
  | nil => trivial
  | cons x xs ih =>
    obtain ⟨h1, h2⟩ := h
    refine ⟨?_, ih h2 (fun y hy => hf y (by simp [hy])) (by omega)⟩
    have hx := hf x (by simp)
    by_cases h0 : d % 2 = 0
    · rw [if_pos h0] at h1; rw [if_pos (by omega)]; omega
    · rw [if_neg h0] at h1; rw [if_neg (by omega)]; omega

theorem altFrom_swap {K K' : ℕ} {f : ℕ → ℕ} : ∀ {d d' : ℕ} {X : List ℕ},
    AltFrom K d X → (∀ x ∈ X, (x ≤ K ↔ K' < f x)) → (d + 1) % 2 = d' % 2 →
    AltFrom K' d' (X.map f) := by
  intro d d' X h hf hd
  induction X generalizing d d' with
  | nil => trivial
  | cons x xs ih =>
    obtain ⟨h1, h2⟩ := h
    refine ⟨?_, ih h2 (fun y hy => hf y (by simp [hy])) (by omega)⟩
    have hx := hf x (by simp)
    by_cases h0 : d % 2 = 0
    · rw [if_pos h0] at h1; rw [if_neg (by omega)]; omega
    · rw [if_neg h0] at h1; rw [if_pos (by omega)]; omega

/-- Colour bookkeeping shared by the four arms. -/
structure Colour (q p K K' : ℕ) : Prop where
  hK : 3 ≤ K
  hKq : K + 4 + p ≤ q
  hK' : K' + K + p = q + 3

theorem Colour.frame {q p K K' : ℕ} (C : Colour q p K K') {x : ℕ} (hx : FrameOK q p x) :
    (x ≤ K ↔ phi x ≤ K') := by
  have := C.hK; have := C.hKq; have := C.hK'
  unfold FrameOK at hx; unfold phi; split <;> omega

theorem Colour.swap {q p K K' : ℕ} (C : Colour q p K K') {y : ℕ} (_h1 : 1 ≤ y)
    (h2 : y + p ≤ q) : (y ≤ K ↔ K' < (q + 4 - p) - y) := by
  have := C.hK; have := C.hKq; have := C.hK'
  omega

theorem Short.alt_step {q p K K' : ℕ} (C : Colour q p K K') (s : Short)
    (hA : AltFrom K 0 s.arm) (hF : ∀ x ∈ s.frame, FrameOK q p x)
    (hh : 1 ≤ s.h ∧ s.h + p ≤ q) (hl : 1 ≤ s.l ∧ s.l + p ≤ q)
    (hM : ∀ x ∈ s.M, 4 ≤ x ∧ x + 4 + p ≤ q) :
    AltFrom K' 0 (s.step (q + 4 - p)).arm := by
  have e1 : s.arm = s.H0 ++ ([s.h] ++ (s.M ++ ([s.l] ++ s.L1))) := by simp [Short.arm]
  have e2 : (s.step (q + 4 - p)).arm = s.H0.map phi ++ ([s.h].map phi ++
      ([s.h].map (q + 4 - p - ·) ++ (s.M.map (q + 4 - p - ·) ++ ([s.l].map (q + 4 - p - ·) ++
      ([s.l].map phi ++ s.L1.map phi))))) := by simp [Short.arm, Short.step]
  rw [e1] at hA
  rw [e2]
  simp only [altFrom_append, List.length_map, List.length_singleton] at hA ⊢
  obtain ⟨a1, a2, a3, a4, a5⟩ := hA
  have fH : ∀ x ∈ s.H0, FrameOK q p x := fun x hx => hF x (by simp [Short.frame, hx])
  have fh : FrameOK q p s.h := hF _ (by simp [Short.frame])
  have fl : FrameOK q p s.l := hF _ (by simp [Short.frame])
  have fL : ∀ x ∈ s.L1, FrameOK q p x := fun x hx => hF x (by simp [Short.frame, hx])
  refine ⟨altFrom_same a1 (fun x hx => C.frame (fH x hx)) rfl,
    altFrom_same a2 (fun x hx => by simp at hx; subst hx; exact C.frame fh) (by omega),
    altFrom_swap a2 (fun x hx => by simp at hx; subst hx; exact C.swap hh.1 hh.2) (by omega),
    altFrom_swap a3 (fun x hx => C.swap (by have := hM x hx; omega)
      (by have := hM x hx; omega)) (by omega),
    altFrom_swap a4 (fun x hx => by simp at hx; subst hx; exact C.swap hl.1 hl.2) (by omega),
    altFrom_same a4 (fun x hx => by simp at hx; subst hx; exact C.frame fl) (by omega),
    altFrom_same a5 (fun x hx => C.frame (fL x hx)) (by omega)⟩

theorem Tail.alt_step {q p K K' : ℕ} (C : Colour q p K K') (t : Tail)
    (hA : AltFrom K 0 t.arm) (hF : ∀ x ∈ t.frame, FrameOK q p x)
    (hh : 1 ≤ t.h ∧ t.h + p ≤ q) (hM : ∀ x ∈ t.M, 4 ≤ x ∧ x + 4 + p ≤ q) :
    AltFrom K' 0 (t.step (q + 4 - p)).arm := by
  have e1 : t.arm = t.H0 ++ ([t.h] ++ t.M) := by simp [Tail.arm]
  have e2 : (t.step (q + 4 - p)).arm = t.H0.map phi ++ ([t.h].map phi ++
      ([t.h].map (q + 4 - p - ·) ++ t.M.map (q + 4 - p - ·))) := by simp [Tail.arm, Tail.step]
  rw [e1] at hA
  rw [e2]
  simp only [altFrom_append, List.length_map, List.length_singleton] at hA ⊢
  obtain ⟨a1, a2, a3⟩ := hA
  have fH : ∀ x ∈ t.H0, FrameOK q p x := fun x hx => hF x (by simp [Tail.frame, hx])
  have fh : FrameOK q p t.h := hF _ (by simp [Tail.frame])
  refine ⟨altFrom_same a1 (fun x hx => C.frame (fH x hx)) rfl,
    altFrom_same a2 (fun x hx => by simp at hx; subst hx; exact C.frame fh) (by omega),
    altFrom_swap a2 (fun x hx => by simp at hx; subst hx; exact C.swap hh.1 hh.2) (by omega),
    altFrom_swap a3 (fun x hx => C.swap (by have := hM x hx; omega)
      (by have := hM x hx; omega)) (by omega)⟩


/-! ### Multiset bookkeeping -/

theorem Short.armEdges_perm (s : Short) : (armEdges s.arm).Perm (s.pre ++ s.res) := by
  rw [Short.armEdges_eq, Short.pre]
  rw [List.perm_iff_count]; intro a
  simp only [List.count_append]; omega

theorem Tail.armEdges_perm (t : Tail) : (armEdges t.arm).Perm (t.pre ++ t.res) := by
  rw [Tail.armEdges_eq, Tail.pre]

theorem range_map_succ (n : ℕ) : (List.range n).map (· + 1) = range' 1 n := by
  rw [List.range'_eq_map_range]; simp [Nat.add_comm]

theorem map_add_range' (a n k : ℕ) : (range' a n).map (· + k) = range' (a + k) n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    simp only [List.range'_succ, List.map_cons, ih]
    congr 2; omega

theorem nodup_explicit7 (q p : ℕ) (h : 2 * p + 7 ≤ q) :
    [1, 2, 3, q - p - 3, q - p - 2, q - p - 1, q - p].Nodup := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, List.nodup_nil, or_false,
    not_false_eq_true, and_true]
  omega

theorem lsum_arms (s0 s1 s2 : Short) (t : Tail) :
    lsum (arms s0 s1 s2 t) = Q s0 s1 s2 t := by
  simp [lsum, arms, Q]; omega

theorem lcut_arms (s0 s1 s2 : Short) (t : Tail) :
    lcut (arms s0 s1 s2 t) = s0.arm.length / 2 + s1.arm.length / 2 + s2.arm.length / 2 +
      t.arm.length / 2 := by
  simp [lcut, arms]; omega

theorem length_flatten_arms (s0 s1 s2 : Short) (t : Tail) :
    (arms s0 s1 s2 t).flatten.length = Q s0 s1 s2 t := by
  simp [arms, Q]; omega

theorem length_flatMap_arms (s0 s1 s2 : Short) (t : Tail) :
    ((arms s0 s1 s2 t).flatMap armEdges).length = Q s0 s1 s2 t := by
  simp [arms, Q, length_armEdges]; omega


theorem Short.frame_step (c : ℕ) (s : Short) : (s.step c).frame = s.frame.map phi := by
  simp [Short.frame, Short.step]

theorem Tail.frame_step (c : ℕ) (t : Tail) : (t.step c).frame = t.frame.map phi := by
  simp [Tail.frame, Tail.step]

theorem Short.mem_arm_of_frame {s : Short} {x : ℕ} (hx : x ∈ s.frame) : x ∈ s.arm := by
  simp only [Short.frame, Short.arm, List.mem_append, List.mem_cons] at hx ⊢; tauto

theorem Tail.mem_arm_of_frame {t : Tail} {x : ℕ} (hx : x ∈ t.frame) : x ∈ t.arm := by
  simp only [Tail.frame, Tail.arm, List.mem_append, List.mem_cons,
    List.not_mem_nil, or_false] at hx ⊢; tauto

/-- The band differences at the seven ports, in the port order of `Pat.ports`. -/
theorem band_explicit (q p : ℕ) (h : 2 * p + 7 ≤ q) :
    [1, 2, 3, q - p - 3, q - p - 2, q - p - 1, q - p].map (band (q + 4 - p)) =
      [q + 2 - p, q - p, q - 2 - p, q - p - 3, q - p - 1, q - p + 1, q - p + 3] := by
  simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (unfold band phi absDiff; split <;> omega)

theorem phi_explicit (q p : ℕ) (h : 2 * p + 7 ≤ q) :
    [1, 2, 3, q - p - 3, q - p - 2, q - p - 1, q - p].map phi =
      [1, 2, 3, q + 7 - p - 3, q + 7 - p - 2, q + 7 - p - 1, q + 7 - p] := by
  simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (unfold phi; split <;> omega)

theorem Short.mid_step {q p : ℕ} (s : Short) (hh : 1 ≤ s.h ∧ s.h + p ≤ q)
    (hl : 1 ≤ s.l ∧ s.l + p ≤ q) (hM : ∀ x ∈ s.M, 4 ≤ x ∧ x + 4 + p ≤ q) :
    ∀ x ∈ (s.step (q + 4 - p)).M, 4 ≤ x ∧ x + 4 + p ≤ q + 7 := by
  intro x hx
  simp only [Short.step, List.mem_map, List.mem_cons, List.mem_append, List.not_mem_nil,
    or_false] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  rcases hy with rfl | hy | rfl
  · omega
  · have := hM y hy; omega
  · omega

theorem Tail.mid_step {q p : ℕ} (t : Tail) (hh : 1 ≤ t.h ∧ t.h + p ≤ q)
    (hM : ∀ x ∈ t.M, 4 ≤ x ∧ x + 4 + p ≤ q) :
    ∀ x ∈ (t.step (q + 4 - p)).M, 4 ≤ x ∧ x + 4 + p ≤ q + 7 := by
  intro x hx
  simp only [Tail.step, List.mem_map, List.mem_cons] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  rcases hy with rfl | hy
  · omega
  · have := hM y hy; omega

/-- **R10 §6, one half step.**  The balanced entry invariant is preserved. -/
theorem Pat.step {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) :
    Pat p (s0.step (Q s0 s1 s2 t + 4 - p)) (s1.step (Q s0 s1 s2 t + 4 - p))
      (s2.step (Q s0 s1 s2 t + 4 - p)) (t.step (Q s0 s1 s2 t + 4 - p)) := by
  obtain ⟨hal, big, hfr, hmid, hports, hpre, hpar⟩ := h
  have hQdef : Q s0 s1 s2 t = s0.arm.length + s1.arm.length + s2.arm.length + t.arm.length := rfl
  generalize hq : Q s0 s1 s2 t = q at big hfr hmid hports hpre hQdef
  have l0 := s0.length_arm; have l1 := s1.length_arm; have l2 := s2.length_arm
  have l3 := t.length_arm
  set c := q + 4 - p with hc
  have hQ' : Q (s0.step c) (s1.step c) (s2.step c) (t.step c) = q + 7 := by
    simp only [Q, Short.length_step, Tail.length_step]; omega
  -- vertex facts
  have V := hal.verts
  rw [lsum_arms, hq] at V
  have hVle : ∀ x ∈ (arms s0 s1 s2 t).flatten, x ≤ q := fun x hx => by
    have := V.subset (List.mem_cons_of_mem 0 hx); simp at this; omega
  have hFok : ∀ x ∈ s0.frame ++ s1.frame ++ s2.frame ++ t.frame, FrameOK q p x := by
    intro x hx
    refine (hfr x hx).elim Or.inl (fun h' => Or.inr ⟨h', hVle x ?_⟩)
    simp only [List.mem_append] at hx
    simp only [arms, List.flatten_cons, List.flatten_nil, List.append_nil, List.mem_append]
    rcases hx with ((hx | hx) | hx) | hx
    · exact Or.inl (Short.mem_arm_of_frame hx)
    · exact Or.inr (Or.inl (Short.mem_arm_of_frame hx))
    · exact Or.inr (Or.inr (Or.inl (Short.mem_arm_of_frame hx)))
    · exact Or.inr (Or.inr (Or.inr (Tail.mem_arm_of_frame hx)))
  have hP : ∀ x ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h],
      (1 ≤ x ∧ x ≤ 3) ∨ (q ≤ x + p + 3 ∧ x + p ≤ q) := by
    intro x hx
    have := hports.subset hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at this
    omega
  have hP' : ∀ x ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h], 1 ≤ x ∧ x + p ≤ q := by
    intro x hx; have := hP x hx; omega
  have pt : ∀ x, x ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] → 1 ≤ x ∧ x + p ≤ q := hP'
  have p0h := pt s0.h (by simp); have p0l := pt s0.l (by simp)
  have p1h := pt s1.h (by simp); have p1l := pt s1.l (by simp)
  have p2h := pt s2.h (by simp); have p2l := pt s2.l (by simp)
  have p3h := pt t.h (by simp)
  have hM0 : ∀ x ∈ s0.M, 4 ≤ x ∧ x + 4 + p ≤ q := fun x hx => hmid x (by simp [hx])
  have hM1 : ∀ x ∈ s1.M, 4 ≤ x ∧ x + 4 + p ≤ q := fun x hx => hmid x (by simp [hx])
  have hM2 : ∀ x ∈ s2.M, 4 ≤ x ∧ x + 4 + p ≤ q := fun x hx => hmid x (by simp [hx])
  have hM3 : ∀ x ∈ t.M, 4 ≤ x ∧ x + 4 + p ≤ q := fun x hx => hmid x (by simp [hx])
  have hF0 : ∀ x ∈ s0.frame, FrameOK q p x := fun x hx => hFok x (by simp [hx])
  have hF1 : ∀ x ∈ s1.frame, FrameOK q p x := fun x hx => hFok x (by simp [hx])
  have hF2 : ∀ x ∈ s2.frame, FrameOK q p x := fun x hx => hFok x (by simp [hx])
  have hF3 : ∀ x ∈ t.frame, FrameOK q p x := fun x hx => hFok x (by simp [hx])
  have hPre : ∀ e ∈ s0.pre ++ s1.pre ++ s2.pre ++ t.pre, q ≤ e + 3 + p ∧ e ≤ q := by
    intro e he
    have := hpre.subset he
    rw [List.mem_range'_1] at this; omega
  have hE0 : ∀ e ∈ s0.pre, q ≤ e + 3 + p := fun e he => (hPre e (by simp [he])).1
  have hE1 : ∀ e ∈ s1.pre, q ≤ e + 3 + p := fun e he => (hPre e (by simp [he])).1
  have hE2 : ∀ e ∈ s2.pre, q ≤ e + 3 + p := fun e he => (hPre e (by simp [he])).1
  have hE3 : ∀ e ∈ t.pre, q ≤ e + 3 + p := fun e he => (hPre e (by simp [he])).1
  have Col : Colour q p (lcut (arms s0 s1 s2 t))
      (lcut (arms (s0.step c) (s1.step c) (s2.step c) (t.step c))) := by
    refine ⟨?_, ?_, ?_⟩ <;>
      simp only [lcut_arms, Short.length_step, Tail.length_step] <;> omega
  refine ⟨⟨?verts, ?edges, ?alt⟩, by rw [hQ']; omega, ?frame, ?mid, ?ports, ?pre, ?par⟩
  case alt =>
    intro a ha
    simp only [arms, List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with rfl | rfl | rfl | rfl
    · exact Short.alt_step Col s0 (hal.alt _ (by simp [arms])) hF0 p0h p0l hM0
    · exact Short.alt_step Col s1 (hal.alt _ (by simp [arms])) hF1 p1h p1l hM1
    · exact Short.alt_step Col s2 (hal.alt _ (by simp [arms])) hF2 p2h p2l hM2
    · exact Tail.alt_step Col t (hal.alt _ (by simp [arms])) hF3 p3h hM3
  case par =>
    simp only [Short.length_step]; omega
  case frame =>
    intro x hx
    rw [hQ']
    simp only [Short.frame_step, Tail.frame_step, ← List.map_append, List.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have := hFok y hy
    unfold FrameOK at this; unfold phi; split <;> omega
  case mid =>
    intro x hx
    rw [hQ']
    simp only [List.mem_append] at hx
    rcases hx with ((hx | hx) | hx) | hx
    · exact Short.mid_step s0 p0h p0l hM0 x hx
    · exact Short.mid_step s1 p1h p1l hM1 x hx
    · exact Short.mid_step s2 p2h p2l hM2 x hx
    · exact Tail.mid_step t p3h hM3 x hx
  case ports =>
    rw [hQ']
    have e : [(s0.step c).h, (s0.step c).l, (s1.step c).h, (s1.step c).l, (s2.step c).h,
        (s2.step c).l, (t.step c).h] = [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].map phi := rfl
    rw [e, ← phi_explicit q p big]
    exact hports.map phi
  case pre =>
    rw [hQ', Short.pre_step q p c big s0 hF0 hE0, Short.pre_step q p c big s1 hF1 hE1,
      Short.pre_step q p c big s2 hF2 hE2, Tail.pre_step q p c big t hF3 hE3,
      ← List.map_append, ← List.map_append, ← List.map_append]
    rw [show q + 7 - 3 - p = (q - 3 - p) + 7 by omega, ← map_add_range']
    exact hpre.map _
  case verts =>
    rw [lsum_arms, hQ', List.range_eq_range']
    have VS : (0 :: (arms s0 s1 s2 t).flatten).Perm
        ((0 :: (s0.frame ++ s1.frame ++ s2.frame ++ t.frame)) ++ (s0.M ++ s1.M ++ s2.M ++ t.M)) := by
      rw [List.perm_iff_count]; intro a
      simp only [arms, Short.arm, Tail.arm, Short.frame, Tail.frame, List.flatten_cons,
        List.flatten_nil, List.append_nil, List.count_cons, List.count_append, List.cons_append,
        List.count_nil]
      omega
    have ND := (VS.symm.trans V).nodup_iff.2 List.nodup_range
    obtain ⟨ndF, ndMid, -⟩ := List.nodup_append.1 ND
    have ndP : [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].Nodup :=
      hports.nodup_iff.2 (nodup_explicit7 q p big)
    have ndPM : ([s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] ++ (s0.M ++ s1.M ++ s2.M ++ t.M)).Nodup :=
      List.nodup_append.2 ⟨ndP, ndMid, fun a ha b hb => by
        have := hP a ha; have := hmid b hb; omega⟩
    have bPM : ∀ y ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] ++ (s0.M ++ s1.M ++ s2.M ++ t.M),
        1 ≤ y ∧ y + p ≤ q := by
      intro y hy
      rcases List.mem_append.1 hy with h' | h'
      · exact hP' y h'
      · have := hmid y h'; omega
    have bF : ∀ x ∈ 0 :: (s0.frame ++ s1.frame ++ s2.frame ++ t.frame), x = 0 ∨ FrameOK q p x := by
      intro x hx
      rcases List.mem_cons.1 hx with rfl | h'
      · exact Or.inl rfl
      · exact Or.inr (hFok x h')
    have W : ((0 :: (s0.frame ++ s1.frame ++ s2.frame ++ t.frame)).map phi ++
        ([s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] ++ (s0.M ++ s1.M ++ s2.M ++ t.M)).map
          (c - ·)).Nodup := by
      refine List.nodup_append.2 ⟨ndF.map phi_injective, ndPM.map_on (fun x hx y hy hxy => by
        have := bPM x hx; have := bPM y hy; omega), ?_⟩
      intro a ha b hb
      rw [List.mem_map] at ha hb
      obtain ⟨x, hx, rfl⟩ := ha
      obtain ⟨y, hy, rfl⟩ := hb
      have h1 := bF x hx; have h2 := bPM y hy
      unfold FrameOK at h1; unfold phi; split <;> omega
    have VS' : (0 :: (arms (s0.step c) (s1.step c) (s2.step c) (t.step c)).flatten).Perm
        ((0 :: (s0.frame ++ s1.frame ++ s2.frame ++ t.frame)).map phi ++
          ([s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] ++ (s0.M ++ s1.M ++ s2.M ++ t.M)).map
            (c - ·)) := by
      rw [List.perm_iff_count]; intro a
      simp only [arms, Short.arm, Tail.arm, Short.step, Tail.step, Short.frame, Tail.frame,
        List.flatten_cons, List.flatten_nil, List.append_nil, List.map_cons, List.map_append,
        List.map_nil, List.count_cons, List.count_append, List.cons_append, List.nil_append,
        List.count_nil, phi_zero]
      omega
    apply perm_range'_of_nodup (VS'.nodup_iff.2 W)
    · intro x hx
      rcases List.mem_append.1 (VS'.subset hx) with h' | h'
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 h'
        have := bF y hy; unfold FrameOK at this; unfold phi; split <;> omega
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 h'
        have := bPM y hy; omega
    · simp only [List.length_cons, length_flatten_arms, hQ']; omega
  case edges =>
    rw [lsum_arms, hQ', range_map_succ]
    have E := hal.edges
    rw [lsum_arms, hq, range_map_succ] at E
    have ES : ((arms s0 s1 s2 t).flatMap armEdges).Perm
        ((s0.pre ++ s1.pre ++ s2.pre ++ t.pre) ++ (s0.res ++ s1.res ++ s2.res ++ t.res)) := by
      have e : (arms s0 s1 s2 t).flatMap armEdges =
          ((armEdges s0.arm ++ armEdges s1.arm) ++ armEdges s2.arm) ++ armEdges t.arm := by
        simp [arms]
      rw [e]
      refine (((s0.armEdges_perm.append s1.armEdges_perm).append s2.armEdges_perm).append
        t.armEdges_perm).trans ?_
      rw [List.perm_iff_count]; intro a; simp only [List.count_append]; omega
    have NDE := (ES.symm.trans E).nodup_iff.2 List.nodup_range'
    obtain ⟨ndPre, ndRes, dPR⟩ := List.nodup_append.1 NDE
    have bRes : ∀ x ∈ s0.res ++ s1.res ++ s2.res ++ t.res, 1 ≤ x ∧ x + 4 + p ≤ q := by
      intro x hx
      have h1 := (ES.symm.trans E).subset (List.mem_append_right _ hx)
      rw [List.mem_range'_1] at h1
      by_contra hcon
      have hx' : x ∈ s0.pre ++ s1.pre ++ s2.pre ++ t.pre :=
        hpre.mem_iff.2 (by rw [List.mem_range'_1]; omega)
      exact dPR x hx' x hx rfl
    have hB : ([s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].map (band c)).Perm
        [q + 2 - p, q - p, q - 2 - p, q - p - 3, q - p - 1, q - p + 1, q - p + 3] := by
      rw [← band_explicit q p big]; exact hports.map _
    have ndB : ([s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].map (band c)).Nodup := by
      refine hB.nodup_iff.2 ?_
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, List.nodup_nil, or_false,
        not_false_eq_true, and_true]
      omega
    have bB : ∀ x ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].map (band c),
        q ≤ x + p + 3 ∧ x + p ≤ q + 3 := by
      intro x hx
      have := hB.subset hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at this
      omega
    have le0 : ∀ x ∈ s0.M, x ≤ c := fun x hx => by have := hM0 x hx; omega
    have le1 : ∀ x ∈ s1.M, x ≤ c := fun x hx => by have := hM1 x hx; omega
    have le2 : ∀ x ∈ s2.M, x ≤ c := fun x hx => by have := hM2 x hx; omega
    have le3 : ∀ x ∈ t.M, x ≤ c := fun x hx => by have := hM3 x hx; omega
    have ES' : ((arms (s0.step c) (s1.step c) (s2.step c) (t.step c)).flatMap armEdges).Perm
        ((s0.pre ++ s1.pre ++ s2.pre ++ t.pre).map (· + 7) ++
          ((s0.res ++ s1.res ++ s2.res ++ t.res) ++
            [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h].map (band c))) := by
      have e : (arms (s0.step c) (s1.step c) (s2.step c) (t.step c)).flatMap armEdges =
          ((armEdges (s0.step c).arm ++ armEdges (s1.step c).arm) ++ armEdges (s2.step c).arm) ++
            armEdges (t.step c).arm := by
        simp [arms]
      rw [e]
      refine (((((s0.step c).armEdges_perm.append (s1.step c).armEdges_perm).append
        (s2.step c).armEdges_perm).append (t.step c).armEdges_perm).trans ?_)
      rw [Short.pre_step q p c big s0 hF0 hE0, Short.pre_step q p c big s1 hF1 hE1,
        Short.pre_step q p c big s2 hF2 hE2, Tail.pre_step q p c big t hF3 hE3,
        Short.res_step c s0 (by omega) (by omega) le0, Short.res_step c s1 (by omega) (by omega) le1,
        Short.res_step c s2 (by omega) (by omega) le2, Tail.res_step c t (by omega) le3]
      rw [List.perm_iff_count]; intro a
      simp only [List.count_append, List.map_append, List.map_cons, List.map_nil, List.count_cons,
        List.count_nil]
      omega
    apply perm_range'_of_nodup ((ES'.nodup_iff).2 ?_)
    · intro x hx
      rcases List.mem_append.1 (ES'.subset hx) with h' | h'
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 h'
        have := hPre y hy; omega
      · rcases List.mem_append.1 h' with h'' | h''
        · have := bRes x h''; omega
        · have := bB x h''; omega
    · rw [length_flatMap_arms, hQ']
    · refine List.nodup_append.2 ⟨ndPre.map (fun a b hab => by simpa using hab),
        List.nodup_append.2 ⟨ndRes, ndB, fun a ha b hb => by
          have := bRes a ha; have := bB b hb; omega⟩, ?_⟩
      intro a ha b hb
      obtain ⟨y, hy, rfl⟩ := List.mem_map.1 ha
      have := hPre y hy
      rcases List.mem_append.1 hb with h' | h'
      · have := bRes b h'; omega
      · have := bB b h'; omega


/-! ### Iteration and the tail leaf -/

/-- The tail's leaf label. -/
def Tail.leaf (t : Tail) : ℕ := t.M.getLastD t.h

theorem getLastD_map (f : ℕ → ℕ) : ∀ (M : List ℕ) (h : ℕ), (M.map f).getLastD (f h) = f (M.getLastD h)
  | [], _ => rfl
  | x :: xs, _ => by simp only [List.map_cons, List.getLastD_cons]; exact getLastD_map f xs x

theorem Tail.leaf_mem (t : Tail) : t.leaf ∈ t.h :: t.M := List.getLastD_mem_cons

theorem Tail.arm_getLast (t : Tail) : t.arm.getLast? = some t.leaf := by
  simp only [Tail.arm, Tail.leaf, List.getLast?_append, List.getLast?_cons]
  simp [List.getLastD_eq_getLast?]

theorem Tail.leaf_step (c : ℕ) (t : Tail) : (t.step c).leaf = c - t.leaf := by
  simp only [Tail.leaf, Tail.step, List.map_cons, List.getLastD_cons]
  exact getLastD_map (c - ·) t.M t.h

/-- Leaf distance from the cut, as in Ariadne's `boundaryDistance`. -/
def tailDist (s0 s1 s2 : Short) (t : Tail) : ℕ :=
  boundaryDistance (lcut (arms s0 s1 s2 t)) t.leaf

theorem Pat.tailDist_step {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) :
    tailDist (s0.step (Q s0 s1 s2 t + 4 - p)) (s1.step (Q s0 s1 s2 t + 4 - p))
      (s2.step (Q s0 s1 s2 t + 4 - p)) (t.step (Q s0 s1 s2 t + 4 - p)) = tailDist s0 s1 s2 t := by
  obtain ⟨-, big, -, hmid, hports, -, hpar⟩ := h
  have l0 := s0.length_arm; have l1 := s1.length_arm; have l2 := s2.length_arm
  have l3 := t.length_arm
  have hQdef : Q s0 s1 s2 t = s0.arm.length + s1.arm.length + s2.arm.length + t.arm.length := rfl
  have hy : 1 ≤ t.leaf ∧ t.leaf + p ≤ Q s0 s1 s2 t := by
    rcases List.mem_cons.1 t.leaf_mem with h' | h'
    · have := hports.subset (show t.h ∈ [s0.h, s0.l, s1.h, s1.l, s2.h, s2.l, t.h] by simp)
      simp only [List.mem_cons, List.not_mem_nil, or_false] at this; omega
    · have := hmid t.leaf (by simp [h']); omega
  unfold tailDist boundaryDistance
  rw [Tail.leaf_step]
  simp only [lcut_arms, Short.length_step, Tail.length_step]
  split <;> split <;> omega

/-- `s` half steps. -/
def iter (p : ℕ) : ℕ → Short × Short × Short × Tail → Short × Short × Short × Tail
  | 0, x => x
  | n + 1, x =>
    let y := iter p n x
    let c := Q y.1 y.2.1 y.2.2.1 y.2.2.2 + 4 - p
    (y.1.step c, y.2.1.step c, y.2.2.1.step c, y.2.2.2.step c)

/-- **R10 §6, any number of half steps.**  From one balanced-entry source
`(a,b,c,n)` one gets `(a+2s,b+2s,c+2s,n+s)` with the same tail leaf distance. -/
theorem Pat.iter {p : ℕ} {s0 s1 s2 : Short} {t : Tail} (h : Pat p s0 s1 s2 t) (n : ℕ) :
    let y := iter p n (s0, s1, s2, t)
    Pat p y.1 y.2.1 y.2.2.1 y.2.2.2 ∧
      y.1.arm.length = s0.arm.length + 2 * n ∧ y.2.1.arm.length = s1.arm.length + 2 * n ∧
      y.2.2.1.arm.length = s2.arm.length + 2 * n ∧ y.2.2.2.arm.length = t.arm.length + n ∧
      tailDist y.1 y.2.1 y.2.2.1 y.2.2.2 = tailDist s0 s1 s2 t := by
  induction n with
  | zero => exact ⟨h, rfl, rfl, rfl, rfl, rfl⟩
  | succ n ih =>
    obtain ⟨hp, e0, e1, e2, e3, ed⟩ := ih
    refine ⟨hp.step, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [AlphaSupply.Half.iter, Short.length_step]; omega
    · simp only [AlphaSupply.Half.iter, Short.length_step]; omega
    · simp only [AlphaSupply.Half.iter, Short.length_step]; omega
    · simp only [AlphaSupply.Half.iter, Tail.length_step]; omega
    · simp only [AlphaSupply.Half.iter]; rw [hp.tailDist_step]; exact ed

end AlphaSupply.Half
