import Std
/- A checker for case-split trees over integer linear inequalities.
   A linear form is given by 17 natural-number digits; digit `d` stands for the coefficient
   `d - 2^31`, and the first digit is the constant term. Hypotheses are packed into one natural
   number in base `2^96`, so a combination with Farkas coefficients is a sum of products of
   natural numbers. The conditions in `closed` exclude digit overflow. The trees are generated
   externally; correctness rests only on `sound` and the kernel evaluation of `run`. -/
namespace Spider11.Cut

abbrev O : Nat := 2147483648
abbrev P : Nat := 79228162514264337593543950336

def pack : List Nat → Nat
  | [] => 0
  | d::l => d + P * pack l

def digs : Nat → Nat → List Nat
  | 0, _ => []
  | f+1, n => n % 4294967296 :: digs f (n / 4294967296)

def sdot : List Nat → List Int → Int
  | d::l, x::v => (d:Int) * x + sdot l v
  | _, _ => 0

def sum : List Int → Int
  | [] => 0
  | x::v => x + sum v

/-- Negation. -/
def rev (l : List Nat) : List Nat := l.map (4294967296 - ·)
/-- `0 ≤ -L-1`, which expresses `¬ 0 ≤ L`. -/
def neg : List Nat → List Nat
  | [] => []
  | d::l => (4294967295 - d) :: rev l

def val (l : List Nat) (v : List Int) : Int := sdot l v - O * sum v

theorem sdot_const (c : Nat) (n : Nat) (v : List Int) (h : v.length = n) :
    sdot (List.replicate n c) v = c * sum v := by
  induction v generalizing n with
  | nil => subst h; simp [sdot, sum]
  | cons x v ih =>
    subst h
    simp only [List.length_cons, List.replicate_succ, sdot, sum, ih _ rfl, Int.mul_add]

theorem sdot_rev (l : List Nat) (v : List Int) (h : l.length = v.length)
    (b : ∀ d ∈ l, d ≤ 4294967296) : sdot (rev l) v = 4294967296 * sum v - sdot l v := by
  induction l generalizing v with
  | nil => cases v <;> simp_all [rev, sdot, sum]
  | cons d l ih =>
    cases v with
    | nil => simp at h
    | cons x v =>
      have hb := List.forall_mem_cons.mp b
      have e := ih v (by simpa using h) hb.2
      simp only [rev, List.map_cons, sdot, sum] at e ⊢
      rw [e, Int.ofNat_sub hb.1, Int.sub_mul, Int.mul_add]
      omega

theorem val_rev (l : List Nat) (v : List Int) (h : l.length = v.length)
    (b : ∀ d ∈ l, d ≤ 4294967296) : val (rev l) v = - val l v := by
  unfold val
  rw [sdot_rev l v h b]
  simp only [O]
  omega

theorem val_neg (l : List Nat) (v : List Int) (hl : l ≠ []) (h : l.length = v.length + 1)
    (b : ∀ d ∈ l, d < 4294967296) : val (neg l) (1::v) = - val l (1::v) - 1 := by
  cases l with
  | nil => exact absurd rfl hl
  | cons d l =>
    have hb := List.forall_mem_cons.mp b
    unfold val neg
    simp only [sdot, sum]
    rw [sdot_rev l v (by simpa using h) (fun d hd => Nat.le_of_lt (hb.2 d hd))]
    simp only [O]
    omega

theorem digs_length (f n : Nat) : (digs f n).length = f := by
  induction f generalizing n with
  | zero => rfl
  | succ f ih => simp [digs, ih]

theorem digs_lt (f n : Nat) : ∀ d ∈ digs f n, d < 4294967296 := by
  induction f generalizing n with
  | zero => simp [digs]
  | succ f ih => exact List.forall_mem_cons.mpr ⟨Nat.mod_lt _ (by decide), ih _⟩

/-- The packed number `n` represents a linear form that is nonnegative at `v`. -/
def Pos (v : List Int) (n : Nat) : Prop :=
  ∃ l : List Nat, l.length = v.length ∧ (∀ d ∈ l, d ≤ 4294967296) ∧ n = pack l ∧ 0 ≤ val l v

def axpy (k : Nat) (a b : List Nat) : List Nat := List.zipWith (fun x y => k*x+y) a b

