import Eleven.Enum
import AlphaSupply.Complete
/- Enumeration of the seven-leg lists. For each block with fixed `d ≤ e ≤ f ≤ g`, the inner
   legs `a ≤ b ≤ c ≤ d` are scanned from the largest values down. When the current variant
   fails, the next variant is taken from the token list. -/
namespace Spider11.Enum
open Spider Spider.Pack Spider11.Sym Spider11.Lane

inductive Tree
  | leaf (c : Nat)
  | node (l r : Tree)

noncomputable def Tree.get (t : Tree) : Nat → Nat :=
  Tree.rec (motive := fun _ => Nat → Nat) (fun c _ => c)
    (fun _ _ f g i => cond (Nat.beq (Nat.mod i 2) 0) (f (Nat.div i 2)) (g (Nat.div i 2))) t

/-- Evaluates the argument before passing it on. -/
noncomputable def force (n : Nat) (k : Nat → Bool) : Bool :=
  Nat.rec (motive := fun _ => Bool) (k 0) (fun m _ => k (Nat.succ m)) n

theorem force_eq (n : Nat) (k : Nat → Bool) : force n k = k n := by cases n <;> rfl

noncomputable def step (T : Tree) (U : Nat → Bool) (V cd : Nat) (s : List Nat) (k : List Nat → Bool) : Bool :=
  List.rec (motive := fun _ => Bool) false (fun c ts _ =>
    cond (tst c V) (k (c::ts))
      (List.rec (motive := fun _ => Bool) (and (U cd) (k (c::ts))) (fun i ts' _ =>
        force (T.get i) fun c' => cond (tst c' V) (k (c'::ts')) (and (U cd) (k (c::ts)))) ts)) s

noncomputable def down (body : Nat → List Nat → (List Nat → Bool) → Bool) (n : Nat) :
    List Nat → (List Nat → Bool) → Bool :=
  Nat.rec (motive := fun _ => List Nat → (List Nat → Bool) → Bool) (fun s k => body 0 s k)
    (fun n ih s k => body (Nat.succ n) s fun s => ih s k) n

/-- The head of the state is the empty variant 0 or a variant of the table. -/
def I (T : Tree) : List Nat → Prop
  | [] => True
  | c::_ => c = 0 ∨ ∃ i, c = T.get i

/-- If `body` succeeds, then the goal `G` holds and the continuation succeeds. -/
def Ok (T : Tree) (body : List Nat → (List Nat → Bool) → Bool) (G : Prop) : Prop :=
  ∀ s k, I T s → body s k = true → G ∧ ∃ s', I T s' ∧ k s' = true

theorem down_ok {T : Tree} {body : Nat → List Nat → (List Nat → Bool) → Bool} {G : Nat → Prop}
    (n : Nat) (h : ∀ m, m ≤ n → Ok T (body m) (G m)) : Ok T (down body n) (∀ m, m ≤ n → G m) := by
  induction n with
  | zero =>
    intro s k i e
    obtain ⟨g,r⟩ := h 0 (Nat.le_refl _) s k i e
    exact ⟨fun m hm => Nat.le_zero.mp hm ▸ g, r⟩
  | succ n ih =>
    intro s k i e
    obtain ⟨g,s',i',e'⟩ := h (n+1) (Nat.le_refl _) s _ i e
    obtain ⟨g',r⟩ := ih (fun m hm => h m (by omega)) s' k i' e'
    refine ⟨fun m hm => ?_, r⟩
    by_cases q : m = n+1
    · exact q ▸ g
    · exact g' m (by omega)

theorem tst_zero (V : Nat) : tst 0 V = false := by
  unfold tst
  change Nat.beq (Nat.shiftRight (0 * V) 4032 &&& _) _ = _
  rw [Nat.zero_mul]
  change Nat.beq ((0 >>> 4032) &&& _) _ = _
  rw [Nat.zero_shiftRight, Nat.zero_and]
  rfl

