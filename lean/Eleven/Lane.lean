import Eleven.Sym
/- Packs linear forms in base `2^16` and checks all conditions for one list of leg lengths with a
   single sum of products. -/
namespace Spider11.Lane
open Spider Spider.Pack Spider11.Sym

abbrev B : Nat := 65536
abbrev O : Nat := 32768
abbrev Kk : Nat := 1024

def pad : Nat → F → F
  | 0, _ => []
  | n+1, [] => 0 :: pad n []
  | n+1, a::l => a :: pad n l

def cols (m : Nat) : List F → List Nat
  | [] => List.replicate m 0
  | L::Fs => List.zipWith (fun (c:Int) (r:Nat) => (c + (Kk:Int)).toNat + B*r) (pad m L) (cols m Fs)

def dotN : List Nat → List Nat → Nat
  | a::l, x::v => a*x + dotN l v
  | _, _ => 0
def sumN : List Nat → Nat
  | [] => 0
  | x::v => x + sumN v
def ones : Nat → Nat
  | 0 => 0
  | n+1 => 1 + B * ones n

/-- The coefficients do not underflow and the values stay below `2^15`. -/
def tame (M : Nat) (L : F) : Bool :=
  decide (∀ c ∈ L, -(Kk:Int) ≤ c) && decide (((L.map Int.natAbs).foldr (·+·) 0) * M < O)

def test (n : Nat) (c v : List Nat) : Bool :=
  let W := dotN c v + O * ones n - sumN v * (Kk * ones n)
  Nat.ble (sumN v * (Kk * ones n)) (dotN c v + O * ones n) && Nat.beq (Nat.land W (O * ones n)) (O * ones n)

def ints (v : List Nat) : List Int := v.map Int.ofNat

theorem ev_pad (L : F) (v : List Nat) (h : L.length ≤ v.length) :
    ev (pad v.length L) (ints v) = ev L (ints v) := by
  induction v generalizing L with
  | nil => have := List.length_eq_zero_iff.mp (Nat.le_zero.mp h); subst L; rfl
  | cons x v ih =>
    cases L with
    | nil =>
      have := ih [] (by simp)
      simp only [ints] at this
      simp [pad, ints, ev, this]
    | cons a L =>
      have := ih L (by simpa using h)
      simp only [ints] at this
      simp [pad, ints, ev, this]

theorem pad_mem {n : Nat} {L : F} (h : ∀ c ∈ L, -(Kk:Int) ≤ c) : ∀ c ∈ pad n L, -(Kk:Int) ≤ c := by
  induction n generalizing L with
  | zero => simp [pad]
  | succ n ih =>
    cases L with
    | nil => exact List.forall_mem_cons.mpr ⟨by decide, ih h⟩
    | cons a L =>
      have p := List.forall_mem_cons.mp h
      exact List.forall_mem_cons.mpr ⟨p.1, ih p.2⟩

theorem cols_length (m : Nat) (Fs : List F) : (cols m Fs).length = m := by
  induction Fs with
  | nil => simp [cols]
  | cons L Fs ih =>
    have : ∀ L : F, (pad m L).length = m := by
      clear ih
      induction m with
      | zero => intro L; rfl
      | succ m ih => intro L; cases L <;> simp [pad, ih]
    simp [cols, ih, this]

theorem dot_zero (v : List Nat) (n : Nat) : dotN (List.replicate n 0) v = 0 := by
  induction v generalizing n with
  | nil => cases n <;> rfl
  | cons x v ih => cases n <;> simp [List.replicate_succ, dotN, ih]

theorem dot_step (P : F) (R v : List Nat) (h1 : P.length = v.length) (h2 : R.length = v.length)
    (hc : ∀ c ∈ P, -(Kk:Int) ≤ c) :
    (dotN (List.zipWith (fun (c:Int) (r:Nat) => (c + (Kk:Int)).toNat + B*r) P R) v : Int) =
      ev P (ints v) + Kk * sumN v + B * dotN R v := by
  induction v generalizing P R with
  | nil =>
    have := List.length_eq_zero_iff.mp h1
    subst P
    simp [dotN, ev, sumN]
  | cons x v ih =>
    match P, R, h1, h2 with
    | a::P, r::R, h1, h2 =>
      have p := List.forall_mem_cons.mp hc
      have := ih P R (by simpa using h1) (by simpa using h2) p.2
      simp only [List.zipWith_cons_cons, dotN, ints, List.map_cons, ev, sumN] at this ⊢
      have e : (((a + (Kk:Int)).toNat : Nat) : Int) = a + Kk := Int.toNat_of_nonneg (by omega)
      rw [Int.natCast_add, this, Int.natCast_mul, Int.natCast_add, e, Int.natCast_mul,
        Int.add_mul, Int.add_mul, Int.natCast_add, Int.natCast_add, Int.natCast_mul,
        Int.mul_add, Int.mul_add, Int.mul_assoc]
      simp only [Int.ofNat_eq_coe]
      omega

def lanes (Fs : List F) (v : List Nat) : Nat :=
  match Fs with
  | [] => 0
  | L::Fs => ((O:Int) + ev L (ints v)).toNat + B * lanes Fs v

