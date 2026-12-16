import AlphaSupply.Spec
import Ariadne.Cert.Basic
import Ariadne.Core.Fusion.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.List.Nodup

/-!
# List-form hub-zero α-labelings

A four-arm (or any-arm) labeling is given as the list of its arms, each arm
listed from the hub outwards.  `LAlpha arms` states, with the hub labelled `0`,

* the hub label together with all arm labels is a permutation of `0..q`;
* the edge differences are a permutation of `1..q`;
* along every arm, labels at even depth (0-based) exceed the cut
  `K = Σ ⌊ℓᵢ/2⌋` and labels at odd depth are at most `K`.

`LAlpha.toAlpha` converts this to Ariadne's `HasAlphaHubZero`.
-/
namespace AlphaSupply
open Ariadne

/-- Edge differences along an arm, starting from a previous label. -/
def edgesFrom : ℕ → List ℕ → List ℕ
  | _, [] => []
  | p, x :: xs => absDiff p x :: edgesFrom x xs

def armEdges (a : List ℕ) : List ℕ := edgesFrom 0 a

/-- Depth parity alternation around the cut `K`. -/
def AltFrom (K : ℕ) : ℕ → List ℕ → Prop
  | _, [] => True
  | d, x :: xs => (if d % 2 = 0 then K < x else x ≤ K) ∧ AltFrom K (d + 1) xs

instance (K d : ℕ) (a : List ℕ) : Decidable (AltFrom K d a) := by
  induction a generalizing d with
  | nil => exact isTrue trivial
  | cons x xs ih => unfold AltFrom; exact instDecidableAnd

def lsum (arms : List (List ℕ)) : ℕ := (arms.map List.length).sum
def lcut (arms : List (List ℕ)) : ℕ := (arms.map (fun a => a.length / 2)).sum

/-- List-form hub-zero α-labeling. -/
structure LAlpha (arms : List (List ℕ)) : Prop where
  verts : (0 :: arms.flatten).Perm (List.range (lsum arms + 1))
  edges : (arms.flatMap armEdges).Perm ((List.range (lsum arms)).map (· + 1))
  alt : ∀ a ∈ arms, AltFrom (lcut arms) 0 a

instance (arms : List (List ℕ)) : Decidable (LAlpha arms) :=
  decidable_of_iff ((0 :: arms.flatten).Perm (List.range (lsum arms + 1)) ∧
      (arms.flatMap armEdges).Perm ((List.range (lsum arms)).map (· + 1)) ∧
      ∀ a ∈ arms, AltFrom (lcut arms) 0 a)
    ⟨fun ⟨a, b, c⟩ => ⟨a, b, c⟩, fun ⟨a, b, c⟩ => ⟨a, b, c⟩⟩

/-! ### Index lemmas -/

theorem length_edgesFrom (p : ℕ) (a : List ℕ) : (edgesFrom p a).length = a.length := by
  induction a generalizing p with
  | nil => rfl
  | cons x xs ih => simp [edgesFrom, ih]

theorem length_armEdges (a : List ℕ) : (armEdges a).length = a.length :=
  length_edgesFrom 0 a

