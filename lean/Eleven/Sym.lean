import Eleven.RowSpec
import Conclusion
/- The conditions of the row construction (`RowSpec.finishAll`), derived once and in general as
   linear forms, with leg lengths written `x = 2q+p`. By `realize`, `HZ` then follows for any
   route from the nonnegativity of these forms. The number of legs is arbitrary. -/
namespace Spider11.Sym
open Spider Spider.Pack Spider.Pack.RowSpec

abbrev F := List Int

def ev : F → List Int → Int
  | a::l, x::v => a*x + ev l v
  | _, _ => 0

/-- `k*a + b` -/
def ax (k : Int) : F → F → F
  | [], b => b
  | a::l, [] => k*a :: ax k l []
  | a::l, b::m => (k*a+b) :: ax k l m

theorem ev_ax (k : Int) (a b : F) (v : List Int) : ev (ax k a b) v = k * ev a v + ev b v := by
  induction a generalizing b v with
  | nil => simp [ax, ev]
  | cons x l ih =>
    cases b with
    | nil =>
      cases v with
      | nil => simp [ax, ev]
      | cons y v => simp only [ax, ev, ih, Int.mul_add, Int.mul_assoc]; omega
    | cons z m =>
      cases v with
      | nil => simp [ax, ev]
      | cons y v => simp only [ax, ev, ih, Int.mul_add, Int.add_mul, Int.mul_assoc]; omega

def unit (i : Nat) : F := List.replicate i 0 ++ [1]

theorem ev_unit (i : Nat) (v : List Int) : ev (unit i) v = v.getD i 0 := by
  induction i generalizing v with
  | zero => cases v <;> simp [unit, ev]
  | succ i ih =>
    cases v with
    | nil => simp [unit, ev]
    | cons x v => simpa [unit, List.replicate_succ, ev] using ih v

def halves : List Int → List Int
  | [] => []
  | x::l => x/2 :: x%2 :: halves l

def env (l : List Int) : List Int := 1 :: halves l

theorem halves_getD (l : List Int) (i : Nat) :
    (halves l).getD (2*i) 0 = l.getD i 0 / 2 ∧ (halves l).getD (2*i+1) 0 = l.getD i 0 % 2 := by
  induction l generalizing i with
  | nil => simp [halves]
  | cons x l ih =>
    cases i with
    | zero => simp [halves]
    | succ i =>
      have := ih i
      simpa [halves, Nat.mul_succ] using this

def con (c : Int) : F := [c]
def q (i : Nat) : F := unit (2*i+1)
def p (i : Nat) : F := unit (2*i+2)
def x (i : Nat) : F := ax 2 (q i) (p i)
def add (a b : F) : F := ax 1 a b
def sub (a b : F) : F := ax (-1) b a

variable (l : List Int)
@[simp] theorem ev_con (c : Int) : ev (con c) (env l) = c := by simp [con, env, ev]
@[simp] theorem ev_add (a b : F) (v : List Int) : ev (add a b) v = ev a v + ev b v := by
  simp [add, ev_ax]
@[simp] theorem ev_sub (a b : F) (v : List Int) : ev (sub a b) v = ev a v - ev b v := by
  simp only [sub, ev_ax]; omega
@[simp] theorem ev_q (i : Nat) : ev (q i) (env l) = l.getD i 0 / 2 := by
  rw [q, ev_unit, env, List.getD_cons_succ, (halves_getD l i).1]
@[simp] theorem ev_p (i : Nat) : ev (p i) (env l) = l.getD i 0 % 2 := by
  rw [p, ev_unit, env, List.getD_cons_succ, (halves_getD l i).2]
@[simp] theorem ev_x (i : Nat) : ev (x i) (env l) = l.getD i 0 := by
  rw [x, ev_ax, ev_q, ev_p]; omega

/-- One row: leg index, direction, index of the backward sum of the entering difference, prefix
    rank, and how `w ≠ 4p+1` is shown (0: `w ≥ 4p+2`, 1: `w ≤ 4p`, otherwise `p = 0`). -/
structure Row where
  arm : Nat
  dir : Int
  idx : Nat
  pre : Option Nat
  alt : Nat

def Row.off (r : Row) : Int := match r.pre with | none => 0 | some _ => 1

