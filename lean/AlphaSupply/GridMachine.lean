import AlphaSupply.Grid
import Mathlib.Tactic.Ring

/-!
# Translation-invariant grid parts (R10 entries, pumps, terminals)

A *forest state* is a list of paths in the physical grid.  A hub path lists the
vertices after the hub `r 0`; a free path starts at a fixed leaf of a component
not yet joined to the hub.  `Inv U V E ps`: the vertices of all paths are the rows
`1..U` and columns `0..V`, each once, and the `E` cells (consecutive pairs, hub
edges included) have sums `0..E-1`.

A *part* (entry, pump or terminal of R10) is a list of actions in *local*
coordinates relative to the current frame `(U, V)`: keep a path, extend it by a
body, or join it through a body to the reversed next (free) path.  The `Port`
shape records, relative to the frame, the last vertex of each path.
`Valid σ u v k acts sh sh'` is a finite, decidable statement about the local
data only: the bodies use the new rows `1..u` and columns `1..v` once each, the
`k` new local cells have sums `σ .. σ+k-1`, and the new ports form `sh'`.

`apply_inv` (proved once) shows that applying a valid part in any frame `(U, V)`
with `E = U + V + σ` preserves the invariant; `iterate_inv` iterates a pump.
-/
namespace AlphaSupply.Grid
open Ariadne

structure Path where
  root : Bool
  vs : List GV
deriving DecidableEq, Repr

def Path.full (p : Path) : List GV := if p.root then .r 0 :: p.vs else p.vs

structure Inv (U V E : ℕ) (ps : List Path) : Prop where
  rows : (rowsOf (ps.flatMap Path.vs)).Perm (rng 1 U)
  cols : (colsOf (ps.flatMap Path.vs)).Perm (rng 0 (V + 1))
  sums : (ps.flatMap fun p => csums p.full).Perm ((rng 0 E).map some)

instance (U V E : ℕ) (ps : List Path) : Decidable (Inv U V E ps) :=
  decidable_of_iff ((rowsOf (ps.flatMap Path.vs)).Perm (rng 1 U) ∧
      (colsOf (ps.flatMap Path.vs)).Perm (rng 0 (V + 1)) ∧
      (ps.flatMap fun p => csums p.full).Perm ((rng 0 E).map some))
    ⟨fun ⟨a, b, c⟩ => ⟨a, b, c⟩, fun ⟨a, b, c⟩ => ⟨a, b, c⟩⟩

structure Port where
  root : Bool
  port : Option GV
deriving DecidableEq, Repr

def PortOK (U V : ℤ) (p : Path) (s : Port) : Prop :=
  p.root = s.root ∧ ∀ g ∈ s.port, p.vs.getLast? = some (g.shift U V)

def ShapeOK (U V : ℤ) : List Path → List Port → Prop
  | [], [] => True
  | p :: ps, s :: ss => PortOK U V p s ∧ ShapeOK U V ps ss
  | _, _ => False

instance (U V : ℤ) (p : Path) (s : Port) : Decidable (PortOK U V p s) := by
  unfold PortOK; infer_instance

instance (U V : ℤ) : ∀ (ps : List Path) (ss : List Port), Decidable (ShapeOK U V ps ss)
  | [], [] => isTrue trivial
  | [], _ :: _ => isFalse id
  | _ :: _, [] => isFalse id
  | p :: ps, s :: ss =>
    have := instDecidableShapeOK U V ps ss
    decidable_of_iff (PortOK U V p s ∧ ShapeOK U V ps ss) (by simp [ShapeOK])

inductive Act where
  | keep
  | ext (b : List GV)
  | join (b : List GV)
deriving DecidableEq, Repr

/-- Apply a part (in local coordinates) in the frame `(U, V)`. -/
def apply (U V : ℤ) : List Act → List Path → List Path
  | [], _ => []
  | .keep :: as, p :: ps => p :: apply U V as ps
  | .ext b :: as, p :: ps => ⟨p.root, p.vs ++ b.map (GV.shift U V)⟩ :: apply U V as ps
  | .join b :: as, p :: q :: ps =>
      ⟨p.root, p.vs ++ b.map (GV.shift U V) ++ q.vs.reverse⟩ :: apply U V as ps
  | _, _ => []