theorem axpy_spec (k : Nat) (a b : List Nat) (v : List Int) (ha : a.length = v.length)
    (hb : b.length = v.length) :
    (axpy k a b).length = v.length ∧ pack (axpy k a b) = k * pack a + pack b ∧
    sdot (axpy k a b) v = k * sdot a v + sdot b v := by
  induction v generalizing a b with
  | nil =>
    have := List.length_eq_zero_iff.mp ha
    have := List.length_eq_zero_iff.mp hb
    subst a b
    simp [axpy, pack, sdot]
  | cons x v ih =>
    match a, b, ha, hb with
    | y::a, z::b, ha, hb =>
      obtain ⟨h1,h2,h3⟩ := ih a b (by simpa using ha) (by simpa using hb)
      simp only [axpy, List.zipWith_cons_cons, List.length_cons, pack, sdot] at h1 h2 h3 ⊢
      refine ⟨by omega, ?_, ?_⟩
      · rw [h2, Nat.mul_add, Nat.mul_add, Nat.mul_left_comm P k]
        omega
      · rw [h3]
        push_cast
        rw [Int.add_mul, Int.mul_add, Int.mul_assoc]
        omega

theorem axpy_le {k M L : Nat} {a b : List Nat} (ha : ∀ d ∈ a, d ≤ M) (hb : ∀ d ∈ b, d ≤ L * M) :
    ∀ d ∈ axpy k a b, d ≤ (k+L) * M := by
  induction a generalizing b with
  | nil => simp [axpy]
  | cons x a ih =>
    cases b with
    | nil => simp [axpy]
    | cons y b =>
      have p := List.forall_mem_cons.mp ha
      have q := List.forall_mem_cons.mp hb
      refine List.forall_mem_cons.mpr ⟨?_, ih p.2 q.2⟩
      have := Nat.mul_le_mul_left k p.1
      show k*x+y ≤ _
      rw [Nat.add_mul]
      omega

theorem pack_inj (a b : List Nat) (h : a.length = b.length) (ha : ∀ d ∈ a, d < P)
    (hb : ∀ d ∈ b, d < P) (e : pack a = pack b) : a = b := by
  induction a generalizing b with
  | nil => exact (List.length_eq_zero_iff.mp h.symm).symm
  | cons x a ih =>
    cases b with
    | nil => simp at h
    | cons y b =>
      have p := List.forall_mem_cons.mp ha
      have q := List.forall_mem_cons.mp hb
      simp only [pack] at e
      have e1 : x = y := by
        have := congrArg (· % P) e
        simpa [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt p.1, Nat.mod_eq_of_lt q.1] using this
      subst y
      have e2 : pack a = pack b := Nat.eq_of_mul_eq_mul_left (by decide : 0 < P) (by omega)
      rw [ih b (by simpa using h) p.2 q.2 e2]

/-- The digits `0,1,…,1` (17 digits). -/
def ones : Nat := pack (0 :: List.replicate 16 1)

theorem pack_scale (c n : Nat) : pack (List.replicate n c) = c * pack (List.replicate n 1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.replicate_succ, pack, ih, Nat.mul_add, Nat.mul_left_comm P c, Nat.mul_one]

/-- The combination is a negative constant. -/
def closed (acc lam : Nat) : Bool :=
  Nat.blt lam 4611686018427387904 && Nat.ble (lam * O * ones) acc &&
    Nat.blt (acc - lam * O * ones) (lam * O)