def w (l : List Int) (r : Row) : Int := l.getD r.arm 0 - r.off
def wF (r : Row) : F := sub (x r.arm) (con r.off)
def tot (l : List Int) (rs : List Row) : Int := total (rs.map (w l))
def totF : List Row → F
  | [] => con 0
  | r::rs => add (wF r) (totF rs)

theorem ev_wF (r : Row) : ev (wF r) (env l) = w l r := by simp [wF, w]
theorem ev_totF (rs : List Row) : ev (totF rs) (env l) = tot l rs := by
  induction rs with
  | nil => simp [totF, tot, total]
  | cons r rs ih => simp [totF, ih, ev_wF, tot, total]

def spec (l : List Int) (t : Int) (all : List Row) (r : Row) : RowSpec :=
  ⟨w l r, r.dir, tot l (all.drop r.idx), r.pre.map fun j => t + ((1+j:Nat):Int) + tot l all⟩

def firstF (tF : F) (all : List Row) (r : Row) : F :=
  match r.pre with
  | none => totF (all.drop r.idx)
  | some j => sub (add (add tF (con ((1+j:Nat):Int))) (totF all)) (totF (all.drop r.idx))

theorem ev_firstF {t : Int} {tF : F} (h : ev tF (env l) = t) (all : List Row) (r : Row) :
    ev (firstF tF all r) (env l) = (spec l t all r).first := by
  cases e : r.pre <;> simp [firstF, spec, RowSpec.first, e, ev_totF, h]

/-- The number of labels used at the lower end by the previous rows. -/
def kF (r : Row) : F :=
  if r.dir = 1 then (match r.pre with | none => add (q r.arm) (p r.arm) | some _ => q r.arm)
  else if r.dir = -1 then
    (match r.pre with | none => q r.arm | some _ => sub (add (q r.arm) (p r.arm)) (con 1))
  else con 0

theorem ev_kF (r : Row) : ev (kF r) (env l) = K (w l r) r.dir := by
  unfold kF K w Row.off
  split
  · cases r.pre <;> simp <;> omega
  · split
    · cases r.pre <;> simp <;> omega
    · simp

def altF (n : Nat) (wd p : F) : F :=
  match n with
  | 0 => sub (sub wd (ax 4 p [])) (con 2)
  | 1 => sub (ax 4 p []) wd
  | _ => ax (-1) p []

theorem ev_nil (v : List Int) : ev [] v = 0 := by simp [ev]

def rowF (tF aF : F) (all : List Row) (r : Row) (rest : List Row) : List F :=
  let v := firstF tF all r
  if r.dir = 1 then
    let p := sub v aF
    [p, sub (sub (wF r) (ax 2 p [])) (con 1), altF r.alt (wF r) p]
  else if r.dir = -1 then
    let p := sub (sub (add aF (add (wF r) (totF rest))) (con 1)) v
    [p, sub (sub (wF r) (ax 2 p [])) (con 1), altF r.alt (wF r) p]
  else [sub v aF, sub (sub (wF r) (sub v aF)) (con 1)]

def forms (tF : F) (all : List Row) : F → List Row → List F
  | _, [] => []
  | aF, r::rs => rowF tF aF all r rs ++ forms tF all (add aF (kF r)) rs

