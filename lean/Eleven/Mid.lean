import Eleven.Reduce
import Eleven.A4Small
import Eleven.Tiny
import Eleven.A5Part0
import Eleven.A5Part1
import Eleven.A5Part2
import Eleven.A5Part3
import Eleven.A5Part4
import Eleven.A5Part5

/- Eleven legs with the fourth at most 12 and the seventh at least 21. The proof of `reduce11`
   uses `13 ≤ d` only for the α-supply of the first four legs, so this file restates it with
   that supply as a hypothesis. The 75 four-leg types without a supply use a five-leg supply. -/
namespace Spider.Pack.Selection
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem toSpider {a b c d : Int} (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d) (ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d])) : Alpha [a,b,c,d] :=
  AlphaSupply.alpha_of_hasAlphaHubZero _ (by simp; omega) ha4

theorem longFive' {a b c d w : Int} (ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]))
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ 21 ≤ w ∧
        2*(a/2+b/2+c/2+d/2) < w) : Alpha [w,a,b,c,d] := by
  have h := ha4
  have eq : AlphaSupply.armS [w,a,b,c,d] =
      Ariadne.appendLengths ![w.toNat] (AlphaSupply.armS [a,b,c,d]) := by
    funext i
    match i with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => rfl
    | ⟨4, _⟩ => rfl
  apply AlphaSupply.alpha_of_hasAlphaHubZero _ (by simp; omega)
  rw [eq]
  have hc := AlphaSupply.kappa_armS [a,b,c,d] (by simp; omega)
  simp only [cut] at hc
  apply LongArm.large h
  · omega
  · change 4*4+1 < w.toNat
    omega

theorem farHit' {a b c d e f g h i j k : Int} (ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]))
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 21 ≤ g)
    (hr : Spider11.Arith.Far (a/2+b/2+c/2+d/2) (a/2+b/2+c/2)
      (d/2+e/2+f/2+g/2) (e/2+f/2+g/2+h/2) h i j k) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  unfold Spider11.Arith.Far Spider11.Arith.extend Spider11.Arith.Two at hr
  have efgh := AlphaSupply.alphaBase.four e f g h (by omega) (by omega) (by omega) (by omega) (by omega)
  rcases hr with r|r|r|r
  · have hz := addPair (longFive' ha4 (w:=i) (a:=a) (b:=b) (c:=c) (d:=d) (by omega))
      (x:=j) (y:=k) (by sm)
    exact (Spider.attach efgh hz).perm (by shuffle)
  · have hz := addPair (toSpider (by omega) ha4) (x:=i) (y:=j) (by sm)
    have ha : Alpha [k,e,f,g,h] := longFive (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)
  · have hz := addPair efgh (x:=j) (y:=k) (by sm)
    have ha : Alpha [i,a,b,c,d] := longFive' ha4 (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)
  · have hz := addPair (AlphaSupply.alphaBase.four d e f g (by omega) (by omega)
      (by omega) (by omega) (by omega)) (x:=i) (y:=j) (by sm)
    have ha : Alpha [k,a,b,c,h] := longFive (by omega)
    exact (Spider.attach ha hz).perm (by shuffle)

theorem beyondHit' {a b c d e f g h i j k : Int} (ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]))
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 21 ≤ g)
    (hr : 2*(a/2+b/2+c/2+d/2) < h) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have ha : Alpha [h,a,b,c,d] := longFive' ha4 (by omega)
  rcases Two.select (cut [h,a,b,c,d]) (odds [h,a,b,c,d]) i j k (by sm) with q|q
  · have hz := extend ha (T:=[i,j]) (by positive) (Tail.pair q)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f g k
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
  · have hz := extend ha (T:=[j,k]) (by positive) (Tail.pair q)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f g i
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)

