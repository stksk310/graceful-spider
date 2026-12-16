import AlphaSupply.FBCheck

/-!
# Finite bridge: the kernel-checked coverage walk

`genB a b c n` is a boolean test that one of the proved general theorems applies to the
sorted tuple `a ≤ b ≤ c ≤ n` (any arm may serve as the tail); its soundness is proved in
`FBBase`.  `checkN n R1 R2` walks every sorted triple `2 ≤ a ≤ b ≤ c ≤ n` (in the order
`c`, `b`, `a` descending) and requires each tuple not covered by `genB` to be the next entry
of one of the two residual lists.  `checkN_sound` turns a successful walk into coverage.
-/
namespace AlphaSupply.FB
open Ariadne

abbrev Q := ℕ × ℕ × ℕ × ℕ

/-! ### The general test -/

def admB (M r : ℕ) : Bool := 2 * r + 1 ≤ M && (r == 0 || M != 4 * r + 1)

def exc3B (a b c : ℕ) : Bool := c ≤ 6 && decide (exceptional3 a b c)

/-- Uniform, joint, direct (a ≥ 4), direct (a ∈ {2,3}) routers and the three-arm cone. -/
def g3 (s1 s2 s3 τ : ℕ) : Bool :=
  (2 ≤ s1 && s1 + 8 ≤ s2 && s2 + 8 ≤ s3 && s3 / 2 + 23 ≤ τ) ||
  (2 ≤ s1 && s1 + 8 ≤ s2 && s2 ≤ s3 && s3 < s2 + 8 && s2 / 2 + 26 ≤ τ) ||
  (4 ≤ s1 && s1 ≤ s2 && s2 ≤ s1 + 7 && s1 + 8 ≤ s3 && s3 / 2 + 23 ≤ τ) ||
  ((s1 == 2 || s1 == 3) && s1 + 1 ≤ s2 && s2 ≤ s1 + 7 && 12 ≤ s3 && s2 ≤ s3 &&
    s3 / 2 + 23 ≤ τ) ||
  (2 ≤ s1 && s1 ≤ s2 && s2 ≤ s3 && !exc3B s1 s2 s3 && admB τ (s1 / 2 + s2 / 2 + s3 / 2))

def tinyB (a b c : ℕ) : Bool :=
  (a == 2 && b == 2 && c == 3) || (a == 2 && b == 3 && c == 3) || (a == 3 && b == 3 && c == 3) ||
  (a == 3 && b == 4 && c == 4) || (a == 4 && b == 4 && c == 5)

def genB (a b c n : ℕ) : Bool :=
  (a == 2 && b == 2) || (a == 3 && b == 3 && 22 ≤ c) || tinyB a b c ||
  g3 a b c n || g3 a b n c || g3 a c n b || g3 b c n a

/-! ### The walk -/

def pop (x : Q) : List Q → Option (List Q)
  | r :: rs => if r = x then some rs else none
  | [] => none

def stepB (g : Bool) (x : Q) (R : List Q × List Q) : Option (List Q × List Q) :=
  if g then some R else
  match pop x R.1 with
  | some r1 => some (r1, R.2)
  | none => (pop x R.2).map fun r2 => (R.1, r2)

def loopA (n b c : ℕ) : ℕ → List Q × List Q → Option (List Q × List Q)
  | 0, R => some R
  | k + 1, R =>
    if k + 1 < 2 then some R else
    match stepB (genB (k + 1) b c n) (k + 1, b, c, n) R with
    | some R' => loopA n b c k R'
    | none => none

def loopB (n c : ℕ) : ℕ → List Q × List Q → Option (List Q × List Q)
  | 0, R => some R
  | k + 1, R =>
    match loopA n (k + 1) c (k + 1) R with
    | some R' => loopB n c k R'
    | none => none

def loopC (n : ℕ) : ℕ → List Q × List Q → Option (List Q × List Q)
  | 0, R => some R
  | k + 1, R =>
    match loopB n (k + 1) (k + 1) R with
    | some R' => loopC n k R'
    | none => none

def checkN (n : ℕ) (R1 R2 : List Q) : Bool := (loopC n n (R1, R2)).isSome

/-! ### Soundness of the walk -/

