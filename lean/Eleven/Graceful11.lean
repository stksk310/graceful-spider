import Eleven.LongCover
import Eleven.Mid
import Eleven.Short
/- Every spider with eleven legs is graceful. -/
namespace Spider
open Cover Spider.Pack Spider.Pack.Selection Spider11
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

theorem sevenInt {a b c d e f g : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ 20) : HZ [a,b,c,d,e,f,g] := by
  have z := Enum.seven a.toNat b.toNat c.toNat d.toNat e.toNat f.toNat g.toNat (by omega)
  have e : Lane.ints [a.toNat,b.toNat,c.toNat,d.toNat,e.toNat,f.toNat,g.toNat] = [a,b,c,d,e,f,g] := by
    simp only [Lane.ints, List.map_cons, List.map_nil, List.cons.injEq, and_true, Int.ofNat_eq_coe]
    omega
  rwa [e] at z

theorem shortInt {a b c d e f g h i j k : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ i ≤ j ∧ j ≤ k ∧ k ≤ 12) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  have z := Short.short11 a.toNat b.toNat c.toNat d.toNat e.toNat f.toNat g.toNat h.toNat i.toNat
    j.toNat k.toNat (by omega)
  have e : Lane.ints [a.toNat,b.toNat,c.toNat,d.toNat,e.toNat,f.toNat,g.toNat,h.toNat,i.toNat,
      j.toNat,k.toNat] = [a,b,c,d,e,f,g,h,i,j,k] := by
    simp only [Lane.ints, List.map_cons, List.map_nil, List.cons.injEq, and_true, Int.ofNat_eq_coe]
    omega
  rwa [e] at z

/-- Eleven legs in nondecreasing order. -/
theorem sorted11 {a b c d e f g h i j k : Int}
    (p : 1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ i ≤ j ∧ j ≤ k) :
    Low [a,b,c,d,e,f,g,h,i,j,k] := by
  by_cases one : a = 1
  · subst one
    have ten : Low [b,c,d,e,f,g,h,i,j,k] :=
      reduce810 (Verified.assemble (resolve (inputs
        ⟨shells AlphaSupply.alphaBase, fourHZ AlphaSupply.alphaBase, extend⟩))) _
        (.inr (.inr rfl)) (by
          intro x hx
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          omega)
    exact ten.unit
  by_cases big : 21 ≤ g
  · by_cases hd : 13 ≤ d
    · exact reduce11 (by omega) (cover a b c d e f g h i (by omega))
    · exact mid11 (by omega) (cover a b c d e f g h i (by omega))
  by_cases hk : 13 ≤ k
  · have hz := sevenInt (a:=a) (b:=b) (c:=c) (d:=d) (e:=e) (f:=f) (g:=g) (by omega)
    exact (attach (fourShell AlphaSupply.alphaBase h i j k (by omega) (by omega) (by omega) (by omega))
      hz).perm (by shuffle)
  · exact shortInt (by omega)

theorem low11 (L : Arms) (n : L.length = 11) (p : Pos L) : Low L := by
  let cmp := fun a b : Int => decide (a ≤ b)
  let M := L.mergeSort cmp
  have hp : M.Perm L := List.mergeSort_perm _ _
  have hh := hp.length_eq
  have hs : M.Pairwise (· ≤ ·) := by
    have h := List.sorted_mergeSort (le := cmp) (by simp [cmp]; intros; omega)
      (by simp [cmp]; intros; omega) L
    simpa [cmp,M] using h
  have pm : Pos M := fun a ha => p a (hp.mem_iff.mp ha)
  have lo : 1 ≤ M.getD 0 0 := by
    have h0 : 0 < M.length := by omega
    simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h0,Option.getD_some]
    exact pm _ (List.getElem_mem _)
  let x := fun i => M.getD i 0
  have v := tabulate M 0
  apply Low.perm _ hp
  rw [hh,n] at v
  rw [← v]
  exact sorted11 (a := x 0) (b := x 1) (c := x 2) (d := x 3) (e := x 4) (f := x 5) (g := x 6)
    (h := x 7) (i := x 8) (j := x 9) (k := x 10)
    (by refine ⟨lo,?_⟩; repeat' first | constructor | exact adjacent M hs _ (by omega))

/-- **Every spider with exactly eleven legs of positive integer lengths is graceful.** -/
theorem graceful11_complete (L : Arms) (n : L.length = 11) (p : Pos L) : Graceful L :=
  (low11 L n p).graceful

#print axioms graceful11_complete
end Spider