theorem closed_false {acc lam : Nat} (h : closed acc lam = true) (es : List Nat) (w : List Int)
    (hw : w.length = 16) (he : es.length = 17) (hb : ∀ d ∈ es, d ≤ lam * 4294967296)
    (hp : acc = pack es) (hs : lam * (O * sum (1::w)) ≤ sdot es (1::w)) : False := by
  unfold closed at h
  obtain ⟨h12,h3⟩ := (Bool.and_eq_true_iff).mp h
  obtain ⟨h1,h2⟩ := (Bool.and_eq_true_iff).mp h12
  replace h1 := Nat.lt_of_lt_of_eq (Nat.le_of_ble_eq_true h1) rfl
  replace h2 := Nat.le_of_ble_eq_true h2
  replace h3 : acc - lam * O * ones < lam * O := Nat.le_of_ble_eq_true h3
  have e : es = (acc - lam*O*ones) :: List.replicate 16 (lam*O) := by
    apply pack_inj _ _ (by simp [he])
    · intro d hd
      have := hb d hd
      simp only [P]
      omega
    · have : lam*O < P := by simp only [O, P]; omega
      refine List.forall_mem_cons.mpr ⟨Nat.lt_trans h3 this, ?_⟩
      intro d hd
      rw [(List.mem_replicate.mp hd).2]
      exact this
    · rw [← hp, pack, pack_scale]
      have : lam*O*ones = P * (lam*O*pack (List.replicate 16 1)) := by
        unfold ones
        rw [pack, Nat.zero_add, Nat.mul_left_comm]
      omega
  rw [e] at hs
  simp only [sdot, sum, sdot_const _ 16 w hw] at hs
  generalize acc - lam*O*ones = D at hs h3
  rw [Int.natCast_mul] at hs
  have t : (lam:Int) * ((O:Int) * (1 + sum w)) = lam*O + lam*O*sum w := by
    rw [← Int.mul_assoc, Int.mul_add, Int.mul_one]
  rw [t] at hs
  have h4 : (D:Int) < lam*O := by exact_mod_cast h3
  generalize (lam:Int)*O = z at hs h4
  omega

/-- In a certificate `n`, each digit in base `2^64` holds a hypothesis index in its low 10 bits and
    a coefficient in the rest. -/
def comb (h : List Nat) : Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _ => false
  | f+1, n, acc, lam =>
    match n with
    | 0 => closed acc lam
    | n+1 =>
      let k := (n+1) % 18446744073709551616 / 1024
      match h[(n+1) % 1024]? with
      | none => false
      | some x => comb h f ((n+1) / 18446744073709551616) (k*x+acc) (k+lam)

theorem comb_false {h : List Nat} {w : List Int} (hw : w.length = 16)
    (H : ∀ n ∈ h, Pos (1::w) n) (f n acc lam : Nat) (ok : comb h f n acc lam = true)
    (es : List Nat) (he : es.length = 17) (hb : ∀ d ∈ es, d ≤ lam * 4294967296)
    (hp : acc = pack es) (hs : lam * (O * sum (1::w)) ≤ sdot es (1::w)) : False := by
  induction f generalizing n acc lam es with
  | zero => cases ok
  | succ f ih =>
    cases n with
    | zero => exact closed_false ok es w hw he hb hp hs
    | succ m =>
      rw [comb] at ok
      cases hx : h[(m+1) % 1024]? with
      | none => rw [hx] at ok; cases ok
      | some x =>
        rw [hx] at ok
        dsimp only at ok
        obtain ⟨l,h1,h2,h3,h4⟩ := H x (List.mem_of_getElem? hx)
        generalize (m+1) % 18446744073709551616 / 1024 = k at ok
        obtain ⟨s1,s2,s3⟩ := axpy_spec k l es (1::w) h1 (by simp [he,hw])
        refine ih _ _ _ ok (axpy k l es) (by rw [s1]; simp [hw]) (axpy_le h2 hb)
          (by rw [s2,h3,hp]) ?_
        rw [s3]
        have := Int.mul_nonneg (Int.natCast_nonneg k) h4
        unfold val at this
        rw [Int.mul_sub] at this
        rw [Int.natCast_add]
        rw [Int.add_mul]
        omega

/-- Encoding of the conditions of a route: even for `0 ≤ L`, odd for `L ≠ 0`. -/
def holds (v : List Int) (a : Nat) : Prop :=
  if a % 2 = 0 then 0 ≤ val (digs 17 (a/2)) v else val (digs 17 (a/2)) v ≠ 0

/-- An open goal: the hypotheses and the remaining conditions of the chosen route. -/
abbrev Goal := List Nat × Option (List Nat)

/-- Reads a tree in prefix notation. The low 3 bits give the kind, the rest the payload:
    0 = certificate of a contradiction, 1 = split on the sign of a linear form, 2 = choice of a
    route, 3 = next condition of the route, 4 = route completed, 5 = reference to a goal in `K`
    that is proved separately. -/