theorem rankD {n : Nat} {wF pF : F} {w' p' : Int} (hw : ev wF (env l) = w')
    (hp : ev pF (env l) = p') (h0 : 0 ≤ p') (h1 : 0 ≤ ev (sub (sub wF (ax 2 pF [])) (con 1)) (env l))
    (h2 : 0 ≤ ev (altF n wF pF) (env l)) : Rank.D w' p' := by
  simp only [ev_sub, ev_ax, ev_nil, ev_con, hw, hp] at h1
  unfold Rank.D
  unfold altF at h2
  split at h2 <;> simp only [ev_sub, ev_ax, ev_nil, ev_con, hw, hp] at h2 <;> omega

/-- Only the last row has direction 0. -/
def dirs : List Row → Bool
  | [] => true
  | [_] => true
  | r::s::rs => (r.dir == 1 || r.dir == -1) && dirs (s::rs)

theorem guards_of {t : Int} {tF : F} (ht : ev tF (env l) = t) (all rs : List Row)
    (hd : dirs rs = true) (a : Int) (aF : F) (ha : ev aF (env l) = a)
    (h : ∀ L ∈ forms tF all aF rs, 0 ≤ ev L (env l)) :
    guards a (rs.map (spec l t all)) := by
  induction rs generalizing a aF with
  | nil => trivial
  | cons r rs ih =>
    simp only [forms, List.mem_append] at h
    have hr : ∀ L ∈ rowF tF aF all r rs, 0 ≤ ev L (env l) := fun L hL => h L (.inl hL)
    have hrest := fun L hL => h L (.inr hL)
    have hg : RowSpec.gap (rs.map (spec l t all)) = tot l rs := by
      simp [RowSpec.gap, tot, spec, Function.comp_def]
    refine ⟨?_, ih ?_ _ (add aF (kF r)) ?_ hrest⟩
    · rw [hg, ← ev_firstF l ht]
      change Guard a (w l r) (tot l rs) _ r.dir
      unfold rowF at hr
      unfold Guard
      split
      · next e =>
        rw [if_pos e] at hr
        simp only [List.forall_mem_cons] at hr
        have e0 := hr.1
        rw [ev_sub, ha] at e0
        exact rankD l (ev_wF l r) (by rw [ev_sub, ha]) e0 hr.2.1 hr.2.2.1
      · next e =>
        rw [if_neg e] at hr
        split
        · next e' =>
          rw [if_pos e'] at hr
          simp only [List.forall_mem_cons] at hr
          have eq : ev (sub (sub (add aF (add (wF r) (totF rs))) (con 1)) (firstF tF all r)) (env l)
              = a + (w l r + tot l rs) - 1 - ev (firstF tF all r) (env l) := by
            simp [ev_wF, ev_totF, ha]
          have e0 := hr.1
          rw [eq] at e0
          exact rankD l (ev_wF l r) eq e0 hr.2.1 hr.2.2.1
        · next e' =>
          rw [if_neg e'] at hr
          simp only [List.forall_mem_cons, ev_sub, ev_wF, ev_con, ha] at hr
          refine ⟨?_, by omega, by omega⟩
          cases rs with
          | nil => simp [tot, total]
          | cons s rs => simp [dirs, e, e'] at hd
    · cases rs with
      | nil => rfl
      | cons s rs => simp only [dirs, Bool.and_eq_true] at hd; exact hd.2
    · rw [ev_add, ha, ev_kF]; rfl

def cutF : List Nat → F
  | [] => con 0
  | i::b => add (q i) (cutF b)
def sumF : List Nat → F
  | [] => con 0
  | i::b => add (x i) (sumF b)
def arms (l : List Int) (b : List Nat) : Arms := b.map fun i => l.getD i 0

theorem ev_cutF (b : List Nat) : ev (cutF b) (env l) = cut (arms l b) := by
  induction b with
  | nil => simp [cutF, arms, cut]
  | cons i b ih => simp [cutF, ih, arms, cut]
theorem ev_sumF (b : List Nat) : ev (sumF b) (env l) = total (arms l b) := by
  induction b with
  | nil => simp [sumF, arms, total]
  | cons i b ih => simp [sumF, ih, arms, total]

structure Path where
  base : List Nat
  rows : List Row

def Path.forms (P : Path) : List F :=
  Sym.forms (sumF P.base) P.rows (add (cutF P.base) (con 1)) P.rows

/-- A check of the indices only. -/
def Path.ok (n : Nat) (P : Path) : Bool :=
  (P.base ++ P.rows.map Row.arm).isPerm (List.range n) && dirs P.rows &&
  (P.rows.map Row.idx).isPerm (List.range P.rows.length) &&
  (P.rows.filterMap Row.pre).isPerm (List.range (P.rows.filterMap Row.pre).length)

theorem depths_eq (t : Int) (all rs : List Row) :
    depths (rs.map (spec l t all)) = (List.range rs.length).map fun i => tot l (rs.drop i) := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    rw [List.length_cons, List.range_succ_eq_map, List.map_cons, List.map_cons, List.map_map]
    simp only [depths, ih]
    refine List.cons_eq_cons.mpr ⟨?_, ?_⟩
    · simp [RowSpec.gap, tot, spec, Function.comp_def]
    · rfl

theorem realize {n : Nat} (P : Path) (ok : P.ok n = true) (hl : l.length = n)
    (h2 : ∀ a ∈ l, 2 ≤ a) (ha : Alpha (arms l P.base))
    (h : ∀ L ∈ P.forms, 0 ≤ ev L (env l)) : HZ l := by
  simp only [Path.ok, Bool.and_eq_true, List.isPerm_iff] at ok
  obtain ⟨⟨⟨k1,k2⟩,k3⟩,k4⟩ := ok
  have hn : 0 ≤ total (arms l P.base) := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  have big : ∀ r ∈ P.rows, 2 ≤ l.getD r.arm 0 := by
    intro r hr
    have : r.arm ∈ List.range n := k1.mem_iff.mp
      (List.mem_append_right _ (List.mem_map_of_mem hr))
    have hi : r.arm < l.length := by have := List.mem_range.mp this; omega
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
    exact h2 _ (List.getElem_mem _)
  have wpos : ∀ r ∈ P.rows, 1 ≤ w l r := by
    intro r hr
    have := big r hr
    unfold w Row.off
    split <;> omega
  have totpos : ∀ rs : List Row, (∀ r ∈ rs, r ∈ P.rows) → 0 ≤ tot l rs := by
    intro rs hs
    induction rs with
    | nil => simp [tot, total]
    | cons r rs ih =>
      have a := wpos r (hs r (by simp))
      have b := ih fun s hh => hs s (by simp [hh])
      simp only [tot, List.map_cons, total] at b ⊢
      omega
  let t := total (arms l P.base)
  let rs := P.rows.map (spec l t P.rows)
  have z : HZ (arms l P.base ++ rs.map RowSpec.size) := by
    apply finishAll allPaths rs ha
    · intro s hs
      obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hs
      refine ⟨wpos r hr, totpos _ (fun s hs => List.mem_of_mem_drop hs), ?_⟩
      intro z hz
      cases e : r.pre with
      | none => simp [spec, e] at hz
      | some j =>
        simp only [spec, e, Option.map_some, Option.mem_def, Option.some.injEq] at hz
        have := totpos P.rows (fun _ h => h)
        simp only [t] at hz
        omega
    · exact guards_of l (ev_sumF l P.base) P.rows P.rows k2 _ _
        (by rw [ev_add, ev_cutF, ev_con]) h
    · have e1 : rs.map RowSpec.delta = (P.rows.map Row.idx).map fun i => tot l (P.rows.drop i) := by
        simp [rs, spec, Function.comp_def]
      rw [e1, depths_eq]
      exact k3.map _
    · have e2 : rs.flatMap RowSpec.pre =
          (P.rows.filterMap Row.pre).map fun j => t + ((1+j:Nat):Int) + tot l P.rows := by
        simp only [rs]
        generalize hT : tot l P.rows = T
        have : ∀ all : List Row, ∀ rows : List Row, tot l all = T →
            (rows.map (spec l t all)).flatMap RowSpec.pre =
            (rows.filterMap Row.pre).map fun j => t + ((1+j:Nat):Int) + T := by
          intro all rows hT
          induction rows with
          | nil => rfl
          | cons r rows ih =>
            cases e : r.pre <;> simp [spec, RowSpec.pre, e, ih, hT]
        exact this _ _ hT
      rw [e2]
      have eg : RowSpec.gap rs = tot l P.rows := by
        simp [RowSpec.gap, tot, rs, spec, Function.comp_def]
      rw [eg]
      exact offsets _ rfl k4
  have es : rs.map RowSpec.size = P.rows.map fun r => l.getD r.arm 0 := by
    simp only [rs, List.map_map]
    apply List.map_congr_left
    intro r _
    cases e : r.pre <;> simp [spec, RowSpec.size, RowSpec.pre, w, Row.off, e]
  rw [es] at z
  apply z.perm
  have e3 : arms l P.base ++ P.rows.map (fun r => l.getD r.arm 0) =
      (P.base ++ P.rows.map Row.arm).map fun i => l.getD i 0 := by
    simp [arms, Function.comp_def]
  rw [e3]
  have := k1.map fun i => l.getD i 0
  rw [← hl, Cover.tabulate l 0] at this
  exact this

#print axioms realize
end Spider11.Sym