theorem step_ok (T : Tree) (U : Nat → Bool) (V cd : Nat) :
    Ok T (step T U V cd) ((∃ i, tst (T.get i) V = true) ∨ U cd = true) := by
  intro s k i e
  cases s with
  | nil => simp [step] at e
  | cons c ts =>
    simp only [step] at e
    cases h : tst c V with
    | true =>
      rw [h] at e
      refine ⟨.inl ?_, _, i, e⟩
      rcases i with rfl | ⟨j,rfl⟩
      · rw [tst_zero] at h; cases h
      · exact ⟨j,h⟩
    | false =>
      rw [h] at e
      cases ts with
      | nil =>
        have := Bool.and_eq_true_iff.mp e
        exact ⟨.inr this.1, _, i, this.2⟩
      | cons j ts =>
        simp only [cond_false, force_eq] at e
        cases h' : tst (T.get j) V with
        | true =>
          rw [h'] at e
          exact ⟨.inl ⟨j,h'⟩, T.get j :: ts, Or.inr ⟨j,rfl⟩, e⟩
        | false =>
          rw [h'] at e
          have := Bool.and_eq_true_iff.mp e
          exact ⟨.inr this.1, _, i, this.2⟩

noncomputable def arm (x p : Nat) : Nat := Nat.mul (Nat.add (Nat.mul (Nat.div x 2) X) (Nat.mod x 2)) p

theorem force_ok {T : Tree} {n : Nat} {b : Nat → List Nat → (List Nat → Bool) → Bool} {G : Prop}
    (h : Ok T (b n) G) : Ok T (fun s k => force n fun n => b n s k) G := by
  intro s k i e
  simp only [force_eq] at e
  exact h s k i e

abbrev P0 : Nat := 228910131428177603701755406038597370992866256605996714416239305740707356279544553417171483432814473032565478203542224449422544427767103399934794267554112492152570643747783615393289357881580751887291609577050486119385936116125581404470429097773717389138692933902315347725871293766854763709974986644983264429564711070350563522040399138184502765579565271776437524767219607364330343620246397252375590392067099313695524738912790075431862503208410123955197790844902368915156543066869228757701257705464810732957386428986999720416931970101723139791242081350688640076611213184787464723604890702270021713895829613969276994985014364487678263308362490038590335423610626980191000005473125921597417923940324803866846904812245997039463026449953790335867383604239048081272376364499889154174619381286132139726802541904422153396907189539634801218849822748376475140814390481137971610636651543538899732162561295745248744175743178153962997058705210024539453107059157058925528424545393257507597364998430284303652618537241371092574259540395037079680377978341031936
abbrev P1 : Nat := 925523631809047918507808915013174343006990497976890307491533760976942825412157396385031528785372251032030681400901642002477833426767184387343955705795880553555370415324970608869130154498070284494448923578669897222826668401826976211221365596131277796416266571966724828944116673977324537000209332135978721001772645860372045732168904445696021852574128055463209732583264685254075110043462318733537248110491605697582541726845159886716870893985897356569465053999819856631633580110898489602220450743708504681825102467021819092022398105605148036506790842119289330257283500916937150359265472775283546040122301267920115794988581740133497814507809226316080565540621553323472656635010156823816381991466730828433457348289531880490713853927338907650295839195196291190183108782773867294313240177739054272302997307305371870273048855559958177900851568273553787307555754789395471794176
abbrev P2 : Nat := 3742053650892133432367999773538322459225928823527575869347258443714776254479140165467924450143929014376701328043796892084250680644651644268919891406030558009514559848402392186697349032657288467726728117428485865736692545611669179323917560467904459270003565249200768855069969069462910188335948939853235385655600614050799627402904169955617680686939217306230732743306013312855692685442723231659949822010462888578091073832552856131420378840703853686445535243055462767679945780563431553986820134725467051353840270015201262955847832589866641019681571016376279703475133297517542073557917754709550486937454822846451632280550418910946262563991699255138480187856382366661603621981981643212128456085078016

/-- The block `d ≤ e ≤ f ≤ g` (leg lengths with 2 subtracted). -/
noncomputable def block (T : Tree) (U : Nat → Bool) (d e f g : Nat) : List Nat → (List Nat → Bool) → Bool :=
  fun s k => force (hp [1,0,0,0,0,0,0,(d+2)/2,(d+2)%2,(e+2)/2,(e+2)%2,(f+2)/2,(f+2)%2,(g+2)/2,(g+2)%2]) fun V0 =>
    down (fun c s k => force (Nat.add V0 (arm (Nat.add c 2) P2)) fun V1 =>
      down (fun b s k => force (Nat.add V1 (arm (Nat.add b 2) P1)) fun V2 =>
        down (fun a s k => force (Nat.add V2 (arm (Nat.add a 2) P0)) fun V3 =>
          step T U V3 (a+32*(b+32*(c+32*(d+32*(e+32*(f+32*g)))))) s k) b s k) c s k) d s k

def halvesN : List Nat → List Nat
  | [] => []
  | x::l => x/2 :: x%2 :: halvesN l

def G (T : Tree) (U : Nat → Bool) (a b c d e f g : Nat) : Prop :=
  (∃ i, tst (T.get i) (hp (1::halvesN [a+2,b+2,c+2,d+2,e+2,f+2,g+2])) = true) ∨
    U (a+32*(b+32*(c+32*(d+32*(e+32*(f+32*g)))))) = true

theorem block_ok (T : Tree) (U : Nat → Bool) (d e f g : Nat) :
    Ok T (block T U d e f g) (∀ c, c ≤ d → ∀ b, b ≤ c → ∀ a, a ≤ b → G T U a b c d e f g) := by
  unfold block
  refine force_ok (b := fun V0 s k => down _ d s k) (down_ok d fun c _ => ?_)
  refine force_ok (b := fun V1 s k => down _ c s k) (down_ok c fun b _ => ?_)
  refine force_ok (b := fun V2 s k => down _ b s k) (down_ok b fun a _ => ?_)
  refine force_ok (b := fun V3 s k => step T U V3 _ s k) ?_
  have key : Nat.add (Nat.add (Nat.add (hp [1,0,0,0,0,0,0,(d+2)/2,(d+2)%2,(e+2)/2,(e+2)%2,(f+2)/2,(f+2)%2,(g+2)/2,(g+2)%2])
      (arm (Nat.add c 2) P2)) (arm (Nat.add b 2) P1)) (arm (Nat.add a 2) P0) =
      hp (1::halvesN [a+2,b+2,c+2,d+2,e+2,f+2,g+2]) := by
    change hp _ + arm (c+2) P2 + arm (b+2) P1 + arm (a+2) P0 = _
    have p2 : P2 = X^8 := by decide +kernel
    have p1 : P1 = X^10 := by decide +kernel
    have p0 : P0 = X^12 := by decide +kernel
    have hx (x n : Nat) : arm x (X^n) = x/2 * X^(n+1) + x%2 * X^n := by
      change (x/2*X + x%2)*X^n = _
      rw [Nat.add_mul, Nat.pow_succ]; ac_rfl
    rw [p2, p1, p0, hx, hx, hx]
    simp only [halvesN, hp, List.length_cons, List.length_nil, Nat.zero_mul, Nat.zero_add, Nat.reduceAdd]
    omega
  rw [key]
  exact step_ok T U _ _

/-- The blocks checked by one theorem, as pairs `(code, token list)`. -/
noncomputable def blocks (T : Tree) (U : Nat → Bool) (l : List (Nat × List Nat)) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun x _ r => and
    (block T U (Nat.mod x.1 32) (Nat.mod (Nat.div x.1 32) 32) (Nat.mod (Nat.div x.1 1024) 32) (Nat.div x.1 32768)
      (0::x.2) (fun _ => true)) r) l

def blk1 (T : Tree) (U : Nat → Bool) (x : Nat × List Nat) : Prop :=
  block T U (Nat.mod x.1 32) (Nat.mod (Nat.div x.1 32) 32) (Nat.mod (Nat.div x.1 1024) 32) (Nat.div x.1 32768)
      (0::x.2) (fun _ => true) = true

theorem blocks_cons {T : Tree} {U : Nat → Bool} {x : Nat × List Nat} {l : List (Nat × List Nat)}
    (h : blocks T U (x::l) = true) : blk1 T U x ∧ blocks T U l = true := by
  unfold blocks at h ⊢
  unfold blk1
  dsimp only at h
  exact (Bool.and_eq_true _ _).mp h

theorem dm (a n : Nat) : Nat.mod a n = a % n := rfl
theorem dd (a n : Nat) : Nat.div a n = a / n := rfl

theorem decode {d e f g x : Nat} (d32 : d < 32) (e32 : e < 32) (f32 : f < 32)
    (m : d+32*(e+32*(f+32*g)) = x) : Nat.mod x 32 = d ∧ Nat.mod (Nat.div x 32) 32 = e ∧
      Nat.mod (Nat.div x 1024) 32 = f ∧ Nat.div x 32768 = g := by
  rw [dm, dm, dm, dd, dd, dd]; omega

theorem blocks_ok {T : Tree} {U : Nat → Bool} {l : List (Nat × List Nat)} (h : blocks T U l = true)
    {a b c d e f g : Nat} (hc : c ≤ d) (hb : b ≤ c) (ha : a ≤ b) (d32 : d < 32) (e32 : e < 32) (f32 : f < 32)
    (m : d+32*(e+32*(f+32*g)) ∈ l.map Prod.fst) : G T U a b c d e f g := by
  induction l with
  | nil => simp at m
  | cons x l ih =>
    have h := blocks_cons h
    rcases List.mem_cons.mp m with m | m
    · obtain ⟨e1,e2,e3,e4⟩ := decode d32 e32 f32 m
      have h1 := h.1
      unfold blk1 at h1
      rw [e1, e2, e3, e4] at h1
      exact (block_ok T U d e f g _ _ (show I T (0::x.2) from Or.inl rfl) h1).1 c hc b hb a ha
    · exact ih h.2 m

#print axioms blocks_ok
end Spider11.Enum
