import AlphaSupply.GridMachine

/-!
# Multi-stage chaining of translation-invariant parts

`Reach σ sh ls`: some frame `(U, V)` carries a forest with the invariant, the port
shape `sh`, slack `E = U + V + σ` and path lengths `ls`.  Parts, iterated pumps and
reorderings (adjacent swaps) act on `Reach`; a closed state with `σ = 1` gives an
α-labeling with any admissible C4 increment of the tail.  The tail port lies in the
frame automatically (it is a vertex of the forest), so no frame bound is needed.
-/
namespace AlphaSupply.Grid
open Ariadne

def Reach (σ : ℤ) (sh : List Port) (ls : List ℕ) : Prop :=
  ∃ U V E : ℕ, ∃ ps : List Path,
    Inv U V E ps ∧ ShapeOK U V ps sh ∧ (E : ℤ) = U + V + σ ∧ lens ps = ls

theorem Reach.init {U V E : ℕ} {ps : List Path} {sh : List Port} {σ : ℤ}
    (hI : Inv U V E ps) (hS : ShapeOK U V ps sh) (hE : (E : ℤ) = U + V + σ) :
    Reach σ sh (lens ps) :=
  ⟨U, V, E, ps, hI, hS, hE, rfl⟩

theorem Reach.part {σ : ℤ} {sh sh' : List Port} {ls : List ℕ} {u v k : ℕ} {acts : List Act}
    (h : Reach σ sh ls) (hv : Valid σ u v k acts sh sh') :
    Reach (σ + k - u - v) sh' (alen acts ls) := by
  obtain ⟨U, V, E, ps, hI, hS, hE, rfl⟩ := h
  obtain ⟨hI', hS'⟩ := apply_inv hI hS hE hv
  exact ⟨U + u, V + v, E + k, _, hI', hS', by push_cast; omega, lens_apply _ _ _ _⟩

theorem Reach.part' {σ σ' : ℤ} {sh sh' : List Port} {ls ls' : List ℕ} {u v k : ℕ}
    {acts : List Act} (h : Reach σ sh ls) (hv : Valid σ u v k acts sh sh')
    (hσ : σ' = σ + k - u - v) (hl : alen acts ls = ls') : Reach σ' sh' ls' := by
  subst hσ hl; exact h.part hv

theorem Reach.pump {σ : ℤ} {sh : List Port} {u v : ℕ} {acts : List Act}
    (hv : Valid σ u v (u + v) acts sh sh) :
    ∀ (H : ℕ) {ls : List ℕ}, Reach σ sh ls → Reach σ sh ((alen acts)^[H] ls)
  | 0, _, h => h
  | H + 1, _, h => by
    rw [Function.iterate_succ_apply']
    have := (Reach.pump hv H h).part hv
    rwa [show σ + ((u + v : ℕ) : ℤ) - u - v = σ by push_cast; ring] at this

/-! ### Reordering by adjacent swaps -/

def swapAt {α : Type} : ℕ → List α → List α
  | 0, a :: b :: l => b :: a :: l
  | i + 1, a :: l => a :: swapAt i l
  | _, l => l

theorem swapAt_perm {α : Type} : ∀ (i : ℕ) (l : List α), (swapAt i l).Perm l
  | 0, a :: b :: l => List.Perm.swap a b l
  | 0, [] => .refl _
  | 0, [_] => .refl _
  | _ + 1, [] => .refl _
  | i + 1, a :: l => (swapAt_perm i l).cons a

theorem swapAt_map {α β : Type} (f : α → β) : ∀ (i : ℕ) (l : List α),
    (swapAt i l).map f = swapAt i (l.map f)
  | 0, a :: b :: l => rfl
  | 0, [] => rfl
  | 0, [_] => rfl
  | _ + 1, [] => rfl
  | i + 1, a :: l => by simp [swapAt, swapAt_map f i l]

theorem ShapeOK.swapAt {U V : ℤ} : ∀ (i : ℕ) {ps : List Path} {sh : List Port},
    ShapeOK U V ps sh → ShapeOK U V (Grid.swapAt i ps) (Grid.swapAt i sh)
  | 0, p :: q :: ps, s :: t :: sh, h => by
    simp only [ShapeOK, Grid.swapAt] at h ⊢; exact ⟨h.2.1, h.1, h.2.2⟩
  | 0, [], [], h => h
  | 0, [_], [_], h => h
  | 0, [], _ :: _, h => by simp [ShapeOK] at h
  | 0, _ :: _, [], h => by simp [ShapeOK] at h
  | 0, [_], _ :: _ :: _, h => by simp [ShapeOK] at h
  | 0, _ :: _ :: _, [_], h => by simp [ShapeOK] at h
  | _ + 1, [], [], h => h
  | _ + 1, [], _ :: _, h => by simp [ShapeOK] at h
  | _ + 1, _ :: _, [], h => by simp [ShapeOK] at h
  | i + 1, p :: ps, s :: sh, h => by
    simp only [ShapeOK, Grid.swapAt] at h ⊢; exact ⟨h.1, ShapeOK.swapAt i h.2⟩

theorem Inv.swapAt {U V E : ℕ} {ps : List Path} (hI : Inv U V E ps) (i : ℕ) :
    Inv U V E (Grid.swapAt i ps) := by
  have hp := swapAt_perm i ps
  refine ⟨?_, ?_, ?_⟩
  · exact ((hp.flatMap_right _).filterMap _).trans hI.rows
  · exact ((hp.flatMap_right _).filterMap _).trans hI.cols
  · exact (hp.flatMap_right _).trans hI.sums

theorem Reach.swap {σ : ℤ} {sh : List Port} {ls : List ℕ} (h : Reach σ sh ls) (i : ℕ) :
    Reach σ (swapAt i sh) (swapAt i ls) := by
  obtain ⟨U, V, E, ps, hI, hS, hE, rfl⟩ := h
  exact ⟨U, V, E, _, hI.swapAt i, hS.swapAt i, hE, by simp [lens, swapAt_map]⟩

/-! ### Closing -/

theorem ShapeOK.last {U V : ℤ} : ∀ {ps : List Path} {sh : List Port} {s : Port},
    ShapeOK U V ps sh → sh.getLast? = some s → ∃ p ∈ ps, PortOK U V p s
  | [], [], _, _, h => by simp at h
  | [p], [t], s, h, hs => by
    simp only [List.getLast?_singleton, Option.some.injEq] at hs; subst hs
    exact ⟨p, by simp, h.1⟩
  | p :: q :: ps, t :: u :: sh, s, h, hs => by
    rw [List.getLast?_cons_cons] at hs
    obtain ⟨x, hx, hpx⟩ := ShapeOK.last h.2 hs
    exact ⟨x, List.mem_cons_of_mem _ hx, hpx⟩
  | [], _ :: _, _, h, _ => by simp [ShapeOK] at h
  | _ :: _, [], _, h, _ => by simp [ShapeOK] at h
  | [_], _ :: _ :: _, _, h, _ => by simp [ShapeOK] at h
  | _ :: _ :: _, [_], _, h, _ => by simp [ShapeOK] at h

theorem Inv.portIn {U V E : ℕ} {ps : List Path} {sh : List Port} {g : GV} {b : Bool}
    (hI : Inv U V E ps) (hS : ShapeOK U V ps sh) (hg : sh.getLast? = some ⟨b, some g⟩) :
    PortIn U V g := by
  obtain ⟨p, hp, hpo⟩ := hS.last hg
  have hl := hpo.2 g rfl
  have hmem : g.shift U V ∈ ps.flatMap Path.vs :=
    List.mem_flatMap.2 ⟨p, hp, List.mem_of_getLast? hl⟩
  cases g with
  | r x =>
    have h1 : x + U ∈ rowsOf (ps.flatMap Path.vs) :=
      List.mem_filterMap.2 ⟨_, hmem, rfl⟩
    have := mem_rng.1 (hI.rows.mem_iff.1 h1)
    simp only [PortIn]; omega
  | c y =>
    have h1 : y + V ∈ colsOf (ps.flatMap Path.vs) :=
      List.mem_filterMap.2 ⟨_, hmem, rfl⟩
    have := mem_rng.1 (hI.cols.mem_iff.1 h1)
    simp only [PortIn]; push_cast at this; omega

/-- **Closed reachable state ⇒ α-labeling with any admissible C4 tail increment.** -/
theorem Reach.alpha {sh : List Port} {l0 l1 l2 l3 : ℕ} {g : GV} (h : Reach 1 sh [l0, l1, l2, l3])
    (hr : sh.all (fun s => s.root) = true) (hg : sh.getLast? = some ⟨true, some g⟩) (M : ℕ)
    (hM : M = 0 ∨ EndpointPathAdmissible M (pdist g)) : Alpha ![l0, l1, l2, l3 + M] := by
  obtain ⟨U, V, E, ps, hI, hS, hE, hl⟩ := h
  have hE' : E = U + V + 1 := by omega
  subst hE'
  exact alpha_of_lens hI hS hr hl hg (hI.portIn hS hg) M hM

/-- Pumps without joins add a fixed vector per iteration. -/
theorem iter_eq (acts : List Act) (hj : noJoin acts = true) (H : ℕ) (ls : List ℕ)
    (hl : acts.length = ls.length) :
    (alen acts)^[H] ls = List.zipWith (fun l b => l + H * b) ls (blen acts) :=
  iter_alen acts hj H ls hl

/-! ### Convenience forms used by generated families -/

theorem Reach.congr {σ : ℤ} {sh : List Port} {ls ls' : List ℕ} (h : Reach σ sh ls)
    (e : ls = ls') : Reach σ sh ls' := e ▸ h

theorem ShapeOK.length {U V : ℤ} : ∀ {ps : List Path} {sh : List Port},
    ShapeOK U V ps sh → ps.length = sh.length
  | [], [], _ => rfl
  | _ :: ps, _ :: sh, h => by simp [ShapeOK.length h.2]
  | [], _ :: _, h => by simp [ShapeOK] at h
  | _ :: _, [], h => by simp [ShapeOK] at h

theorem Reach.length {σ : ℤ} {sh : List Port} {ls : List ℕ} (h : Reach σ sh ls) :
    ls.length = sh.length := by
  obtain ⟨U, V, E, ps, _, hS, _, rfl⟩ := h
  simp [lens, hS.length]

theorem Reach.part2 {σ : ℤ} (σ' : ℤ) {sh sh' : List Port} {ls : List ℕ} {u v k : ℕ}
    {acts : List Act} (h : Reach σ sh ls) (hv : Valid σ u v k acts sh sh')
    (hσ : σ + k - u - v = σ') : Reach σ' sh' (alen acts ls) := hσ ▸ h.part hv

theorem Reach.pumpZ {σ : ℤ} {sh : List Port} {u v : ℕ} {acts : List Act}
    (hv : Valid σ u v (u + v) acts sh sh) (hj : noJoin acts = true)
    (hl : acts.length = sh.length) (H : ℕ) {ls : List ℕ} (h : Reach σ sh ls) :
    Reach σ sh (List.zipWith (fun l b => l + H * b) ls (blen acts)) := by
  have := Reach.pump hv H h
  rwa [iter_alen acts hj H ls (by rw [hl, h.length])] at this

theorem Reach.swapTo {σ : ℤ} {sh : List Port} {ls : List ℕ} (h : Reach σ sh ls) (i : ℕ)
    (sh' : List Port) (hs : swapAt i sh = sh') : Reach σ sh' (swapAt i ls) :=
  hs ▸ h.swap i

@[simp] theorem swapAt_zero_cons_cons {α : Type} (a b : α) (l : List α) :
    swapAt 0 (a :: b :: l) = b :: a :: l := rfl

@[simp] theorem swapAt_succ_cons {α : Type} (i : ℕ) (a : α) (l : List α) :
    swapAt (i + 1) (a :: l) = a :: swapAt i l := rfl

def swaps {α : Type} (is : List ℕ) (l : List α) : List α := is.foldl (fun l i => swapAt i l) l

theorem Reach.swaps : ∀ (is : List ℕ) {σ : ℤ} {sh : List Port} {ls : List ℕ},
    Reach σ sh ls → Reach σ (Grid.swaps is sh) (Grid.swaps is ls)
  | [], _, _, _, h => h
  | i :: is, _, _, _, h => Reach.swaps is (h.swap i)

theorem Reach.swapsTo {σ : ℤ} {sh : List Port} {ls : List ℕ} (h : Reach σ sh ls) (is : List ℕ)
    (sh' : List Port) (hs : Grid.swaps is sh = sh') : Reach σ sh' (Grid.swaps is ls) :=
  hs ▸ h.swaps is

@[simp] theorem swaps_nil {α : Type} (l : List α) : Grid.swaps [] l = l := rfl
@[simp] theorem swaps_cons {α : Type} (i : ℕ) (is : List ℕ) (l : List α) :
    Grid.swaps (i :: is) l = Grid.swaps is (swapAt i l) := rfl

end AlphaSupply.Grid
