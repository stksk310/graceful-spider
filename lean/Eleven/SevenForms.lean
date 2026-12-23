import Eleven.Loop
/- The table of variants. It is checked that each packed number agrees with the linear forms
   built from the row construction and the base conditions; a list of leg lengths that passes
   then has a labeling with hub label 0. -/
namespace Spider11.Enum
open Spider Spider.Pack Spider11.Sym Spider11.Lane

/-- A sufficient condition for the base to have an α-supply. -/
def need : List Nat → Nat → List F
  | [_], _ => []
  | [_,j], _ => [sub (x j) (con 3)]
  | [_,_,k], 0 => [sub (x k) (con 7)]
  | [_,j,k], 1 => [sub (con 3) (x j), sub (x j) (con 3), sub (x k) (con 4)]
  | [_,j,_], 2 => [sub (x j) (con 5)]
  | [_,j,k], 3 => [sub (con 3) (x j), sub (x k) (con 5), sub (con 5) (x k)]
  | [i,j,k], 4 => [sub (con 3) (x i), sub (x j) (con 4), sub (x k) (con 5)]
  | [_,_,_,k], _ => [sub (x k) (con 13)]
  | _, _ => [con (-1)]

structure Var where
  path : Path
  opt : Nat

def Var.forms (v : Var) : List F :=
  let l := need v.path.base v.opt ++ v.path.forms
  l ++ List.replicate (17 - l.length) []

def incr : List Nat → Bool
  | a::b::l => Nat.ble a b && incr (b::l)
  | [a] => Nat.blt a 7
  | [] => true

def Var.valid (v : Var) : Bool :=
  v.path.ok 7 && incr v.path.base && Nat.beq v.forms.length 17 &&
    v.forms.all fun L => Nat.ble L.length 15 && tame 20 L

inductive VTree
  | leaf (v : Var)
  | node (l r : VTree)

def match2 : Tree → VTree → Bool
  | .leaf c, .leaf v => Nat.beq c (packF v.forms) && v.valid
  | .node a b, .node c d => match2 a c && match2 b d
  | _, _ => false

def Tree.Good (T : Tree) : Prop := ∀ i, ∃ v : Var, T.get i = packF v.forms ∧ v.valid = true

theorem good_node {a b : Tree} (ha : a.Good) (hb : b.Good) : (Tree.node a b).Good := by
  intro i
  change ∃ v : Var, cond _ (a.get _) (b.get _) = _ ∧ _
  cases Nat.beq (Nat.mod i 2) 0
  · exact hb _
  · exact ha _

theorem good_of {T : Tree} {V : VTree} (h : match2 T V = true) : T.Good := by
  induction T generalizing V with
  | leaf c =>
    cases V with
    | leaf v =>
      have h := Bool.and_eq_true_iff.mp h
      exact fun _ => ⟨v, Nat.eq_of_beq_eq_true h.1, h.2⟩
    | node => cases h
  | node a b iha ihb =>
    cases V with
    | leaf => cases h
    | node c d =>
      have h := Bool.and_eq_true_iff.mp h
      exact good_node (iha h.1) (ihb h.2)

