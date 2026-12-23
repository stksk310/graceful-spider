import Eleven.Lane
/- The core of the exhaustive seven-leg check. All conditions of a variant are packed into one
   natural number; a single product with the packed leg lengths yields all their values, up to
   an offset in each digit. -/
namespace Spider11.Enum
open Spider Spider.Pack Spider11.Sym Spider11.Lane

abbrev X : Nat := 497323236409786642155382248146820840100456150797347717440463976893159497012533375533056
abbrev W : Nat := 7588550360256754183279148073529370729071901715047420004889892225542594864082845696

/-- Least significant digit first. -/
def pk : List Nat → Nat
  | [] => 0
  | c::l => c + X * pk l
/-- Most significant digit first. -/
def hp : List Nat → Nat
  | [] => 0
  | x::l => x * X^l.length + hp l

theorem hp_le (M : Nat) (hM : 1 ≤ M) (hx : 2*M < X) (v : List Nat) (hv : ∀ x ∈ v, x ≤ M) :
    hp v * X ≤ 2*M*X^v.length := by
  induction v with
  | nil => simp [hp]
  | cons x v ih =>
    have p := List.forall_mem_cons.mp hv
    have ih := ih p.2
    simp only [hp, List.length_cons, Nat.pow_succ]
    have a : x * X^v.length * X ≤ M * X^v.length * X :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ p.1)
    have b : 2*M*X^v.length ≤ M * X^v.length * X := by
      calc 2*M*X^v.length = M*X^v.length*2 := by ac_rfl
        _ ≤ _ := Nat.mul_le_mul_left _ (by decide)
    rw [Nat.add_mul]
    calc _ ≤ M * X^v.length * X + M * X^v.length * X := by omega
      _ = _ := by rw [← Nat.two_mul]; ac_rfl