theorem getElem_edgesFrom (p : ℕ) (a : List ℕ) (d : ℕ) (hd : d < a.length) :
    (edgesFrom p a)[d]'(by rw [length_edgesFrom]; exact hd) =
      absDiff (if d = 0 then p else a[d - 1]'(by omega)) a[d] := by
  induction a generalizing p d with
  | nil => simp at hd
  | cons x xs ih =>
    cases d with
    | zero => simp [edgesFrom]
    | succ d =>
      simp only [edgesFrom, List.getElem_cons_succ]
      rw [ih x d (by simpa using hd)]
      cases d with
      | zero => simp
      | succ d => simp

theorem altFrom_getElem {K d0 : ℕ} {a : List ℕ} (h : AltFrom K d0 a) (d : ℕ) (hd : d < a.length) :
    (if (d0 + d) % 2 = 0 then K < a[d] else a[d] ≤ K) := by
  induction a generalizing d0 d with
  | nil => simp at hd
  | cons x xs ih =>
    obtain ⟨h1, h2⟩ := h
    cases d with
    | zero => simpa using h1
    | succ d =>
      have := ih h2 d (by simpa using hd)
      simp only [List.getElem_cons_succ]
      rwa [show d0 + (d + 1) = d0 + 1 + d by omega]

/-- Elements at distinct positions of a duplicate-free flattened list differ. -/
theorem flatten_getElem_inj {L : List (List ℕ)} (h : L.flatten.Nodup)
    {i j d e : ℕ} (hi : i < L.length) (hj : j < L.length)
    (hd : d < L[i].length) (he : e < L[j].length)
    (hv : L[i][d] = L[j][e]) : i = j ∧ d = e := by
  rw [List.nodup_flatten] at h
  obtain ⟨hn, hp⟩ := h
  by_cases hij : i = j
  · subst hij
    refine ⟨rfl, ?_⟩
    exact (List.Nodup.getElem_inj_iff (hn _ (List.getElem_mem hi))).mp hv
  · exfalso
    rw [List.pairwise_iff_getElem] at hp
    rcases Nat.lt_or_gt_of_ne hij with hlt | hlt
    · exact hp i j hi hj hlt (List.getElem_mem hd) (hv ▸ List.getElem_mem he)
    · exact hp j i hj hi hlt (List.getElem_mem he) (hv ▸ List.getElem_mem hd)

theorem mem_flatten_of_getElem {L : List (List ℕ)} {i d : ℕ} (hi : i < L.length)
    (hd : d < L[i].length) : L[i][d] ∈ L.flatten :=
  List.mem_flatten.mpr ⟨L[i], List.getElem_mem hi, List.getElem_mem hd⟩

/-! ### Conversion -/

theorem fromArms_some {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)}
    (hs : HasShape S arms) (p : ArmPoint S) :
    fromArms S 0 arms (some p) =
      (arms[p.1.val]'(by rw [hs.1]; exact p.1.isLt))[p.2.val]'(by
        have := hs.2 p.1; have h2 := p.2.isLt
        simp only [List.getD_eq_getElem?_getD,
          List.getElem?_eq_getElem (show p.1.val < arms.length by rw [hs.1]; exact p.1.isLt),
          Option.getD_some] at this
        omega) := by
  have hi : p.1.val < arms.length := by rw [hs.1]; exact p.1.isLt
  simp only [fromArms, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
  have hl := hs.2 p.1
  simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some] at hl
  have hd : p.2.val < arms[p.1.val].length := by have := p.2.isLt; omega
  rw [List.getElem?_eq_getElem hd]
  rfl

theorem lsum_eq_edgeCount {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)} (hs : HasShape S arms) :
    lsum arms = edgeCount S := by
  unfold lsum edgeCount
  obtain ⟨hlen, hl⟩ := hs
  subst hlen
  rw [← List.sum_ofFn]
  congr 1
  apply List.ext_getElem (by simp)
  intro k h1 h2
  simp only [List.getElem_map, List.getElem_ofFn]
  have := hl ⟨k, by simpa using h1⟩
  simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simpa using h1),
    Option.getD_some] at this
  exact this

theorem lcut_eq_kappa {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)} (hs : HasShape S arms) :
    lcut arms = kappa S := by
  unfold lcut kappa
  obtain ⟨hlen, hl⟩ := hs
  subst hlen
  rw [← List.sum_ofFn]
  congr 1
  apply List.ext_getElem (by simp)
  intro k h1 h2
  simp only [List.getElem_map, List.getElem_ofFn]
  have := hl ⟨k, by simpa using h1⟩
  simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simpa using h1),
    Option.getD_some] at this
  rw [this]