theorem long11' {a b c d e f g h i j k : Int} (ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]))
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ 21 ≤ g)
    (large : a/2+b/2+c/2 < g)
    (cover : region a b c d e f g h i → success a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have shell := fourShell AlphaSupply.alphaBase h i j k (by omega) (by omega)
    (by omega) (by omega)
  by_cases far : 2*(a/2+b/2+c/2+d/2) < h
  · exact beyondHit' ha4 p far
  have s := Spider11.Arith.split (a/2+b/2+c/2) d e f g h i j k (by omega) (by omega)
  unfold Spider11.Arith.Main at s
  dsimp only at s
  rcases s with t|t|t|t
  · have ha := toSpider (by omega) ha4
    have hz := Three.attach ha (x:=g) (y:=h) (z:=i)
      (by sm) (by sm) (by sm) (by sm) (by sm)
    exact (Spider.attach (fourShell AlphaSupply.alphaBase e f j k
      (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
  · exact farHit' ha4 p t
  · have hz : HZ [a,b,c,d,e,f,g] := middle (by omega)
    exact (Spider.attach shell hz).perm (by shuffle)
  · exact hit (by omega) t (cover t)

theorem five {g : Int} {a b c d : ℕ} (hg : 0 ≤ g)
    (h : AlphaSupply.Alpha (g.toNat :: [a,b,c,d]).get) : Alpha [g,a,b,c,d] := by
  apply AlphaSupply.alpha_of_hasAlphaHubZero _ (by simp; omega)
  have eq : AlphaSupply.armS [g,(a:Int),(b:Int),(c:Int),(d:Int)] = (g.toNat :: [a,b,c,d]).get := by
    funext i
    match i with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => rfl
    | ⟨4, _⟩ => rfl
  rw [eq]
  exact h

open Spider11.Small in
theorem residualFive : ∀ x ∈ residual, ∀ g : ℕ, 21 ≤ g →
    AlphaSupply.Alpha (g :: [x.1,x.2.1,x.2.2.1,x.2.2.2]).get := by
  unfold residual
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape1, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape2, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape3, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape4, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape5, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape6, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape7, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape8, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape9, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape10, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape11, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape12, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape13, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape14, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape15, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape16, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape17, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape18, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape19, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape20, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape21, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape22, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape23, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape24, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape25, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape26, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape27, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape28, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape29, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape30, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape31, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape32, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape33, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape34, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape35, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape36, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape37, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape38, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape39, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape40, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape41, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape42, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape43, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape44, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape45, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape46, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape47, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape48, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape49, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape50, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape51, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape52, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape53, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape54, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape55, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape56, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape57, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape58, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape59, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape60, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape61, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape62, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape63, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape64, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape65, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape66, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape67, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape68, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape69, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape70, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape71, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape72, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape73, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape74, ?_⟩
  refine List.forall_mem_cons.mpr ⟨Spider.TailCoverage.shape75, ?_⟩
  simp

open Spider11.Small in
theorem residualTiny : ∀ x ∈ residual, 11 ≤ x.1/2+x.2.1/2+x.2.2.1/2+x.2.2.2/2 →
    x ∈ [(4,4,4,10),(4,4,6,8),(4,6,6,6),(5,6,6,6),(6,6,6,6),(6,6,6,7),(6,6,6,8),(6,6,7,7)] := by
  decide

theorem mid11 {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧
        h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ d ≤ 12 ∧ 21 ≤ g)
    (cover : region a b c d e f g h i → success a b c d e f g h i) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have s := Spider11.Small.small4 (a := a.toNat) (b := b.toNat) (c := c.toNat) (d := d.toNat) (by omega)
  rcases s with s | s
  · have ha4 : AlphaSupply.Alpha (AlphaSupply.armS [a,b,c,d]) := by
      rw [AlphaSupply.armS_four]; exact s
    exact long11' ha4 (by omega) (by omega) cover
  · have t := residualFive _ s g.toNat (by omega)
    have tn := residualTiny _ s
    dsimp only at t tn
    have ha := five (g := g) (by omega) t
    rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega),
      Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega)] at ha
    by_cases far : cut [a,b,c,d,g] < i
    · have far' := far
      simp only [cut] at far'
      rcases Two.select (cut [g,a,b,c,d]) (odds [g,a,b,c,d]) i j k (by sm) with q|q
      · have hz := extend ha (T:=[i,j]) (by positive) (Tail.pair q)
        exact (Spider.attach (fourShell AlphaSupply.alphaBase e f h k
          (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
      · have hz := extend ha (T:=[j,k]) (by positive) (Tail.pair q)
        exact (Spider.attach (fourShell AlphaSupply.alphaBase e f h i
          (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)
    · have near : i ≤ cut [a,b,c,d,g] := Int.not_lt.mp far
      have sh : Tiny.shape a b c d := by
        have m := tn (by simp only [cut] at near; omega)
        simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at m
        simp only [Tiny.shape, Prod.mk.injEq]
        clear tn t near ha cover s
        rcases m with m|m|m|m|m|m|m|m
        · exact .inl (by omega)
        · exact .inr (.inl (by omega))
        · exact .inr (.inr (.inl (by omega)))
        · exact .inr (.inr (.inr (.inl (by omega))))
        · exact .inr (.inr (.inr (.inr (.inl (by omega)))))
        · exact .inr (.inr (.inr (.inr (.inr (.inl (by omega))))))
        · exact .inr (.inr (.inr (.inr (.inr (.inr (.inl (by omega)))))))
        · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr ((by omega))))))))
      have hz := Tiny.seven sh (g:=g) (h:=h) (i:=i) (by omega) (by omega) (by omega) near
      exact (Spider.attach (fourShell AlphaSupply.alphaBase e f j k
        (by omega) (by omega) (by omega) (by omega)) hz).perm (by shuffle)

#print axioms mid11
end Spider.Pack.Selection