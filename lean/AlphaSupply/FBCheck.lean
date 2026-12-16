import AlphaSupply.Leaf
import AlphaSupply.Basic

/-!
# A linear-time checker for explicit four-arm hub-zero α-labelings

`certB arms` tests `LAlpha arms` for a list of four arms:
duplicate detection is done with a bit set held in one natural number
(the kernel computes `|||`, `<<<` and `testBit` on literals with GMP), so the
check is linear in the number of vertices.  `certB_sound` proves soundness;
`RAllC` lifts it to a whole list of certificates.
-/
namespace AlphaSupply.FBC
open Ariadne

/-! ### Bit-set duplicate test -/

def nodupB : ℕ → List ℕ → Bool
  | _, [] => true
  | m, x :: xs => !(m.testBit x) && nodupB (m ||| (1 <<< x)) xs

theorem nodupB_sound : ∀ (m : ℕ) (l : List ℕ), nodupB m l = true →
    l.Nodup ∧ ∀ x ∈ l, m.testBit x = false
  | _, [], _ => by simp
  | m, x :: xs, h => by
    simp only [nodupB, Bool.and_eq_true, Bool.not_eq_true'] at h
    obtain ⟨hnd, hx⟩ := nodupB_sound _ xs h.2
    refine ⟨List.nodup_cons.2 ⟨fun hm => ?_, hnd⟩, ?_⟩
    · have := hx x hm
      simp [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow_self] at this
    · intro y hy
      rcases List.mem_cons.1 hy with rfl | hy
      · exact h.1
      · have := hx y hy
        rw [Nat.testBit_or, Bool.or_eq_false_iff] at this
        exact this.1

/-- A duplicate-free list inside a duplicate-free target of no greater length is a
permutation of it. -/
theorem perm_of_sub {l t : List ℕ} (hl : l.Nodup) (hs : ∀ x ∈ l, x ∈ t)
    (hlen : t.length ≤ l.length) : l.Perm t :=
  (hl.subperm hs).perm_of_length_le hlen

/-- `l` is a permutation of `lo, lo+1, …, lo+len-1`. -/
def rangeB (lo len : ℕ) (l : List ℕ) : Bool :=
  l.length == len && l.all (fun x => lo ≤ x && x < lo + len) && nodupB 0 l

theorem rangeB_sound {lo len : ℕ} {l : List ℕ} (h : rangeB lo len l = true) :
    l.Perm ((List.range len).map (· + lo)) := by
  simp only [rangeB, Bool.and_eq_true, beq_iff_eq, List.all_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hlen, hall⟩, hnd⟩ := h
  refine perm_of_sub (nodupB_sound 0 l hnd).1 (fun x hx => ?_) (by simp [hlen])
  have := hall x hx
  exact List.mem_map.2 ⟨x - lo, List.mem_range.2 (by omega), by omega⟩

/-! ### Alternation -/

def altB (K : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | d, x :: xs => (if d % 2 = 0 then decide (K < x) else decide (x ≤ K)) && altB K (d + 1) xs

theorem altB_sound (K : ℕ) : ∀ (d : ℕ) (a : List ℕ), altB K d a = true → AltFrom K d a
  | _, [], _ => trivial
  | d, x :: xs, h => by
    simp only [altB, Bool.and_eq_true] at h
    refine ⟨?_, altB_sound K (d + 1) xs h.2⟩
    have h1 := h.1
    split at h1 <;> simp_all

/-! ### Whole certificates -/

def certB (arms : List (List ℕ)) : Bool :=
  arms.length == 4 &&
  rangeB 0 (lsum arms + 1) (0 :: arms.flatten) &&
  rangeB 1 (lsum arms) (arms.flatMap armEdges) &&
  arms.all (fun a => altB (lcut arms) 0 a)

theorem certB_lalpha {arms : List (List ℕ)} (h : certB arms = true) : LAlpha arms := by
  simp only [certB, Bool.and_eq_true, List.all_eq_true] at h
  obtain ⟨⟨⟨_, hv⟩, he⟩, ha⟩ := h
  refine ⟨?_, ?_, fun a ha' => altB_sound _ 0 a (ha a ha')⟩
  · have := rangeB_sound hv; simpa using this
  · exact rangeB_sound he

def lens4 (arms : List (List ℕ)) : ℕ × ℕ × ℕ × ℕ :=
  ((arms.getD 0 []).length, (arms.getD 1 []).length, (arms.getD 2 []).length,
    (arms.getD 3 []).length)

theorem certB_alpha {arms : List (List ℕ)} (h : certB arms = true) :
    Alpha ![(lens4 arms).1, (lens4 arms).2.1, (lens4 arms).2.2.1, (lens4 arms).2.2.2] := by
  have hl : arms.length = 4 := by
    simp only [certB, Bool.and_eq_true, beq_iff_eq] at h; exact h.1.1.1
  match arms, hl, h with
  | [A0, A1, A2, A3], _, h =>
    exact LAlpha.toAlpha (Plain.hasShape A0 A1 A2 A3) (certB_lalpha h)

/-! ### Packed certificates

A certificate is `[a, b, c, n, m0, m1, m2, m3]`: arm `i` has the labels of `mᵢ` written in
base 512 (least significant digit first, `ℓᵢ` digits). -/

def dec : ℕ → ℕ → List ℕ
  | 0, _ => []
  | k + 1, m => m % 512 :: dec k (m / 512)

theorem length_dec : ∀ k m, (dec k m).length = k
  | 0, _ => rfl
  | k + 1, m => by simp [dec, length_dec k]

def armsOf (c : List ℕ) : List (List ℕ) :=
  [dec (c.getD 0 0) (c.getD 4 0), dec (c.getD 1 0) (c.getD 5 0), dec (c.getD 2 0) (c.getD 6 0),
    dec (c.getD 3 0) (c.getD 7 0)]

def keyOf (c : List ℕ) : ℕ × ℕ × ℕ × ℕ := (c.getD 0 0, c.getD 1 0, c.getD 2 0, c.getD 3 0)

theorem cert_alpha {c : List ℕ} (h : certB (armsOf c) = true) :
    Alpha ![c.getD 0 0, c.getD 1 0, c.getD 2 0, c.getD 3 0] := by
  have := certB_alpha h
  simpa [lens4, armsOf, length_dec] using this

def allB : List (List ℕ) → Bool
  | [] => true
  | c :: cs => certB (armsOf c) && allB cs

end AlphaSupply.FBC

namespace AlphaSupply.FB
open Ariadne

/-- Every listed tuple has a hub-zero α-labeling. -/
def RAll : List (ℕ × ℕ × ℕ × ℕ) → Prop
  | [] => True
  | x :: xs => Alpha ![x.1, x.2.1, x.2.2.1, x.2.2.2] ∧ RAll xs

theorem RAll.cons' {a b c n : ℕ} {xs : List (ℕ × ℕ × ℕ × ℕ)} (h : Alpha ![a, b, c, n])
    (t : RAll xs) : RAll ((a, b, c, n) :: xs) := ⟨h, t⟩

theorem RAll.mem : ∀ {L : List (ℕ × ℕ × ℕ × ℕ)}, RAll L → ∀ x ∈ L,
    Alpha ![x.1, x.2.1, x.2.2.1, x.2.2.2]
  | [], _, _, h => by simp at h
  | y :: ys, h, x, hx => by
    rcases List.mem_cons.1 hx with rfl | hx
    · exact h.1
    · exact RAll.mem h.2 x hx

theorem RAll.append : ∀ {L1 L2 : List (ℕ × ℕ × ℕ × ℕ)}, RAll L1 → RAll L2 → RAll (L1 ++ L2)
  | [], _, _, h2 => h2
  | _ :: _, _, h1, h2 => ⟨h1.1, RAll.append h1.2 h2⟩

/-! ### Arm permutations -/

theorem pm0123 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x1, x2, x3] :=
  h.reindex ⟨![0, 1, 2, 3], ![0, 1, 2, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm0132 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x1, x3, x2] :=
  h.reindex ⟨![0, 1, 3, 2], ![0, 1, 3, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm0213 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x2, x1, x3] :=
  h.reindex ⟨![0, 2, 1, 3], ![0, 2, 1, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm0231 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x2, x3, x1] :=
  h.reindex ⟨![0, 3, 1, 2], ![0, 2, 3, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm0312 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x3, x1, x2] :=
  h.reindex ⟨![0, 2, 3, 1], ![0, 3, 1, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm0321 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x0, x3, x2, x1] :=
  h.reindex ⟨![0, 3, 2, 1], ![0, 3, 2, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1023 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x0, x2, x3] :=
  h.reindex ⟨![1, 0, 2, 3], ![1, 0, 2, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1032 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x0, x3, x2] :=
  h.reindex ⟨![1, 0, 3, 2], ![1, 0, 3, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1203 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x2, x0, x3] :=
  h.reindex ⟨![2, 0, 1, 3], ![1, 2, 0, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1230 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x2, x3, x0] :=
  h.reindex ⟨![3, 0, 1, 2], ![1, 2, 3, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1302 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x3, x0, x2] :=
  h.reindex ⟨![2, 0, 3, 1], ![1, 3, 0, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm1320 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x1, x3, x2, x0] :=
  h.reindex ⟨![3, 0, 2, 1], ![1, 3, 2, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2013 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x0, x1, x3] :=
  h.reindex ⟨![1, 2, 0, 3], ![2, 0, 1, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2031 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x0, x3, x1] :=
  h.reindex ⟨![1, 3, 0, 2], ![2, 0, 3, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2103 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x1, x0, x3] :=
  h.reindex ⟨![2, 1, 0, 3], ![2, 1, 0, 3], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2130 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x1, x3, x0] :=
  h.reindex ⟨![3, 1, 0, 2], ![2, 1, 3, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2301 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x3, x0, x1] :=
  h.reindex ⟨![2, 3, 0, 1], ![2, 3, 0, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm2310 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x2, x3, x1, x0] :=
  h.reindex ⟨![3, 2, 0, 1], ![2, 3, 1, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3012 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x0, x1, x2] :=
  h.reindex ⟨![1, 2, 3, 0], ![3, 0, 1, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3021 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x0, x2, x1] :=
  h.reindex ⟨![1, 3, 2, 0], ![3, 0, 2, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3102 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x1, x0, x2] :=
  h.reindex ⟨![2, 1, 3, 0], ![3, 1, 0, 2], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3120 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x1, x2, x0] :=
  h.reindex ⟨![3, 1, 2, 0], ![3, 1, 2, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3201 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x2, x0, x1] :=
  h.reindex ⟨![2, 3, 1, 0], ![3, 2, 0, 1], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)
theorem pm3210 {x0 x1 x2 x3 : ℕ} (h : Alpha ![x0, x1, x2, x3]) : Alpha ![x3, x2, x1, x0] :=
  h.reindex ⟨![3, 2, 1, 0], ![3, 2, 1, 0], by decide, by decide⟩ (fun i => by fin_cases i <;> rfl)

theorem allB_rall : ∀ cs : List (List ℕ), FBC.allB cs = true → RAll (cs.map FBC.keyOf)
  | [], _ => trivial
  | c :: cs, h => by
    simp only [FBC.allB, Bool.and_eq_true] at h
    exact ⟨FBC.cert_alpha h.1, allB_rall cs h.2⟩

end AlphaSupply.FB

namespace AlphaSupply.FBC

end AlphaSupply.FBC
