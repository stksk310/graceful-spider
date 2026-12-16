import AlphaSupply.Leaf

/-!
# The row/column grid representation (R10 general principle)

R10 (`pumps/PROOF_DOUBLE33_MONO_JA.md` §1, `PROOF_A4_OPTIMAL13_JA.md` §4) describes a
hub-zero α-labeling with cut `U` and `q = U + V + 1` edges as a tree on the
physical rows `r 0 .. r U` and columns `c 0 .. c V`: a row `r x` carries the low
label `x`, a column `c y` the high label `q - y`.  An edge between `r x` and `c y`
has difference `q - (x + y)`, so all differences `1 .. q` occur exactly once iff
the *cell sums* `x + y` are `0 .. q - 1`, each once.

`Spider U V arms` states exactly this for a list of arms (each listed from the
neighbour of the hub `r 0` outward): the non-hub rows are `1 .. U`, the columns
`0 .. V`, consecutive vertices alternate row/column (encoded by `cs = none` for
two vertices of the same kind) and the cell sums along all arms, hub edges
included, are `0 .. U + V`.  `Spider.lalpha` converts it to `LAlpha`; the cut is
automatically `U`.
-/
namespace AlphaSupply.Grid
open Ariadne

/-- A grid vertex: a row or a column, with an integer coordinate. -/
inductive GV where
  | r : ℤ → GV
  | c : ℤ → GV
deriving DecidableEq, Repr

namespace GV
def val : GV → ℤ
  | r x => x
  | c y => y
def isRow : GV → Bool
  | r _ => true
  | c _ => false
/-- Translation by a frame `(U, V)`. -/
def shift (U V : ℤ) : GV → GV
  | r x => r (x + U)
  | c y => c (y + V)
end GV

/-- Cell sum of two consecutive vertices; `none` if they are of the same kind. -/
def cs (a b : GV) : Option ℤ := if a.isRow = b.isRow then none else some (a.val + b.val)

/-- Cell sums of consecutive pairs. -/
def csums : List GV → List (Option ℤ)
  | a :: b :: t => cs a b :: csums (b :: t)
  | _ => []

def rowOf : GV → Option ℤ
  | .r x => some x
  | .c _ => none
def colOf : GV → Option ℤ
  | .r _ => none
  | .c y => some y
def rowsOf (L : List GV) : List ℤ := L.filterMap rowOf
def colsOf (L : List GV) : List ℤ := L.filterMap colOf

/-- `a, a+1, …, a+n-1`. -/
def rng (a : ℤ) (n : ℕ) : List ℤ := (List.range n).map fun i : ℕ => a + (i : ℤ)

/-- Low label of a row, high label of a column. -/
def label (q : ℤ) : GV → ℕ
  | .r x => x.toNat
  | .c y => (q - y).toNat

/-- A grid spider: rows `1..U`, columns `0..V`, cell sums `0..U+V`. -/
structure Spider (U V : ℕ) (arms : List (List GV)) : Prop where
  rows : (rowsOf arms.flatten).Perm (rng 1 U)
  cols : (colsOf arms.flatten).Perm (rng 0 (V + 1))
  sums : (arms.flatMap fun a => csums (.r 0 :: a)).Perm ((rng 0 (U + V + 1)).map some)

instance (U V : ℕ) (arms : List (List GV)) : Decidable (Spider U V arms) :=
  decidable_of_iff ((rowsOf arms.flatten).Perm (rng 1 U) ∧
      (colsOf arms.flatten).Perm (rng 0 (V + 1)) ∧
      (arms.flatMap fun a => csums (.r 0 :: a)).Perm ((rng 0 (U + V + 1)).map some))
    ⟨fun ⟨a, b, c⟩ => ⟨a, b, c⟩, fun ⟨a, b, c⟩ => ⟨a, b, c⟩⟩

/-! ### Basic list facts -/