theorem fromArms_parent {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)}
    (hs : HasShape S arms) (p : ArmPoint S) (hd : p.2.val < (arms[p.1.val]'(by
        rw [hs.1]; exact p.1.isLt)).length) :
    fromArms S 0 arms (parent p) =
      if p.2.val = 0 then 0 else (arms[p.1.val]'(by rw [hs.1]; exact p.1.isLt))[p.2.val - 1]'(by
        omega) := by
  unfold parent
  by_cases h : p.2.val = 0
  · rw [dif_pos h, if_pos h]; rfl
  · rw [dif_neg h, if_neg h, fromArms_some hs]

theorem edgeLabel_fromArms {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)}
    (hs : HasShape S arms) (p : ArmPoint S) (hd : p.2.val < (arms[p.1.val]'(by
        rw [hs.1]; exact p.1.isLt)).length) :
    edgeLabel (fromArms S 0 arms) p =
      (armEdges (arms[p.1.val]'(by rw [hs.1]; exact p.1.isLt)))[p.2.val]'(by
        rw [length_armEdges]; exact hd) := by
  unfold armEdges
  rw [getElem_edgesFrom 0 _ p.2.val hd]
  unfold edgeLabel
  rw [fromArms_some hs p, fromArms_parent hs p hd]

/-- A list-form α-labeling of the right shape gives the α-cutoff property of `fromArms`. -/
theorem LAlpha.alphaCutoff {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)}
    (hs : HasShape S arms) (h : LAlpha arms) : AlphaCutoff (fromArms S 0 arms) (kappa S) := by
  have hq := lsum_eq_edgeCount hs
  have hK := lcut_eq_kappa hs
  have hlen := hs.1
  have hidx : ∀ p : ArmPoint S, p.1.val < arms.length := fun p => by rw [hlen]; exact p.1.isLt
  have hdx : ∀ p : ArmPoint S, p.2.val < (arms[p.1.val]'(hidx p)).length := by
    intro p
    have hl := hs.2 p.1
    simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (hidx p),
      Option.getD_some] at hl
    have := p.2.isLt; omega
  have hnd : (0 :: arms.flatten).Nodup := h.verts.nodup_iff.mpr (List.nodup_range)
  have hnd' : arms.flatten.Nodup := (List.nodup_cons.mp hnd).2
  have h0 : (0 : ℕ) ∉ arms.flatten := (List.nodup_cons.mp hnd).1
  have hmem : ∀ x ∈ arms.flatten, x < lsum arms + 1 := by
    intro x hx
    have := h.verts.subset (List.mem_cons_of_mem 0 hx)
    simpa using this
  have hend : (arms.flatMap armEdges).Nodup := h.edges.nodup_iff.mpr
    ((List.nodup_range).map (fun a b hab => by simpa using hab))
  have hemem : ∀ x ∈ arms.flatMap armEdges, 1 ≤ x ∧ x < 1 + lsum arms := by
    intro x hx
    have := h.edges.subset hx
    simp only [List.mem_map, List.mem_range] at this
    obtain ⟨y, hy, rfl⟩ := this
    omega
  refine ⟨⟨?_, ?_⟩, kappa_le_edgeCount S, ?_⟩
  · -- vertices
    apply ExactRange.of_bounds_injective (by rw [card_spiderVertex])
    · intro v
      cases v with
      | none => simp [fromArms]
      | some p =>
        rw [fromArms_some hs p]
        have := hmem _ (mem_flatten_of_getElem (hidx p) (hdx p))
        rw [hq] at this
        omega
    · intro u v huv
      cases u with
      | none =>
        cases v with
        | none => rfl
        | some p =>
          exfalso
          change 0 = fromArms S 0 arms (some p) at huv
          rw [fromArms_some hs p] at huv
          exact h0 (huv ▸ mem_flatten_of_getElem (hidx p) (hdx p))
      | some p =>
        cases v with
        | none =>
          exfalso
          change fromArms S 0 arms (some p) = 0 at huv
          rw [fromArms_some hs p] at huv
          exact h0 (huv ▸ mem_flatten_of_getElem (hidx p) (hdx p))
        | some p' =>
          rw [fromArms_some hs p, fromArms_some hs p'] at huv
          obtain ⟨h1, h2⟩ := flatten_getElem_inj hnd' (hidx p) (hidx p') (hdx p) (hdx p') huv
          rcases p with ⟨⟨i, hi⟩, ⟨d, hd⟩⟩
          rcases p' with ⟨⟨i', hi'⟩, ⟨d', hd'⟩⟩
          simp only at h1 h2
          subst h1; subst h2
          rfl
  · -- edges
    have hflat : arms.flatMap armEdges = (arms.map armEdges).flatten := by
      simp [List.flatMap]
    have hlenE : (arms.map armEdges).length = arms.length := by simp
    have hendf : (arms.map armEdges).flatten.Nodup := hflat ▸ hend
    apply ExactRange.of_bounds_injective (by rw [card_armPoint])
    · intro p
      rw [edgeLabel_fromArms hs p (hdx p)]
      have hm : (armEdges arms[p.1.val])[p.2.val]'(by rw [length_armEdges]; exact hdx p) ∈
          arms.flatMap armEdges := by
        rw [List.mem_flatMap]
        exact ⟨_, List.getElem_mem (hidx p), List.getElem_mem _⟩
      have := hemem _ hm
      rw [hq] at this
      omega
    · intro p p' hpp
      rw [edgeLabel_fromArms hs p (hdx p), edgeLabel_fromArms hs p' (hdx p')] at hpp
      have hi1 : p.1.val < (arms.map armEdges).length := by rw [hlenE]; exact hidx p
      have hi2 : p'.1.val < (arms.map armEdges).length := by rw [hlenE]; exact hidx p'
      have hd1 : p.2.val < ((arms.map armEdges)[p.1.val]'hi1).length := by
        simp only [List.getElem_map, length_armEdges]; exact hdx p
      have hd2 : p'.2.val < ((arms.map armEdges)[p'.1.val]'hi2).length := by
        simp only [List.getElem_map, length_armEdges]; exact hdx p'
      have hv : ((arms.map armEdges)[p.1.val]'hi1)[p.2.val]'hd1 =
          ((arms.map armEdges)[p'.1.val]'hi2)[p'.2.val]'hd2 := by
        simp only [List.getElem_map]; exact hpp
      obtain ⟨h1, h2⟩ := flatten_getElem_inj hendf hi1 hi2 hd1 hd2 hv
      rcases p with ⟨⟨i, hi⟩, ⟨d, hd⟩⟩
      rcases p' with ⟨⟨i', hi'⟩, ⟨d', hd'⟩⟩
      simp only at h1 h2
      subst h1; subst h2
      rfl
  · -- crossing
    intro p
    have ha := h.alt _ (List.getElem_mem (hidx p))
    rw [hK] at ha
    have hc := altFrom_getElem ha p.2.val (hdx p)
    simp only [Nat.zero_add] at hc
    rw [fromArms_some hs p, fromArms_parent hs p (hdx p)]
    unfold Crosses
    by_cases h0' : p.2.val = 0
    · rw [if_pos h0']
      rw [if_pos (by omega)] at hc
      exact Or.inl ⟨Nat.zero_le _, hc⟩
    · rw [if_neg h0']
      have hc' := altFrom_getElem ha (p.2.val - 1) (by have := hdx p; omega)
      simp only [Nat.zero_add] at hc'
      by_cases he : p.2.val % 2 = 0
      · rw [if_pos he] at hc
        rw [if_neg (by omega)] at hc'
        omega
      · rw [if_neg he] at hc
        rw [if_pos (by omega)] at hc'
        omega

/-- **Conversion.**  A list-form α-labeling of the right shape is an Ariadne
hub-zero α-labeling. -/
theorem LAlpha.toAlpha {n : ℕ} {S : Fin n → ℕ} {arms : List (List ℕ)}
    (hs : HasShape S arms) (h : LAlpha arms) : HasAlphaHubZero S :=
  ⟨fromArms S 0 arms, rfl, h.alphaCutoff hs⟩

end AlphaSupply