theorem conv (M C : Nat) (hM : 1 ≤ M) (hx : 2*M < X) (n : Nat) (c v : List Nat)
    (lc : c.length = n+1) (lv : v.length = n+1) (hc : ∀ x ∈ c, x ≤ C) (hv : ∀ x ∈ v, x ≤ M) :
    ∃ lo hi, pk c * hp v = lo + X^n * dotN c v + X^(n+1) * hi ∧ lo * X ≤ n*(2*M*C)*X^n := by
  induction n generalizing c v with
  | zero =>
    match c, v, lc, lv with
    | [a], [x], _, _ => exact ⟨0, 0, by simp [pk, hp, dotN], by simp⟩
  | succ n ih =>
    match c, v, lc, lv with
    | a::c, x::v, lc, lv =>
      have pc := List.forall_mem_cons.mp hc
      have pv := List.forall_mem_cons.mp hv
      have lv' : v.length = n+1 := by simpa using lv
      obtain ⟨lo,hi,e,b⟩ := ih c v (by simpa using lc) lv' pc.2 pv.2
      refine ⟨a * hp v + X*lo, x * pk c + hi, ?_, ?_⟩
      · simp only [pk, hp, dotN, lv']
        have : (a + X*pk c) * (x * X^(n+1) + hp v) =
          a*x*X^(n+1) + a*hp v + X*X^(n+1)*(x*pk c) + X*(pk c*hp v) := by
            simp only [Nat.add_mul, Nat.mul_add]; ac_rfl
        rw [this, e]
        simp only [Nat.mul_add, Nat.pow_succ]
        ac_rfl
      · have h1 := Nat.mul_le_mul pc.1 (hp_le M hM hx v pv.2)
        have h2 := Nat.mul_le_mul_left X b
        rw [lv'] at h1
        calc (a * hp v + X*lo)*X = a*(hp v*X) + X*(lo*X) := by rw [Nat.add_mul]; ac_rfl
          _ ≤ C*(2*M*X^(n+1)) + X*(n*(2*M*C)*X^n) := Nat.add_le_add h1 h2
          _ = _ := by rw [Nat.pow_succ, Nat.add_mul, Nat.add_mul]; ac_rfl

/-- A column: `Σ_j F_j[i] B^j` (an integer). -/
def colI (m : Nat) : List F → List Int
  | [] => List.replicate m 0
  | L::Fs => List.zipWith (fun c r => c + (B:Int)*r) (pad m L) (colI m Fs)

def evs : List F → List Int → Int
  | [], _ => 0
  | L::Fs, v => ev L v + B * evs Fs v

theorem pad_length (n : Nat) (L : F) : (pad n L).length = n := by
  induction n generalizing L with
  | zero => rfl
  | succ n ih => cases L <;> simp [pad, ih]

theorem colI_length (m : Nat) (Fs : List F) : (colI m Fs).length = m := by
  induction Fs with
  | nil => simp [colI]
  | cons L Fs ih => simp [colI, ih, pad_length]

theorem ev_zip (P R : List Int) (v : List Int) (h : P.length = R.length) :
    ev (List.zipWith (fun c r => c + (B:Int)*r) P R) v = ev P v + B * ev R v := by
  induction P generalizing R v with
  | nil => cases R <;> simp_all [ev]
  | cons a P ih =>
    match R, h with
    | r::R, h =>
      cases v with
      | nil => simp [ev]
      | cons x v =>
        simp only [List.zipWith_cons_cons, ev, ih R v (by simpa using h), Int.add_mul,
          Int.mul_add, Int.mul_assoc]
        omega

theorem ev_zeros (n : Nat) (v : List Int) : ev (List.replicate n 0) v = 0 := by
  induction v generalizing n with
  | nil => cases n <;> rfl
  | cons x v ih => cases n <;> simp [List.replicate_succ, ev, ih]

theorem ev_colI (Fs : List F) (v : List Nat) (hl : ∀ L ∈ Fs, L.length ≤ v.length) :
    ev (colI v.length Fs) (ints v) = evs Fs (ints v) := by
  induction Fs with
  | nil => simp [colI, evs, ev_zeros]
  | cons L Fs ih =>
    have p := List.forall_mem_cons.mp hl
    rw [colI, ev_zip _ _ _ (by rw [pad_length, colI_length]), ev_pad L v p.1, ih p.2, evs]

theorem lanes_evs (M : Nat) (Fs : List F) (v : List Nat) (hv : ∀ x ∈ v, x ≤ M)
    (ht : ∀ L ∈ Fs, tame M L = true) :
    (lanes Fs v : Int) = evs Fs (ints v) + O * ones Fs.length := by
  induction Fs with
  | nil => simp [lanes, evs, ones]
  | cons L Fs ih =>
    have q := List.forall_mem_cons.mp ht
    have ih := ih q.2
    have t := q.1
    simp only [tame, Bool.and_eq_true, decide_eq_true_eq] at t
    have b' : (ev L (ints v)).natAbs < O := Nat.lt_of_le_of_lt (ev_bound M L v hv) t.2
    simp only [lanes, evs, ones, List.length_cons]
    generalize lanes Fs v = z at *
    generalize evs Fs (ints v) = y at *
    generalize ev L (ints v) = x at *
    generalize ones Fs.length = u at *
    simp only [O, B] at *
    omega

def md (l : List Int) : List Nat := l.map fun c => (c % (W:Int)).toNat

theorem md_dot (l : List Int) (v : List Nat) :
    ∃ k : Int, (dotN (md l) v : Int) = ev l (ints v) + W*k := by
  induction l generalizing v with
  | nil => exact ⟨0, by simp [md, dotN, ev]⟩
  | cons c l ih =>
    cases v with
    | nil => exact ⟨0, by simp [md, dotN, ints, ev]⟩
    | cons x v =>
      obtain ⟨k,e⟩ := ih v
      refine ⟨k - (c / (W:Int)) * x, ?_⟩
      have h0 : 0 ≤ c % (W:Int) := Int.emod_nonneg _ (by decide)
      have h1 := Int.emod_add_mul_ediv c (W:Int)
      simp only [md, ints, List.map_cons, dotN, ev, Int.natCast_add, Int.natCast_mul] at e ⊢
      rw [e, Int.toNat_of_nonneg h0]
      have : c * Int.ofNat x = (c % (W:Int)) * x + W * ((c / (W:Int)) * x) := by
        conv => lhs; rw [← h1]
        rw [Int.add_mul, Int.mul_assoc]; rfl
      rw [this, Int.mul_sub]
      omega

theorem lanes_lt (M : Nat) (Fs : List F) (v : List Nat) (hv : ∀ x ∈ v, x ≤ M)
    (ht : ∀ L ∈ Fs, tame M L = true) : lanes Fs v < B^Fs.length := by
  induction Fs with
  | nil => simp [lanes]
  | cons L Fs ih =>
    have q := List.forall_mem_cons.mp ht
    have ih := ih q.2
    have t := q.1
    simp only [tame, Bool.and_eq_true, decide_eq_true_eq] at t
    have b' : (ev L (ints v)).natAbs < O := Nat.lt_of_le_of_lt (ev_bound M L v hv) t.2
    simp only [lanes, List.length_cons, Nat.pow_succ]
    generalize lanes Fs v = z at *
    generalize B^Fs.length = u at *
    simp only [O, B] at *
    omega

/-- Adds the offset to the column of constant terms only. -/
def lift (k : Nat) : List Int → List Int
  | [] => []
  | c::l => (c + ((O*ones k : Nat):Int)) :: l

abbrev K17 : Nat := O * ones 17
/-- Packs one variant into one natural number. -/
def packF (Fs : List F) : Nat := pk (md (lift 17 (colI 15 Fs)))

def tst (c V : Nat) : Bool :=
  Nat.beq (Nat.land (Nat.shiftRight (Nat.mul c V) 4032) 3794333077056432762305502770632645457392661560977704413217852879325242214179700736) 3794333077056432762305502770632645457392661560977704413217852879325242214179700736

theorem tst_sound (Fs : List F) (w : List Nat) (n17 : Fs.length = 17) (hw : w.length = 14)
    (hv : ∀ x ∈ w, x ≤ 20) (hl : ∀ L ∈ Fs, L.length ≤ 15) (ht : ∀ L ∈ Fs, tame 20 L = true)
    (h : tst (packF Fs) (hp (1::w)) = true) : ∀ L ∈ Fs, 0 ≤ ev L (ints (1::w)) := by
  have hv' : ∀ x ∈ 1::w, x ≤ 20 := List.forall_mem_cons.mpr ⟨by decide, hv⟩
  have lw : (1::w).length = 15 := by simp [hw]
  have e0 : (colI 15 Fs).length = 15 := colI_length _ _
  have ll : (lift 17 (colI 15 Fs)).length = 15 := by
    cases e : colI 15 Fs with
    | nil => rw [e] at e0; simp at e0
    | cons c l => rw [e] at e0; simpa [lift] using e0
  have hc : ∀ x ∈ md (lift 17 (colI 15 Fs)), x ≤ W := by
    intro x hx
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp hx
    have := Int.emod_lt_of_pos c (show (0:Int) < (W:Int) by decide)
    omega
  obtain ⟨lo,hi,e,b⟩ := conv 20 W (by decide) (by decide) 14 (md (lift 17 (colI 15 Fs))) (1::w)
    (by simp [md, ll]) lw hc hv'
  have b' : lo < X^14 := by
    have : lo * X < X^14 * X := by
      refine Nat.lt_of_le_of_lt b ?_
      rw [Nat.mul_comm (X^14)]
      exact Nat.mul_lt_mul_of_pos_right (by decide) (Nat.pow_pos (by decide))
    exact Nat.lt_of_mul_lt_mul_right this
  obtain ⟨k,d⟩ := md_dot (lift 17 (colI 15 Fs)) (1::w)
  have d1 : ev (lift 17 (colI 15 Fs)) (ints (1::w)) = lanes Fs (1::w) := by
    rw [lanes_evs 20 Fs _ hv' ht, ← ev_colI Fs (1::w) (by rw [lw]; exact hl), lw, n17]
    cases e2 : colI 15 Fs with
    | nil => rw [e2] at e0; simp at e0
    | cons c l => simp only [lift, ints, List.map_cons, ev]; simp; omega
  rw [d1] at d
  have lt : lanes Fs (1::w) < W := by
    have := lanes_lt 20 Fs _ hv' ht
    rw [n17] at this
    exact this
  have m1 : (dotN (md (lift 17 (colI 15 Fs))) (1::w)) % W = lanes Fs (1::w) := by
    have : ((dotN (md (lift 17 (colI 15 Fs))) (1::w) : Nat) : Int) % (W:Int) = lanes Fs (1::w) := by
      rw [d, Int.add_mul_emod_self_left, ← Int.natCast_emod, Nat.mod_eq_of_lt lt]
    exact_mod_cast this
  have h := Nat.eq_of_beq_eq_true h
  have s : Nat.shiftRight (Nat.mul (packF Fs) (hp (1::w))) 4032 =
      dotN (md (lift 17 (colI 15 Fs))) (1::w) + X*hi := by
    change (pk _ * hp _) >>> 4032 = _
    rw [Nat.shiftRight_eq_div_pow, e, show 2^4032 = X^14 by decide +kernel, Nat.pow_succ X 14,
      Nat.mul_assoc, Nat.add_assoc, ← Nat.mul_add, Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide)),
      Nat.div_eq_of_lt b', Nat.zero_add]
  rw [s] at h
  have kk : (3794333077056432762305502770632645457392661560977704413217852879325242214179700736:Nat)
    = O*ones Fs.length := by rw [n17]; decide +kernel
  apply land_lanes Fs (1::w) 20 hv' ht
  rw [kk] at h
  have h2 := congrArg (· % 2^272) h
  change (_ &&& _) % 2^272 = _ % 2^272 at h2
  rw [Nat.and_mod_two_pow] at h2
  have x0 : (O*ones Fs.length) % 2^272 = O*ones Fs.length := by rw [n17]; decide +kernel
  have wx : X = 2^272 * 65536 := by decide +kernel
  have ww : W = 2^272 := by decide +kernel
  rw [x0, wx, Nat.mul_assoc, Nat.add_mul_mod_self_left, ← ww, m1] at h2
  exact h2

#print axioms tst_sound
end Spider11.Enum