theorem ev_bound (M : Nat) (L : F) (v : List Nat) (hv : ∀ x ∈ v, x ≤ M) :
    (ev L (ints v)).natAbs ≤ ((L.map Int.natAbs).foldr (·+·) 0) * M := by
  induction v generalizing L with
  | nil => cases L <;> simp [ints, ev]
  | cons x v ih =>
    cases L with
    | nil => simp [ev]
    | cons a L =>
      have p := List.forall_mem_cons.mp hv
      have := ih L p.2
      simp only [ints, List.map_cons, ev, List.foldr_cons, Nat.add_mul] at this ⊢
      have h1 : (a * Int.ofNat x).natAbs ≤ a.natAbs * M := by
        rw [Int.natAbs_mul]; exact Nat.mul_le_mul_left _ p.1
      exact Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add h1 this)

theorem lanes_eq (Fs : List F) (v : List Nat) (M : Nat) (hv : ∀ x ∈ v, x ≤ M)
    (hl : ∀ L ∈ Fs, L.length ≤ v.length) (ht : ∀ L ∈ Fs, tame M L = true) :
    dotN (cols v.length Fs) v + O * ones Fs.length =
      lanes Fs v + sumN v * (Kk * ones Fs.length) := by
  induction Fs with
  | nil => simp [cols, dot_zero, lanes, ones]
  | cons L Fs ih =>
    have p := List.forall_mem_cons.mp hl
    have q := List.forall_mem_cons.mp ht
    have ih := ih p.2 q.2
    have t := q.1
    simp only [tame, Bool.and_eq_true, decide_eq_true_eq] at t
    have len : ∀ (n : Nat) (L : F), (pad n L).length = n := by
      intro n
      induction n with
      | zero => intro L; rfl
      | succ n ih => intro L; cases L <;> simp [pad, ih]
    have s := dot_step (pad v.length L) (cols v.length Fs) v (len _ _) (cols_length _ _)
      (pad_mem t.1)
    rw [ev_pad L v p.1] at s
    have b := ev_bound M L v hv
    have b' : (ev L (ints v)).natAbs < O := Nat.lt_of_le_of_lt b t.2
    simp only [cols, lanes, List.length_cons, ones]
    generalize dotN (List.zipWith _ _ _) v = X at s ⊢
    generalize dotN (cols v.length Fs) v = Y at s ih
    generalize ev L (ints v) = e at s b' ⊢
    generalize lanes Fs v = Z at ih ⊢
    generalize ones Fs.length = u at ih ⊢
    generalize sumN v = S at s ih ⊢
    have e1 : S * (Kk * u) = Kk * (S * u) := Nat.mul_left_comm _ _ _
    have e2 : S * (Kk * (1 + B * u)) = Kk * S + B * (Kk * (S * u)) := by
      rw [Nat.mul_add, Nat.mul_add, Nat.mul_one, Nat.mul_comm S Kk, Nat.mul_left_comm Kk B,
        Nat.mul_left_comm S B, e1]
    rw [e1] at ih
    rw [e2]
    generalize S * u = W at ih ⊢
    simp only [B, O, Kk] at *
    omega

theorem land_lanes (Fs : List F) (v : List Nat) (M : Nat) (hv : ∀ x ∈ v, x ≤ M)
    (ht : ∀ L ∈ Fs, tame M L = true)
    (h : Nat.land (lanes Fs v) (O * ones Fs.length) = O * ones Fs.length) :
    ∀ L ∈ Fs, 0 ≤ ev L (ints v) := by
  induction Fs with
  | nil => simp
  | cons L Fs ih =>
    have q := List.forall_mem_cons.mp ht
    have t := q.1
    simp only [tame, Bool.and_eq_true, decide_eq_true_eq] at t
    have b' : (ev L (ints v)).natAbs < O := Nat.lt_of_le_of_lt (ev_bound M L v hv) t.2
    simp only [lanes, List.length_cons, ones] at h
    have hd : ((O:Int) + ev L (ints v)).toNat < 2^16 := by simp only [O] at *; omega
    generalize ed : ((O:Int) + ev L (ints v)).toNat = d at h hd
    have e0 : O * (1 + B * ones Fs.length) = O + 2^16 * (O * ones Fs.length) := by
      simp only [O, B]; omega
    rw [e0] at h
    change (d + 2^16 * lanes Fs v) &&& (O + 2^16 * (O * ones Fs.length)) = _ at h
    have m1 := congrArg (· % 2^16) h
    have m2 := congrArg (· / 2^16) h
    simp only [Nat.and_mod_two_pow, Nat.and_div_two_pow, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hd] at m1 m2
    rw [Nat.add_mul_div_left _ _ (by decide), Nat.add_mul_div_left _ _ (by decide),
      Nat.div_eq_of_lt hd, Nat.zero_add] at m2
    have o0 : O / 2^16 = 0 := by decide
    rw [o0, Nat.zero_add] at m2
    have o1 : O % 2^16 = O := by decide
    rw [o1] at m1
    have le : O ≤ d := by
      have := Nat.and_le_left (n := d) (m := O)
      omega
    exact List.forall_mem_cons.mpr ⟨by omega, ih q.2 m2⟩

theorem test_sound (Fs : List F) (v : List Nat) (M : Nat) (hv : ∀ x ∈ v, x ≤ M)
    (hl : ∀ L ∈ Fs, L.length ≤ v.length) (ht : ∀ L ∈ Fs, tame M L = true)
    (h : test Fs.length (cols v.length Fs) v = true) : ∀ L ∈ Fs, 0 ≤ ev L (ints v) := by
  unfold test at h
  obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp h
  have h2 := Nat.eq_of_beq_eq_true h2
  rw [lanes_eq Fs v M hv hl ht, Nat.add_sub_cancel] at h2
  exact land_lanes Fs v M hv ht h2

#print axioms test_sound
end Spider11.Lane