theorem mem_rng {a x : ℤ} {n : ℕ} : x ∈ rng a n ↔ a ≤ x ∧ x < a + n := by
  simp only [rng, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩; omega
  · intro h; exact ⟨(x - a).toNat, by omega, by omega⟩

theorem length_rng (a : ℤ) (n : ℕ) : (rng a n).length = n := by simp [rng]

theorem rowsOf_append (A B : List GV) : rowsOf (A ++ B) = rowsOf A ++ rowsOf B := by
  simp [rowsOf, List.filterMap_append]
theorem colsOf_append (A B : List GV) : colsOf (A ++ B) = colsOf A ++ colsOf B := by
  simp [colsOf, List.filterMap_append]

theorem length_split (F : List GV) : F.length = (rowsOf F).length + (colsOf F).length := by
  induction F with
  | nil => rfl
  | cons v F ih =>
    cases v <;> simp [rowsOf, colsOf, rowOf, colOf] at ih ⊢ <;> omega

theorem label_split (q : ℤ) (F : List GV) :
    (F.map (label q)).Perm ((rowsOf F).map Int.toNat ++ (colsOf F).map fun y => (q - y).toNat) := by
  induction F with
  | nil => exact List.Perm.refl _
  | cons v F ih =>
    cases v with
    | r x =>
      simp only [List.map_cons, label, rowsOf, colsOf, rowOf, colOf, List.filterMap_cons]
      exact ih.cons _
    | c y =>
      simp only [List.map_cons, label, rowsOf, colsOf, rowOf, colOf, List.filterMap_cons]
      exact (ih.cons _).trans List.perm_middle.symm

/-- Coordinates in the frame. -/
def InR (U V : ℕ) : GV → Prop
  | .r x => 0 ≤ x ∧ x ≤ U
  | .c y => 0 ≤ y ∧ y ≤ V

theorem Spider.inR {U V : ℕ} {arms : List (List GV)} (h : Spider U V arms) :
    ∀ v ∈ arms.flatten, InR U V v := by
  intro v hv
  cases v with
  | r x =>
    have : x ∈ rowsOf arms.flatten := by
      simp only [rowsOf, List.mem_filterMap]; exact ⟨_, hv, rfl⟩
    have := mem_rng.1 (h.rows.subset this); simp only [InR]; omega
  | c y =>
    have : y ∈ colsOf arms.flatten := by
      simp only [colsOf, List.mem_filterMap]; exact ⟨_, hv, rfl⟩
    have := mem_rng.1 (h.cols.subset this); simp only [InR]; omega

theorem Spider.no_none {U V : ℕ} {arms : List (List GV)} (h : Spider U V arms) :
    ∀ a ∈ arms, none ∉ csums (.r 0 :: a) := by
  intro a ha hn
  have : none ∈ (rng 0 (U + V + 1)).map some :=
    h.sums.subset (List.mem_flatMap.2 ⟨a, ha, hn⟩)
  simp at this

/-! ### Edges -/

/-- Difference read off a cell sum. -/
def gdiff (q : ℤ) (o : Option ℤ) : ℕ := (q - o.getD 0).toNat

theorem edgesFrom_label (U V : ℕ) : ∀ (prev : GV) (a : List GV), InR U V prev →
    (∀ v ∈ a, InR U V v) → none ∉ csums (prev :: a) →
    edgesFrom (label (U + V + 1) prev) (a.map (label (U + V + 1))) =
      (csums (prev :: a)).map (gdiff (U + V + 1))
  | _, [], _, _, _ => rfl
  | prev, w :: t, hp, ha, hn => by
    have hw : InR U V w := ha w (by simp)
    have hn' : none ∉ csums (w :: t) := fun h => hn (by simp [csums, h])
    have hc : cs prev w ≠ none := fun h => hn (by simp [csums, ← h])
    have ih := edgesFrom_label U V w t hw (fun v hv => ha v (by simp [hv])) hn'
    simp only [List.map_cons, edgesFrom, csums, ih, List.cons.injEq, and_true]
    cases prev <;> cases w <;> simp only [cs, GV.isRow, GV.val, ite_true, ite_false,
      Bool.false_eq_true, ne_eq, not_true_eq_false] at hc <;>
      simp only [InR] at hp hw <;> simp only [label, gdiff, cs, GV.isRow, GV.val,
        Bool.true_eq_false, Bool.false_eq_true, ite_false, Option.getD_some, absDiff] <;> omega

/-! ### Alternation and the cut -/

theorem alt_label (U V : ℕ) : ∀ (prev : GV) (a : List GV) (d : ℕ),
    (prev.isRow = true ↔ d % 2 = 0) → (∀ v ∈ a, InR U V v) → none ∉ csums (prev :: a) →
    AltFrom U d (a.map (label (U + V + 1)))
  | _, [], _, _, _, _ => trivial
  | prev, w :: t, d, hd, ha, hn => by
    have hw : InR U V w := ha w (by simp)
    have hn' : none ∉ csums (w :: t) := fun h => hn (by simp [csums, h])
    have hc : cs prev w ≠ none := fun h => hn (by simp [csums, ← h])
    have hwd : w.isRow = true ↔ (d + 1) % 2 = 0 := by
      cases prev <;> cases w <;> simp_all [cs, GV.isRow] <;> omega
    refine ⟨?_, alt_label U V w t (d + 1) hwd (fun v hv => ha v (by simp [hv])) hn'⟩
    cases w with
    | r x =>
      have : ¬ d % 2 = 0 := by simp [GV.isRow] at hwd; omega
      simp only [InR] at hw
      simp only [label, this, ite_false]; omega
    | c y =>
      have : d % 2 = 0 := by simp [GV.isRow] at hwd; omega
      simp only [InR] at hw
      simp only [label, this, ite_true]; omega

theorem rows_half : ∀ (prev : GV) (a : List GV), none ∉ csums (prev :: a) →
    (rowsOf a).length = if prev.isRow then a.length / 2 else (a.length + 1) / 2
  | _, [], _ => by cases ‹GV› <;> simp [rowsOf, GV.isRow]
  | prev, w :: t, hn => by
    have hn' : none ∉ csums (w :: t) := fun h => hn (by simp [csums, h])
    have hc : cs prev w ≠ none := fun h => hn (by simp [csums, ← h])
    have ih := rows_half w t hn'
    cases prev <;> cases w <;> simp_all [cs, GV.isRow, rowsOf, rowOf] <;> omega

theorem sum_rows (arms : List (List GV)) (h : ∀ a ∈ arms, none ∉ csums (.r 0 :: a)) :
    (arms.map fun a => a.length / 2).sum = (rowsOf arms.flatten).length := by
  induction arms with
  | nil => rfl
  | cons a t ih =>
    have ha := rows_half (.r 0) a (h a (by simp))
    simp only [GV.isRow, ite_true] at ha
    simp only [List.map_cons, List.sum_cons, List.flatten_cons, rowsOf_append, List.length_append]
    rw [ih (fun b hb => h b (by simp [hb])), ← ha]

/-! ### Vertices -/

theorem range_split (U V : ℕ) :
    (0 :: (List.range' 1 U ++ List.range' (U + 1) (V + 1))).Perm (List.range (U + V + 1 + 1)) := by
  have e := List.range'_append_1 (s := 0) (m := U + 1) (n := V + 1)
  rw [Nat.zero_add] at e
  rw [List.range_eq_range', show (0 :: (List.range' 1 U ++ List.range' (U + 1) (V + 1))) =
    (List.range' 0 (U + 1) ++ List.range' (U + 1) (V + 1)) by simp [List.range'_succ],
    e, show U + 1 + (V + 1) = U + V + 1 + 1 by omega]

theorem rows_label (U : ℕ) : (rng 1 U).map Int.toNat = List.range' 1 U := by
  rw [List.range'_eq_map_range]; simp only [rng, List.map_map]
  apply List.map_congr_left; intro i _; simp only [Function.comp]; omega

theorem cols_label (U V : ℕ) :
    ((rng 0 (V + 1)).map fun y => ((U + V + 1 : ℕ) - y : ℤ).toNat).Perm
      (List.range' (U + 1) (V + 1)) := by
  apply Half.perm_range'_of_nodup
  · simp only [rng, List.map_map]
    apply List.Nodup.map_on _ (List.nodup_range)
    intro x hx y hy hxy
    simp only [List.mem_range] at hx hy
    simp only [Function.comp, zero_add] at hxy; omega
  · intro x hx
    simp only [rng, List.map_map, List.mem_map, List.mem_range, Function.comp] at hx
    obtain ⟨i, hi, rfl⟩ := hx; omega
  · simp [rng]

theorem gdiff_rng (q : ℕ) :
    (((rng 0 q).map some).map (gdiff q)).Perm ((List.range q).map (· + 1)) := by
  rw [Half.range_map_succ]
  apply Half.perm_range'_of_nodup
  · simp only [rng, List.map_map]
    apply List.Nodup.map_on _ (List.nodup_range)
    intro x hx y hy hxy
    simp only [List.mem_range] at hx hy
    simp only [Function.comp, gdiff, Option.getD_some, zero_add] at hxy; omega
  · intro x hx
    simp only [rng, List.map_map, List.mem_map, List.mem_range, Function.comp, gdiff,
      Option.getD_some] at hx
    obtain ⟨i, hi, rfl⟩ := hx; omega
  · simp [rng]

/-- **Grid spiders are hub-zero α-labelings.** -/
theorem Spider.lalpha {U V : ℕ} {arms : List (List GV)} (h : Spider U V arms) :
    LAlpha (arms.map (List.map (label (U + V + 1)))) := by
  have hin := h.inR
  have hnn := h.no_none
  have hlen : lsum (arms.map (List.map (label (U + V + 1)))) = U + V + 1 := by
    have : lsum (arms.map (List.map (label (U + V + 1)))) = arms.flatten.length := by
      simp [lsum, List.length_flatten, Function.comp_def]
    rw [this, length_split, h.rows.length_eq, h.cols.length_eq, length_rng, length_rng]; omega
  have hcut : lcut (arms.map (List.map (label (U + V + 1)))) = U := by
    have : lcut (arms.map (List.map (label (U + V + 1)))) = (arms.map fun a => a.length / 2).sum := by
      simp only [lcut, List.map_map]; congr 1; apply List.map_congr_left; intro a _; simp
    rw [this, sum_rows arms hnn, h.rows.length_eq, length_rng]
  refine ⟨?_, ?_, ?_⟩
  · rw [hlen, ← List.map_flatten]
    have e := label_split ((U + V + 1 : ℕ) : ℤ) arms.flatten
    have e2 := ((h.rows.map Int.toNat).append (h.cols.map fun y => (((U + V + 1 : ℕ) : ℤ) - y).toNat))
    rw [rows_label] at e2
    have e3 := e2.trans ((List.Perm.refl (List.range' 1 U)).append (cols_label U V))
    have : ((U + V + 1 : ℕ) : ℤ) = (U : ℤ) + V + 1 := by omega
    rw [this] at e e3
    exact ((e.trans e3).cons 0).trans (range_split U V)
  · rw [hlen]
    have e : (arms.map (List.map (label (U + V + 1)))).flatMap armEdges =
        (arms.flatMap fun a => csums (.r 0 :: a)).map (gdiff (U + V + 1)) := by
      rw [List.flatMap_map, List.map_flatMap]
      apply List.flatMap_congr; intro a ha
      have := edgesFrom_label U V (.r 0) a (by simp [InR])
        (fun v hv => hin v (List.mem_flatten.2 ⟨a, ha, hv⟩)) (hnn a ha)
      simpa [armEdges, label] using this
    rw [e]
    have := gdiff_rng (U + V + 1)
    push_cast at this
    exact (h.sums.map _).trans this
  · intro a ha
    obtain ⟨b, hb, rfl⟩ := List.mem_map.1 ha
    rw [hcut]
    exact alt_label U V (.r 0) b 0 (by simp [GV.isRow])
      (fun v hv => hin v (List.mem_flatten.2 ⟨b, hb, hv⟩)) (hnn b hb)

end AlphaSupply.Grid