def step (K R : List (List Nat)) (n : Nat) (h : List Nat) (p : Option (List Nat)) :
    Option (List Goal) :=
  let m := n / 8
  match n % 8 with
  | 0 => if comb h 60 m 0 0 then some [] else none
  | 1 => some [(pack (neg (digs 17 m)) :: h, p), (pack (digs 17 m) :: h, p)]
  | 2 => match R[m]? with
    | some q => some [(h, some q)]
    | none => none
  | 3 => match p with
    | some (a::q) => match a % 2 with
      | 0 => some [(pack (neg (digs 17 (a/2))) :: h, none), (pack (digs 17 (a/2)) :: h, some q)]
      | _ => some [(pack (rev (digs 17 (a/2))) :: pack (digs 17 (a/2)) :: h, none), (h, some q)]
    | _ => none
  | 4 => match p with
    | some [] => some []
    | _ => none
  | 5 => match K[m]? with
    | some x => if x == h then some [] else none
    | none => none
  | _ => none

def run (K R : List (List Nat)) : List Nat → List Goal → Bool
  | [], g => g.isEmpty
  | _::_, [] => false
  | n::ns, (h,p)::g => match step K R n h p with
    | none => false
    | some new => run K R ns (new ++ g)

def Win (R : List (List Nat)) (v : List Int) : Prop := ∃ q ∈ R, ∀ a ∈ q, holds v a

def Good (R : List (List Nat)) (v : List Int) (g : Goal) : Prop :=
  (∀ n ∈ g.1, Pos v n) → (∀ q, g.2 = some q → (∀ a ∈ q, holds v a) → Win R v) → Win R v

theorem pos_digs {w : List Int} (hw : w.length = 16) {m : Nat}
    (h : 0 ≤ val (digs 17 m) (1::w)) : Pos (1::w) (pack (digs 17 m)) :=
  ⟨_, by simp [digs_length,hw], fun d hd => Nat.le_of_lt (digs_lt 17 m d hd), rfl, h⟩

theorem rev_le (l : List Nat) : ∀ d ∈ rev l, d ≤ 4294967296 := by
  intro d hd
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp hd
  omega

theorem pos_neg {w : List Int} (hw : w.length = 16) {m : Nat}
    (h : ¬ 0 ≤ val (digs 17 m) (1::w)) : Pos (1::w) (pack (neg (digs 17 m))) := by
  refine ⟨_, ?_, ?_, rfl, ?_⟩
  · simp [digs, neg, rev, hw]
  · refine List.forall_mem_cons.mpr ⟨by omega, rev_le _⟩
  · rw [val_neg _ _ (by simp [digs]) (by simp [digs_length,hw]) (digs_lt 17 m)]
    omega

theorem pos_rev {w : List Int} (hw : w.length = 16) {m : Nat}
    (h : val (digs 17 m) (1::w) = 0) : Pos (1::w) (pack (rev (digs 17 m))) := by
  refine ⟨_, by simp [rev, digs_length, hw], rev_le _, rfl, ?_⟩
  rw [val_rev _ _ (by simp [digs_length,hw]) (fun d hd => Nat.le_of_lt (digs_lt 17 m d hd)), h]
  decide