theorem alpha_base (l : List Int) (h2 : ∀ a ∈ l, 2 ≤ a) (hl : l.length = 7)
    (mono : ∀ i j, i ≤ j → j < 7 → l.getD i 0 ≤ l.getD j 0) (b : List Nat) (o : Nat)
    (hi : incr b = true) (h : ∀ L ∈ need b o, 0 ≤ ev L (env l)) : Alpha (arms l b) := by
  have lo : ∀ i, i < 7 → 2 ≤ l.getD i 0 := by
    intro i hi
    have hi' : i < l.length := by omega
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi', Option.getD_some]
    exact h2 _ (List.getElem_mem _)
  unfold need at h
  split at h <;> try simp only [incr, Bool.and_eq_true, Nat.ble_eq] at hi
  all_goals try simp only [List.forall_mem_cons, ev_sub, ev_x, ev_con] at h
  · rename_i i
    have hi : i < 7 := Nat.le_of_ble_eq_true hi
    have := lo i hi
    exact Spider.Pack.single _ (by beta_reduce; omega)
  · rename_i i j
    obtain ⟨p,q⟩ := hi
    have q : j < 7 := Nat.le_of_ble_eq_true q
    have a := lo i (by omega)
    exact (AlphaSupply.alphaBase).two _ _ (by beta_reduce; omega) (by beta_reduce; omega) (.inr (by beta_reduce; omega))
  iterate 5
    · rename_i i j k
      obtain ⟨p,q,r⟩ := hi
      have r : k < 7 := Nat.le_of_ble_eq_true r
      have a := lo i (by omega)
      have b := mono i j p (by omega)
      have c := mono j k q r
      refine (AlphaSupply.alphaBase).three _ _ _ a b c ?_
      unfold Nine.exceptional
      beta_reduce
      omega
  · rename_i i j m k
    obtain ⟨p,q,r,s⟩ := hi
    have s : k < 7 := Nat.le_of_ble_eq_true s
    exact (AlphaSupply.alphaBase).four _ _ _ _ (by have := lo i (by omega); beta_reduce; omega)
      (mono i j p (by omega)) (mono j m q (by omega)) (mono m k r s) (by beta_reduce; omega)
  · exact absurd h.1 (by decide)

theorem halves_ints (l : List Nat) : ints (halvesN l) = halves (ints l) := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [ints, halvesN, List.map_cons, halves] at ih ⊢
    rw [ih]; rfl

theorem halves_len (l : List Nat) : (halvesN l).length = 2*l.length := by
  induction l with
  | nil => rfl
  | cons x l ih => simp [halvesN, ih]; omega

theorem hz_of_get {T : Tree} (g : T.Good) (i : Nat) (l : List Nat) (n7 : l.length = 7)
    (h2 : ∀ a ∈ l, 2 ≤ a ∧ a ≤ 20)
    (mono : ∀ i j, i ≤ j → j < 7 → l.getD i 0 ≤ l.getD j 0)
    (h : tst (T.get i) (hp (1::halvesN l)) = true) : HZ (ints l) := by
  obtain ⟨v,e,ok⟩ := g i
  rw [e] at h
  simp only [Var.valid, Bool.and_eq_true, List.all_eq_true] at ok
  obtain ⟨⟨⟨k1,k2⟩,k3⟩,k4⟩ := ok
  have hh : ∀ l : List Nat, (∀ a ∈ l, a ≤ 20) → ∀ x ∈ halvesN l, x ≤ 20 := by
    intro l
    induction l with
    | nil => simp [halvesN]
    | cons a l ih =>
      intro h
      have p := List.forall_mem_cons.mp h
      exact List.forall_mem_cons.mpr ⟨by omega, List.forall_mem_cons.mpr ⟨by omega, ih p.2⟩⟩
  have f := tst_sound v.forms (halvesN l) (Nat.eq_of_beq_eq_true k3) (by rw [halves_len, n7])
    (hh l fun a ha => (h2 a ha).2) (fun L hL => Nat.le_of_ble_eq_true (k4 L hL).1)
    (fun L hL => (k4 L hL).2) h
  have ee : ints (1::halvesN l) = env (ints l) := by
    unfold env
    rw [← halves_ints]; rfl
  rw [ee] at f
  have h2' : ∀ a ∈ ints l, 2 ≤ a := by
    intro a ha
    obtain ⟨n,hn,rfl⟩ := List.mem_map.mp ha
    have := (h2 n hn).1
    simp only [Int.ofNat_eq_coe]; omega
  have gd : ∀ i, (ints l).getD i 0 = ((l.getD i 0 : Nat) : Int) := by
    intro i
    simp only [ints, List.getD_eq_getElem?_getD, List.getElem?_map]
    cases l[i]? <;> rfl
  have len : (ints l).length = 7 := by simp [ints, n7]
  refine realize (ints l) v.path k1 len h2' (alpha_base _ h2' len ?_ _ v.opt k2 ?_) ?_
  · intro i j a b
    rw [gd, gd]
    exact_mod_cast mono i j a b
  · intro L hL
    exact f L (List.mem_append_left _ (List.mem_append_left _ hL))
  · intro L hL
    exact f L (List.mem_append_left _ (List.mem_append_right _ hL))

#print axioms hz_of_get
end Spider11.Enum