def bodies : List Act → List GV
  | [] => []
  | .keep :: as => bodies as
  | .ext b :: as => b ++ bodies as
  | .join b :: as => b ++ bodies as

/-- Local new cells and the new port shape (relative to the new frame). -/
def step (u v : ℤ) : List Act → List Port → Option (List (Option ℤ) × List Port)
  | [], [] => some ([], [])
  | .keep :: as, s :: ss =>
      (step u v as ss).map fun x => (x.1, ⟨s.root, s.port.map (GV.shift (-u) (-v))⟩ :: x.2)
  | .ext b :: as, s :: ss =>
      match s.port, b.getLast? with
      | some g, some e =>
          (step u v as ss).map fun x => (csums (g :: b) ++ x.1, ⟨s.root, some (e.shift (-u) (-v))⟩ :: x.2)
      | _, _ => none
  | .join b :: as, s :: t :: ss =>
      match s.port, t.port, t.root with
      | some g, some g', false =>
          (step u v as ss).map fun x => (csums (g :: b ++ [g']) ++ x.1, ⟨s.root, none⟩ :: x.2)
      | _, _, _ => none
  | _, _ => none

def StepOK (σ : ℤ) (k : ℕ) (sh' : List Port) : Option (List (Option ℤ) × List Port) → Prop
  | some x => x.2 = sh' ∧ x.1.Perm ((rng σ k).map some)
  | none => False

instance (σ : ℤ) (k : ℕ) (sh' : List Port) : DecidablePred (StepOK σ k sh')
  | some x => decidable_of_iff (x.2 = sh' ∧ x.1.Perm ((rng σ k).map some)) (by simp [StepOK])
  | none => isFalse id

/-- A part is valid from shape `sh` to shape `sh'`: purely local, decidable. -/
def Valid (σ : ℤ) (u v k : ℕ) (acts : List Act) (sh sh' : List Port) : Prop :=
  (rowsOf (bodies acts)).Perm (rng 1 u) ∧ (colsOf (bodies acts)).Perm (rng 1 v) ∧
    StepOK σ k sh' (step u v acts sh)

instance (σ : ℤ) (u v k : ℕ) (acts : List Act) (sh sh' : List Port) :
    Decidable (Valid σ u v k acts sh sh') := by unfold Valid; infer_instance

/-! ### List lemmas -/

theorem GV.shift_shift (g : GV) (a b c d : ℤ) : (g.shift a b).shift c d = g.shift (a + c) (b + d) := by
  cases g <;> simp [GV.shift] <;> omega

theorem cs_shift (U V : ℤ) (a b : GV) :
    cs (a.shift U V) (b.shift U V) = (cs a b).map (· + (U + V)) := by
  cases a <;> cases b <;> simp [cs, GV.shift, GV.isRow, GV.val] <;> omega

theorem csums_map_shift (U V : ℤ) : ∀ L : List GV,
    csums (L.map (GV.shift U V)) = (csums L).map (Option.map (· + (U + V)))
  | [] => rfl
  | [_] => rfl
  | a :: b :: t => by
    simp only [List.map_cons, csums, cs_shift]
    rw [← List.map_cons, csums_map_shift U V (b :: t)]

theorem csums_append_cons : ∀ (A : List GV) (x : GV) (R : List GV),
    csums (A ++ x :: R) = csums (A ++ [x]) ++ csums (x :: R)
  | [], _, _ => by simp [csums]
  | [a], x, R => by simp [csums]
  | a :: b :: t, x, R => by
    simp only [List.cons_append, csums]
    rw [← List.cons_append, csums_append_cons (b :: t) x R]
    simp [csums]

theorem csums_append_of_getLast : ∀ (X Y : List GV) (x : GV), X.getLast? = some x →
    csums (X ++ Y) = csums X ++ csums (x :: Y)
  | [], _, _, h => by simp at h
  | [a], Y, x, h => by
    simp at h; subst h
    cases Y <;> simp [csums]
  | a :: b :: t, Y, x, h => by
    have h' : (b :: t).getLast? = some x := by
      rw [List.getLast?_cons_cons] at h; exact h
    simp only [List.cons_append, csums]
    rw [← List.cons_append, csums_append_of_getLast (b :: t) Y x h']

theorem cs_comm (a b : GV) : cs a b = cs b a := by
  cases a <;> cases b <;> simp [cs, GV.isRow, GV.val, Int.add_comm]

theorem csums_reverse : ∀ L : List GV, csums L.reverse = (csums L).reverse
  | [] => rfl
  | [_] => rfl
  | a :: b :: t => by
    have hl : (b :: t).reverse.getLast? = some b := by simp
    rw [List.reverse_cons, csums_append_of_getLast _ _ b hl, csums_reverse (b :: t)]
    simp [csums, cs_comm]

theorem rng_append (a : ℤ) (n m : ℕ) : rng a n ++ rng (a + n) m = rng a (n + m) := by
  simp only [rng, List.range_add, List.map_append, List.map_map]
  congr 1; apply List.map_congr_left; intro i _; simp only [Function.comp]; push_cast; omega

theorem rng_map_add (a : ℤ) (n : ℕ) (U : ℤ) : (rng a n).map (· + U) = rng (a + U) n := by
  simp only [rng, List.map_map]; apply List.map_congr_left; intro i _
  simp only [Function.comp]; omega

theorem rowsOf_map_shift (U V : ℤ) (L : List GV) :
    rowsOf (L.map (GV.shift U V)) = (rowsOf L).map (· + U) := by
  induction L with
  | nil => rfl
  | cons g L ih => cases g <;> simp_all [rowsOf, rowOf, GV.shift]

theorem colsOf_map_shift (U V : ℤ) (L : List GV) :
    colsOf (L.map (GV.shift U V)) = (colsOf L).map (· + V) := by
  induction L with
  | nil => rfl
  | cons g L ih => cases g <;> simp_all [colsOf, colOf, GV.shift]

/-! ### Accounting for one part -/

theorem PortOK.full_last {U V : ℤ} {p : Path} {s : Port} {g : GV} (h : PortOK U V p s)
    (hg : s.port = some g) : p.full.getLast? = some (g.shift U V) := by
  have := h.2 g hg
  unfold Path.full
  split
  · cases hv : p.vs with
    | nil => simp [hv] at this
    | cons a t => rw [hv] at this; rw [List.getLast?_cons_cons]; exact this
  · exact this

theorem apply_acc (U V u v : ℤ) : ∀ (acts : List Act) (ps : List Path) (sh : List Port)
    (L : List (Option ℤ)) (sh' : List Port), ShapeOK U V ps sh → step u v acts sh = some (L, sh') →
    ((apply U V acts ps).flatMap Path.vs).Perm (ps.flatMap Path.vs ++ (bodies acts).map (GV.shift U V)) ∧
    ((apply U V acts ps).flatMap fun p => csums p.full).Perm
      ((ps.flatMap fun p => csums p.full) ++ L.map (Option.map (· + (U + V)))) ∧
    ShapeOK (U + u) (V + v) (apply U V acts ps) sh'
  | [], [], [], L, sh', _, hs => by
    simp [step] at hs; obtain ⟨rfl, rfl⟩ := hs; simp [apply, bodies, ShapeOK]
  | [], _ :: _, sh, _, _, h, hs => by
    cases sh <;> simp [step, ShapeOK] at h hs
  | [], [], _ :: _, _, _, h, _ => by simp [ShapeOK] at h
  | a :: as, [], sh, _, _, h, hs => by
    cases sh with
    | nil => cases a <;> simp [step] at hs
    | cons _ _ => simp [ShapeOK] at h
  | .keep :: as, p :: ps, s :: ss, L, sh', h, hs => by
    simp only [step, Option.map_eq_some_iff] at hs
    obtain ⟨⟨L1, S1⟩, h1, he⟩ := hs
    simp only [Prod.mk.injEq] at he; obtain ⟨rfl, rfl⟩ := he
    obtain ⟨ih1, ih2, ih3⟩ := apply_acc U V u v as ps ss L1 S1 h.2 h1
    refine ⟨?_, ?_, ?_⟩
    · simp only [apply, bodies, List.flatMap_cons, List.append_assoc]
      exact ih1.append_left _
    · simp only [apply, List.flatMap_cons, List.append_assoc]
      exact ih2.append_left _
    · refine ⟨⟨h.1.1, fun g hg => ?_⟩, ih3⟩
      rw [Option.mem_def, Option.map_eq_some_iff] at hg
      obtain ⟨g0, hg0, rfl⟩ := hg
      rw [h.1.2 g0 hg0, GV.shift_shift]; congr 2 <;> omega
  | .ext b :: as, p :: ps, s :: ss, L, sh', h, hs => by
    simp only [step] at hs
    split at hs
    · rename_i g e hg he
      simp only [Option.map_eq_some_iff] at hs
      obtain ⟨⟨L1, S1⟩, h1, hx⟩ := hs
      simp only [Prod.mk.injEq] at hx; obtain ⟨rfl, rfl⟩ := hx
      obtain ⟨ih1, ih2, ih3⟩ := apply_acc U V u v as ps ss L1 S1 h.2 h1
      have hfull : (Path.full ⟨p.root, p.vs ++ b.map (GV.shift U V)⟩) =
          p.full ++ b.map (GV.shift U V) := by
        simp [Path.full]; split <;> simp
      refine ⟨?_, ?_, ?_⟩
      · simp only [apply, bodies, List.flatMap_cons, List.map_append]
        apply List.perm_iff_count.2; intro a
        have := List.perm_iff_count.1 ih1 a
        simp only [List.count_append] at this ⊢; omega
      · simp only [apply, List.flatMap_cons]
        rw [hfull, csums_append_of_getLast _ _ _ (h.1.full_last hg), ← List.map_cons,
          csums_map_shift, List.map_append]
        apply List.perm_iff_count.2; intro a
        have := List.perm_iff_count.1 ih2 a
        simp only [List.count_append] at this ⊢; omega
      · refine ⟨⟨h.1.1, fun g' hg' => ?_⟩, ih3⟩
        rw [Option.mem_def, Option.some.injEq] at hg'; subst hg'
        simp only [List.getLast?_append, List.getLast?_map, he, Option.map_some, Option.some_or]
        rw [GV.shift_shift]; congr 2 <;> omega
    · simp at hs
  | .join b :: as, [p], s :: ss, L, sh', h, hs => by
    cases ss with
    | nil => simp [step] at hs
    | cons t ss => simp [ShapeOK] at h
  | .join b :: as, p :: q :: ps, [s], L, sh', h, hs => by simp [ShapeOK] at h
  | .join b :: as, p :: q :: ps, s :: t :: ss, L, sh', h, hs => by
    simp only [step] at hs
    split at hs
    · rename_i g g' hg hg' ht
      simp only [Option.map_eq_some_iff] at hs
      obtain ⟨⟨L1, S1⟩, h1, hx⟩ := hs
      simp only [Prod.mk.injEq] at hx; obtain ⟨rfl, rfl⟩ := hx
      obtain ⟨ih1, ih2, ih3⟩ := apply_acc U V u v as ps ss L1 S1 h.2.2 h1
      have hq : q.root = false := by rw [h.2.1.1]; exact ht
      have hqv : q.vs.getLast? = some (g'.shift U V) := h.2.1.2 g' hg'
      obtain ⟨R, hR⟩ : ∃ R, q.vs.reverse = g'.shift U V :: R := by
        cases hrv : q.vs.reverse with
        | nil => simp at hrv; simp [hrv] at hqv
        | cons x R =>
          have : q.vs.reverse.head? = some (g'.shift U V) := by
            rw [List.head?_reverse]; exact hqv
          rw [hrv] at this; simp at this; exact ⟨R, by rw [this]⟩
      have hfull : (Path.full ⟨p.root, p.vs ++ b.map (GV.shift U V) ++ q.vs.reverse⟩) =
          p.full ++ (b.map (GV.shift U V) ++ q.vs.reverse) := by
        simp [Path.full]; split <;> simp
      have hqf : q.full = q.vs := by simp [Path.full, hq]
      refine ⟨?_, ?_, ?_⟩
      · simp only [apply, bodies, List.flatMap_cons, List.map_append]
        apply List.perm_iff_count.2; intro a
        have := List.perm_iff_count.1 ih1 a
        simp only [List.count_append, List.count_reverse] at this ⊢; omega
      · simp only [apply, List.flatMap_cons]
        rw [hfull, csums_append_of_getLast _ _ _ (h.1.full_last hg), hR,
          ← List.cons_append, csums_append_cons, ← hR, csums_reverse, hqf]
        have e1 : (g.shift U V :: b.map (GV.shift U V) ++ [g'.shift U V]) =
            (g :: b ++ [g']).map (GV.shift U V) := by simp
        rw [e1, csums_map_shift, List.map_append]
        apply List.perm_iff_count.2; intro a
        have := List.perm_iff_count.1 ih2 a
        simp only [List.count_append, List.count_reverse] at this ⊢; omega
      · exact ⟨⟨h.1.1, fun _ hn => by simp at hn⟩, ih3⟩
    · simp at hs
  | .keep :: _, _ :: _, [], _, _, h, _ => by simp [ShapeOK] at h
  | .ext _ :: _, _ :: _, [], _, _, h, _ => by simp [ShapeOK] at h
  | .join _ :: _, _ :: _, [], _, _, h, _ => by simp [ShapeOK] at h

/-! ### One part, iterated pumps -/

theorem apply_inv {U V E u v k : ℕ} {σ : ℤ} {ps : List Path} {sh sh' : List Port}
    {acts : List Act} (hI : Inv U V E ps) (hS : ShapeOK U V ps sh) (hE : (E : ℤ) = U + V + σ)
    (hv : Valid σ u v k acts sh sh') :
    Inv (U + u) (V + v) (E + k) (apply U V acts ps) ∧
      ShapeOK ((U + u : ℕ) : ℤ) ((V + v : ℕ) : ℤ) (apply U V acts ps) sh' := by
  obtain ⟨hr, hc, hst⟩ := hv
  cases hx : step u v acts sh with
  | none => rw [hx] at hst; exact hst.elim
  | some x =>
    obtain ⟨L, S⟩ := x
    rw [hx] at hst
    obtain ⟨rfl, hL⟩ := hst
    obtain ⟨a1, a2, a3⟩ := apply_acc U V u v acts ps sh L S hS hx
    refine ⟨⟨?_, ?_, ?_⟩, by push_cast; exact a3⟩
    · refine (a1.filterMap _).trans ?_
      rw [← rowsOf, rowsOf_append, rowsOf_map_shift]
      refine (hI.rows.append ((hr.map _))).trans ?_
      rw [rng_map_add, show (1 : ℤ) + U = 1 + (U : ℕ) by rfl, rng_append]
    · refine (a1.filterMap _).trans ?_
      rw [← colsOf, colsOf_append, colsOf_map_shift]
      refine (hI.cols.append ((hc.map _))).trans ?_
      rw [rng_map_add, show (1 : ℤ) + V = 0 + ((V + 1 : ℕ) : ℤ) by push_cast; omega, rng_append,
        show V + 1 + v = V + v + 1 by omega]
    · refine a2.trans (hI.sums.append (hL.map _)) |>.trans ?_
      rw [List.map_map, show (Option.map (· + ((U : ℤ) + V)) ∘ some) = some ∘ (· + ((U : ℤ) + V))
        from rfl, ← List.map_map, rng_map_add, show σ + (U + V) = 0 + (E : ℤ) by omega,
        ← List.map_append, rng_append]

/-- `h` pumps of one part in successive frames. -/
def pumpN (acts : List Act) (u v : ℕ) : ℕ → ℕ → ℕ → List Path → List Path
  | 0, _, _, ps => ps
  | h + 1, U, V, ps => pumpN acts u v h (U + u) (V + v) (apply U V acts ps)

theorem pumpN_inv {acts : List Act} {u v : ℕ} {σ : ℤ} {sh : List Port}
    (hv : Valid σ u v (u + v) acts sh sh) :
    ∀ (h U V E : ℕ) (ps : List Path), Inv U V E ps → ShapeOK U V ps sh → (E : ℤ) = U + V + σ →
      Inv (U + h * u) (V + h * v) (E + h * (u + v)) (pumpN acts u v h U V ps) ∧
        ShapeOK ((U + h * u : ℕ) : ℤ) ((V + h * v : ℕ) : ℤ) (pumpN acts u v h U V ps) sh
  | 0, U, V, E, ps, hI, hS, _ => by simpa [pumpN] using ⟨hI, hS⟩
  | h + 1, U, V, E, ps, hI, hS, hE => by
    obtain ⟨hI', hS'⟩ := apply_inv hI hS hE hv
    have := pumpN_inv hv h (U + u) (V + v) (E + (u + v)) _ hI' hS' (by push_cast; omega)
    simp only [pumpN]
    rw [show U + (h + 1) * u = U + u + h * u by ring, show V + (h + 1) * v = V + v + h * v by ring,
      show E + (h + 1) * (u + v) = E + (u + v) + h * (u + v) by ring]
    exact this

/-! ### Lengths and roots -/

def lens (ps : List Path) : List ℕ := ps.map fun p => p.vs.length

def alen : List Act → List ℕ → List ℕ
  | [], _ => []
  | .keep :: as, l :: ls => l :: alen as ls
  | .ext b :: as, l :: ls => (l + b.length) :: alen as ls
  | .join b :: as, l :: m :: ls => (l + b.length + m) :: alen as ls
  | _, _ => []

theorem lens_apply (U V : ℤ) : ∀ (acts : List Act) (ps : List Path),
    lens (apply U V acts ps) = alen acts (lens ps)
  | [], _ => rfl
  | .keep :: as, [] => rfl
  | .keep :: as, p :: ps => by simp [apply, alen, lens] at *; exact lens_apply U V as ps
  | .ext b :: as, [] => rfl
  | .ext b :: as, p :: ps => by simp [apply, alen, lens] at *; exact lens_apply U V as ps
  | .join b :: as, [] => rfl
  | .join b :: as, [_] => rfl
  | .join b :: as, p :: q :: ps => by
    simp [apply, alen, lens] at *; refine ⟨by omega, lens_apply U V as ps⟩

theorem lens_pumpN (acts : List Act) (u v : ℕ) : ∀ (h U V : ℕ) (ps : List Path),
    lens (pumpN acts u v h U V ps) = (alen acts)^[h] (lens ps)
  | 0, _, _, _ => rfl
  | h + 1, U, V, ps => by
    simp only [pumpN, Function.iterate_succ, Function.comp]
    rw [lens_pumpN acts u v h, lens_apply]

theorem ShapeOK.roots {U V : ℤ} : ∀ {ps : List Path} {sh : List Port}, ShapeOK U V ps sh →
    sh.all (fun s => s.root) = true → ∀ p ∈ ps, p.root = true
  | [], [], _, _ => by simp
  | p :: ps, s :: ss, h, hr => by
    simp only [List.all_cons, Bool.and_eq_true] at hr
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · rw [h.1.1]; exact hr.1
    · exact ShapeOK.roots h.2 hr.2 x hx
  | [], _ :: _, h, _ => h.elim
  | _ :: _, [], h, _ => h.elim

/-! ### From a closed forest to an α-labeling with a C4 tail -/

theorem Inv.spider {U V : ℕ} {ps : List Path} (hI : Inv U V (U + V + 1) ps)
    (hr : ∀ p ∈ ps, p.root = true) : Spider U V (ps.map Path.vs) := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [List.flatMap] using hI.rows
  · simpa [List.flatMap] using hI.cols
  · have : (ps.map Path.vs).flatMap (fun a => csums (.r 0 :: a)) = ps.flatMap fun p => csums p.full := by
      rw [List.flatMap_map]; apply List.flatMap_congr; intro p hp; simp [Path.full, hr p hp]
    rw [this]; exact hI.sums

/-- Boundary distance of a tail port `r (-d)` or `c (-d)`. -/
def pdist : GV → ℕ
  | .r x => (-x).toNat
  | .c y => (-y).toNat

def PortIn (U V : ℕ) : GV → Prop
  | .r x => x ≤ 0 ∧ -x ≤ U
  | .c y => y ≤ 0 ∧ -y ≤ V

instance (U V : ℕ) (g : GV) : Decidable (PortIn U V g) := by cases g <;> unfold PortIn <;> infer_instance

theorem tail_dist {U V : ℕ} {g : GV} (hg : PortIn U V g) :
    boundaryDistance U (label (U + V + 1) (g.shift U V)) = pdist g := by
  cases g <;> simp only [PortIn] at hg <;> simp only [boundaryDistance, label, GV.shift, pdist] <;>
    split <;> omega

/-- **Closed four-path forest ⇒ α-labeling, with any admissible C4 tail increment.** -/
theorem alpha4 {U V : ℕ} {p0 p1 p2 p3 : Path} {s0 s1 s2 s3 : Port} {g : GV}
    (hI : Inv U V (U + V + 1) [p0, p1, p2, p3]) (hS : ShapeOK U V [p0, p1, p2, p3] [s0, s1, s2, s3])
    (hr : [s0, s1, s2, s3].all (fun s => s.root) = true) (hg : s3.port = some g)
    (hin : PortIn U V g) (M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M (pdist g)) :
    Alpha ![p0.vs.length, p1.vs.length, p2.vs.length, p3.vs.length + M] := by
  have hsp := hI.spider (hS.roots hr)
  have hl := hsp.lalpha
  have hlast : p3.vs.getLast? = some (g.shift U V) := hS.2.2.2.1.2 g hg
  have hne : p3.vs ≠ [] := by intro h; simp [h] at hlast
  have hsrc : Plain.Src (p0.vs.map (label (U + V + 1))) (p1.vs.map (label (U + V + 1)))
      (p2.vs.map (label (U + V + 1))) (p3.vs.map (label (U + V + 1))) (pdist g) := by
    refine ⟨by simpa using hl, by simpa using hne, ?_⟩
    have hcut : lcut [p0.vs.map (label (U + V + 1)), p1.vs.map (label (U + V + 1)),
        p2.vs.map (label (U + V + 1)), p3.vs.map (label (U + V + 1))] = U := by
      have := sum_rows ([p0, p1, p2, p3].map Path.vs) (hsp.no_none)
      rw [hsp.rows.length_eq, length_rng] at this
      simpa [lcut] using this
    rw [hcut, List.getLastD_eq_getLast?, List.getLast?_map, hlast]
    exact tail_dist hin
  simpa using hsrc.extend M hM

/-! ### Lengths of iterated pumps -/

def blen : List Act → List ℕ
  | [] => []
  | .keep :: as => 0 :: blen as
  | .ext b :: as => b.length :: blen as
  | .join b :: as => b.length :: blen as

def noJoin : List Act → Bool
  | [] => true
  | .join _ :: _ => false
  | _ :: as => noJoin as

theorem alen_noJoin : ∀ (acts : List Act) (ls : List ℕ), noJoin acts = true →
    acts.length = ls.length → alen acts ls = List.zipWith (· + ·) ls (blen acts)
  | [], [], _, _ => rfl
  | [], _ :: _, _, h => by simp at h
  | _ :: _, [], _, h => by simp at h
  | .keep :: as, l :: ls, hj, h => by
    simp [alen, blen, noJoin] at *; exact alen_noJoin as ls hj h
  | .ext b :: as, l :: ls, hj, h => by
    simp [alen, blen, noJoin] at *; exact alen_noJoin as ls hj h
  | .join b :: as, l :: ls, hj, _ => by simp [noJoin] at hj

theorem length_blen : ∀ acts : List Act, (blen acts).length = acts.length
  | [] => rfl
  | a :: as => by cases a <;> simp [blen, length_blen as]

theorem zipWith_add_succ : ∀ (h : ℕ) (ls bs : List ℕ),
    List.zipWith (· + ·) (List.zipWith (fun l b => l + h * b) ls bs) bs =
      List.zipWith (fun l b => l + (h + 1) * b) ls bs
  | _, [], _ => by simp
  | _, _ :: _, [] => by simp
  | h, l :: ls, b :: bs => by simp [zipWith_add_succ h ls bs]; ring

theorem zipWith_zero : ∀ (ls bs : List ℕ), ls.length = bs.length →
    List.zipWith (fun l b => l + 0 * b) ls bs = ls
  | [], [], _ => rfl
  | l :: ls, b :: bs, h => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h
    rw [List.zipWith_cons_cons, zipWith_zero ls bs h]; simp
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

theorem iter_alen (acts : List Act) (hj : noJoin acts = true) : ∀ (h : ℕ) (ls : List ℕ),
    acts.length = ls.length →
    (alen acts)^[h] ls = List.zipWith (fun l b => l + h * b) ls (blen acts)
  | 0, ls, hl => (zipWith_zero ls (blen acts) (by rw [length_blen]; exact hl.symm)).symm
  | h + 1, ls, hl => by
    rw [Function.iterate_succ_apply', iter_alen acts hj h ls hl, alen_noJoin _ _ hj,
      zipWith_add_succ]
    simp [List.length_zipWith, length_blen, hl]

/-! ### Running a family: source, `H` pumps, terminal, C4 -/

theorem PortIn.mono {U V U' V' : ℕ} {g : GV} (h : PortIn U V g) (hU : U ≤ U') (hV : V ≤ V') :
    PortIn U' V' g := by
  cases g <;> simp only [PortIn] at h ⊢ <;> omega

theorem alpha_of_lens {U V : ℕ} {ps : List Path} {sh : List Port} {l0 l1 l2 l3 : ℕ} {g : GV}
    (hI : Inv U V (U + V + 1) ps) (hS : ShapeOK U V ps sh) (hr : sh.all (fun s => s.root) = true)
    (hl : lens ps = [l0, l1, l2, l3]) (hg : sh.getLast? = some ⟨true, some g⟩) (hin : PortIn U V g)
    (M : ℕ) (hM : M = 0 ∨ EndpointPathAdmissible M (pdist g)) : Alpha ![l0, l1, l2, l3 + M] := by
  match ps, sh, hS, hl with
  | [p0, p1, p2, p3], [s0, s1, s2, s3], hS, hl =>
    simp only [lens, List.map_cons, List.map_nil, List.cons.injEq, and_true] at hl
    obtain ⟨rfl, rfl, rfl, rfl⟩ := hl
    have h3 : s3 = ⟨true, some g⟩ := by simpa using hg
    subst h3
    exact alpha4 hI hS hr rfl hin M hM

theorem run {U V E : ℕ} {σ : ℤ} {ps : List Path} {sh sh' : List Port} {pump term : List Act}
    {u v ut vt kt : ℕ} {g : GV}
    (hI : Inv U V E ps) (hS : ShapeOK U V ps sh) (hE : (E : ℤ) = U + V + σ)
    (hp : Valid σ u v (u + v) pump sh sh) (ht : Valid σ ut vt kt term sh sh')
    (hσ : σ + kt = ut + vt + 1) (hr : sh'.all (fun s => s.root) = true)
    (hg : sh'.getLast? = some ⟨true, some g⟩) (hin : PortIn (U + ut) (V + vt) g) (H : ℕ) {l0 l1 l2 l3 : ℕ}
    (hl : alen term ((alen pump)^[H] (lens ps)) = [l0, l1, l2, l3]) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M (pdist g)) : Alpha ![l0, l1, l2, l3 + M] := by
  obtain ⟨hI1, hS1⟩ := pumpN_inv hp H U V E ps hI hS hE
  obtain ⟨hI2, hS2⟩ := apply_inv hI1 hS1 (by push_cast; rw [hE]; ring) ht
  have hE2 : E + H * (u + v) + kt = (U + H * u + ut) + (V + H * v + vt) + 1 := by
    have : (E : ℤ) + H * (u + v) + kt = (U + H * u + ut) + (V + H * v + vt) + 1 := by
      have e : σ = ut + vt + 1 - kt := by omega
      rw [hE, e]; ring
    exact_mod_cast this
  rw [hE2] at hI2
  refine alpha_of_lens hI2 hS2 hr ?_ hg (hin.mono (by omega) (by omega)) M hM
  rw [lens_apply, lens_pumpN]; exact hl

end AlphaSupply.Grid