def Sub (R' R : List Q × List Q) : Prop := (∀ y ∈ R'.1, y ∈ R.1) ∧ (∀ y ∈ R'.2, y ∈ R.2)

theorem Sub.refl (R : List Q × List Q) : Sub R R := ⟨fun _ h => h, fun _ h => h⟩

theorem Sub.trans {R'' R' R : List Q × List Q} (h1 : Sub R'' R') (h2 : Sub R' R) : Sub R'' R :=
  ⟨fun y hy => h2.1 y (h1.1 y hy), fun y hy => h2.2 y (h1.2 y hy)⟩

def In (x : Q) (R : List Q × List Q) : Prop := x ∈ R.1 ∨ x ∈ R.2

theorem In.mono {x : Q} {R' R : List Q × List Q} (h : In x R') (s : Sub R' R) : In x R :=
  h.elim (fun h => Or.inl (s.1 _ h)) (fun h => Or.inr (s.2 _ h))

theorem pop_sound {x : Q} : ∀ {l l' : List Q}, pop x l = some l' → x ∈ l ∧ ∀ y ∈ l', y ∈ l
  | r :: rs, l', h => by
    by_cases hr : r = x
    · simp only [pop, hr, if_true, Option.some.injEq] at h
      subst h; subst hr; exact ⟨List.mem_cons_self, fun y hy => List.mem_cons_of_mem _ hy⟩
    · simp [pop, hr] at h
  | [], _, h => by cases h

theorem stepB_sound {g : Bool} {x : Q} {R R' : List Q × List Q} (h : stepB g x R = some R') :
    (g = true ∨ In x R) ∧ Sub R' R := by
  unfold stepB at h
  by_cases hg : g = true
  · rw [if_pos hg] at h; cases h; exact ⟨Or.inl hg, Sub.refl _⟩
  · rw [if_neg hg] at h
    split at h
    · rename_i r1 hp
      cases h
      obtain ⟨hx, hs⟩ := pop_sound hp
      exact ⟨Or.inr (Or.inl hx), hs, fun _ h => h⟩
    · obtain ⟨r2, hp, rfl⟩ := Option.map_eq_some_iff.1 h
      obtain ⟨hx, hs⟩ := pop_sound hp
      exact ⟨Or.inr (Or.inr hx), fun _ h => h, hs⟩

def Cov (n : ℕ) (R : List Q × List Q) (a b c : ℕ) : Prop :=
  genB a b c n = true ∨ In (a, b, c, n) R

theorem Cov.mono {n a b c : ℕ} {R' R : List Q × List Q} (h : Cov n R' a b c) (s : Sub R' R) :
    Cov n R a b c := h.imp id (fun h => h.mono s)

theorem loopA_sound (n b c : ℕ) : ∀ (k : ℕ) (R R' : List Q × List Q), loopA n b c k R = some R' →
    (∀ a, 2 ≤ a → a ≤ k → Cov n R a b c) ∧ Sub R' R
  | 0, R, R', h => by
    simp only [loopA, Option.some.injEq] at h; subst h
    exact ⟨fun a h2 hk => absurd hk (by omega), Sub.refl _⟩
  | k + 1, R, R', h => by
    unfold loopA at h
    split at h
    · cases h; exact ⟨fun a h2 hk => absurd hk (by omega), Sub.refl _⟩
    · split at h
      · rename_i R1 hs
        obtain ⟨hc, hsub⟩ := stepB_sound hs
        obtain ⟨ih, hsub'⟩ := loopA_sound n b c k R1 R' h
        refine ⟨fun a h2 hk => ?_, hsub'.trans hsub⟩
        rcases Nat.lt_or_ge a (k + 1) with hlt | hge
        · exact (ih a h2 (by omega)).mono hsub
        · have : a = k + 1 := by omega
          subst this; exact hc
      · cases h

theorem loopB_sound (n c : ℕ) : ∀ (k : ℕ) (R R' : List Q × List Q), loopB n c k R = some R' →
    (∀ a b, 2 ≤ a → a ≤ b → b ≤ k → Cov n R a b c) ∧ Sub R' R
  | 0, R, R', h => by
    simp only [loopB, Option.some.injEq] at h; subst h
    exact ⟨fun a b h2 hab hk => absurd hk (by omega), Sub.refl _⟩
  | k + 1, R, R', h => by
    unfold loopB at h
    split at h
    · rename_i R1 hs
      obtain ⟨hc, hsub⟩ := loopA_sound n (k + 1) c (k + 1) R R1 hs
      obtain ⟨ih, hsub'⟩ := loopB_sound n c k R1 R' h
      refine ⟨fun a b h2 hab hk => ?_, hsub'.trans hsub⟩
      rcases Nat.lt_or_ge b (k + 1) with hlt | hge
      · exact (ih a b h2 hab (by omega)).mono hsub
      · have : b = k + 1 := by omega
        subst this; exact hc a h2 hab
    · cases h

theorem loopC_sound (n : ℕ) : ∀ (k : ℕ) (R R' : List Q × List Q), loopC n k R = some R' →
    (∀ a b c, 2 ≤ a → a ≤ b → b ≤ c → c ≤ k → Cov n R a b c) ∧ Sub R' R
  | 0, R, R', h => by
    simp only [loopC, Option.some.injEq] at h; subst h
    exact ⟨fun a b c h2 hab hbc hk => absurd hk (by omega), Sub.refl _⟩
  | k + 1, R, R', h => by
    unfold loopC at h
    split at h
    · rename_i R1 hs
      obtain ⟨hc, hsub⟩ := loopB_sound n (k + 1) (k + 1) R R1 hs
      obtain ⟨ih, hsub'⟩ := loopC_sound n k R1 R' h
      refine ⟨fun a b c h2 hab hbc hk => ?_, hsub'.trans hsub⟩
      rcases Nat.lt_or_ge c (k + 1) with hlt | hge
      · exact (ih a b c h2 hab hbc (by omega)).mono hsub
      · have : c = k + 1 := by omega
        subst this; exact hc a b h2 hab hbc
    · cases h

theorem checkN_sound {n : ℕ} {R1 R2 : List Q} (h : checkN n R1 R2 = true) {a b c : ℕ}
    (h2 : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hcn : c ≤ n) :
    genB a b c n = true ∨ (a, b, c, n) ∈ R1 ∨ (a, b, c, n) ∈ R2 := by
  unfold checkN at h
  obtain ⟨R', hR'⟩ := Option.isSome_iff_exists.1 h
  exact (loopC_sound n n _ R' hR').1 a b c h2 hab hbc hcn

/-! ### Walks over a block of longest-but-one arms

To bound kernel memory the walk for one `n` is split into blocks `lo ≤ c ≤ hi`; each block
reads the residual lists from the position where the previous block stopped. -/

def loopR (n lo : ℕ) : ℕ → List Q × List Q → Option (List Q × List Q)
  | 0, R => some R
  | k + 1, R =>
    if k + 1 < lo then some R else
    match loopB n (k + 1) (k + 1) R with
    | some R' => loopR n lo k R'
    | none => none

def checkR (n lo hi : ℕ) (R1 R2 : List Q) : Bool := (loopR n lo hi (R1, R2)).isSome

theorem loopR_sound (n lo : ℕ) : ∀ (k : ℕ) (R R' : List Q × List Q), loopR n lo k R = some R' →
    (∀ a b c, 2 ≤ a → a ≤ b → b ≤ c → lo ≤ c → c ≤ k → Cov n R a b c) ∧ Sub R' R
  | 0, R, R', h => by
    simp only [loopR, Option.some.injEq] at h; subst h
    exact ⟨fun a b c h2 hab hbc hl hk => absurd hk (by omega), Sub.refl _⟩
  | k + 1, R, R', h => by
    unfold loopR at h
    split at h
    · cases h; exact ⟨fun a b c h2 hab hbc hl hk => absurd hk (by omega), Sub.refl _⟩
    · split at h
      · rename_i R1 hs
        obtain ⟨hc, hsub⟩ := loopB_sound n (k + 1) (k + 1) R R1 hs
        obtain ⟨ih, hsub'⟩ := loopR_sound n lo k R1 R' h
        refine ⟨fun a b c h2 hab hbc hl hk => ?_, hsub'.trans hsub⟩
        rcases Nat.lt_or_ge c (k + 1) with hlt | hge
        · exact (ih a b c h2 hab hbc hl (by omega)).mono hsub
        · have : c = k + 1 := by omega
          subst this; exact hc a b h2 hab hbc
      · cases h

theorem checkR_sound {n lo hi : ℕ} {R1 R2 : List Q} (h : checkR n lo hi R1 R2 = true)
    {a b c : ℕ} (h2 : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hl : lo ≤ c) (hh : c ≤ hi) :
    genB a b c n = true ∨ (a, b, c, n) ∈ R1 ∨ (a, b, c, n) ∈ R2 := by
  unfold checkR at h
  obtain ⟨R', hR'⟩ := Option.isSome_iff_exists.1 h
  exact (loopR_sound n lo hi _ R' hR').1 a b c h2 hab hbc hl hh

end AlphaSupply.FB