theorem step_good (K R : List (List Nat)) (w : List Int) (hw : w.length = 16)
    (hK : ∀ x ∈ K, Good R (1::w) (x, none)) (n : Nat)
    (h : List Nat) (p : Option (List Nat)) (new : List Goal) (ok : step K R n h p = some new)
    (hn : ∀ g ∈ new, Good R (1::w) g) : Good R (1::w) (h,p) := by
  have ext : ∀ {n : Nat} {h : List Nat}, Pos (1::w) n → (∀ n ∈ h, Pos (1::w) n) →
      ∀ m ∈ n::h, Pos (1::w) m := fun a b => List.forall_mem_cons.mpr ⟨a, b⟩
  intro H Q
  dsimp only at H Q
  unfold step at ok
  dsimp only at ok
  split at ok
  · split at ok
    · next hb =>
      exact (comb_false hw H 60 (n/8) 0 0 hb (List.replicate 17 0) (by simp)
        (by intro d hd; rw [(List.mem_replicate.mp hd).2]; omega) (by decide)
        (by rw [sdot_const 0 17 _ (by simp [hw])]; simp)).elim
    · cases ok
  · cases ok
    by_cases e : 0 ≤ val (digs 17 (n/8)) (1::w)
    · exact hn (pack (digs 17 (n/8)) :: h, p) (by simp) (ext (pos_digs hw e) H) Q
    · exact hn (pack (neg (digs 17 (n/8))) :: h, p) (by simp) (ext (pos_neg hw e) H) Q
  · split at ok
    · next q hk =>
      cases ok
      refine hn _ (List.mem_singleton.mpr rfl) H ?_
      intro q' hq hh
      cases hq
      exact ⟨_, List.mem_of_getElem? hk, hh⟩
    · cases ok
  · split at ok
    · next a q =>
      split at ok
      · next ev =>
        cases ok
        by_cases e : 0 ≤ val (digs 17 (a/2)) (1::w)
        · refine hn (pack (digs 17 (a/2)) :: h, some q) (by simp) (ext (pos_digs hw e) H) ?_
          intro q' hq hh
          cases hq
          exact Q _ rfl (List.forall_mem_cons.mpr ⟨by simpa [holds, ev] using e, hh⟩)
        · exact hn (pack (neg (digs 17 (a/2))) :: h, none) (by simp) (ext (pos_neg hw e) H)
            (by intro q hq; cases hq)
      · next od =>
        cases ok
        by_cases e : val (digs 17 (a/2)) (1::w) = 0
        · exact hn (pack (rev (digs 17 (a/2))) :: pack (digs 17 (a/2)) :: h, none) (by simp)
            (ext (pos_rev hw e) (ext (pos_digs hw (by omega)) H)) (by intro q hq; cases hq)
        · refine hn (h, some q) (by simp) H ?_
          intro q' hq hh
          cases hq
          refine Q _ rfl (List.forall_mem_cons.mpr ⟨?_, hh⟩)
          unfold holds
          rw [if_neg od]
          exact e
    · cases ok
  · split at ok
    · exact Q [] rfl (by simp)
    · cases ok
  · split at ok
    · next x hx =>
      split at ok
      · next e =>
        have e : x = h := by simpa using e
        exact hK h (e ▸ List.mem_of_getElem? hx) H (by intro q hq; cases hq)
      · cases ok
    · cases ok
  · cases ok

theorem run_good (K R : List (List Nat)) (w : List Int) (hw : w.length = 16)
    (hK : ∀ x ∈ K, Good R (1::w) (x, none)) (ns : List Nat)
    (gs : List Goal) (ok : run K R ns gs = true) : ∀ g ∈ gs, Good R (1::w) g := by
  induction ns generalizing gs with
  | nil =>
    cases gs with
    | nil => simp
    | cons _ _ => simp [run] at ok
  | cons n ns ih =>
    cases gs with
    | nil => simp [run] at ok
    | cons g gs =>
      obtain ⟨h, p⟩ := g
      simp only [run] at ok
      split at ok
      · cases ok
      · next new e =>
        have a := ih _ ok
        exact List.forall_mem_cons.mpr
          ⟨step_good K R w hw hK n h p new e (fun g hg => a g (List.mem_append_left _ hg)),
           fun g hg => a g (List.mem_append_right _ hg)⟩

/-- The hypotheses reached from the root along a path of pairs (node, index of the child). -/
def descend (R : List (List Nat)) : List (Nat × Nat) → Goal → List Nat
  | [], g => g.1
  | (n,i)::l, g => match step [] R n g.1 g.2 with
    | none => []
    | some gs => match gs[i]? with
      | none => []
      | some g => descend R l g

theorem hole (R : List (List Nat)) (ns h : List Nat) (ok : run [] R ns [(h, none)] = true)
    (w : List Int) (hw : w.length = 16) : Good R (1::w) (h, none) :=
  run_good [] R w hw (by simp) ns _ ok _ (List.mem_singleton.mpr rfl)

def start (h : List Nat) : List Nat := h.map fun m => pack (digs 17 m)

theorem sound (K R : List (List Nat)) (ns h : List Nat) (w : List Int) (hw : w.length = 16)
    (hK : ∀ x ∈ K, Good R (1::w) (x, none))
    (ok : run K R ns [(start h, none)] = true)
    (H : ∀ m ∈ h, 0 ≤ val (digs 17 m) (1::w)) : Win R (1::w) := by
  refine run_good K R w hw hK ns _ ok (_, none) (List.mem_singleton.mpr rfl) ?_
    (by intro q hq; cases hq)
  intro n hn
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hn
  exact pos_digs hw (H m hm)

#print axioms sound
end Spider11.Cut
