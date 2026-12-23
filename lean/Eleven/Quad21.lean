import Certificate

namespace Spider.Cert.Quad21
open Fusion

set_option maxRecDepth 20000
set_option maxHeartbeats 2000000

private def prev (r : Rows) (t : Point) :=
  if t.2 = 0 then 0 else readV r (t.1,t.2-1)

private def crossing (s : Int) (r : Rows) (t : Point) :=
  let x := prev r t
  let y := readV r t
  decide ((x ≤ s ∧ s < y) ∨ (y ≤ s ∧ s < x))

/-- The labels pass the ordinary certificate plus an edge-by-edge cut test. -/
def alphaCheck (l : Arms) (r : Rows) :=
  check l r && decide (0 ≤ cut l ∧ cut l ≤ total l) &&
  (points l).all (crossing (cut l) r)

theorem alphaProof (l : Arms) (r : Rows) (h : alphaCheck l r = true) : Alpha l := by
  simp only [alphaCheck, check, Bool.and_eq_true, List.isPerm_iff, decide_eq_true_eq,
             List.all_eq_true] at h
  let f : Site l → Int := fun e => readV r (pt e)
  refine ⟨Site l,Site l,parent,some,f,.canonical l,h.1.2.1,h.1.2.2,full h.1.1.1.1,?_,?_⟩
  · have eq : diff (withRoot f) parent some = fun e => readD r (pt e) := by
      funext e
      simp only [diff,parent,readD,pt]
      split <;> rfl
    rw [eq]
    exact full h.1.1.1.2
  · intro e
    have hh := h.2 (pt e) (ptMem e)
    simp only [crossing,decide_eq_true_eq] at hh
    have hp : withRoot f (parent e) = prev r (pt e) := by
      simp only [prev,parent,pt]
      split <;> rfl
    rw [hp]
    exact hh

private theorem q6_12_12_12 : Alpha [6, 12, 12, 12] := alphaProof _ [[41, 1, 40, 5, 39, 2], [42, 6, 36, 8, 30, 11, 34, 13, 33, 9, 35, 3], [38, 7, 32, 16, 26, 18, 27, 15, 28, 10, 37, 4], [29, 14, 31, 17, 24, 21, 22, 20, 25, 19, 23, 12]] (by decide +kernel)
private theorem q7_12_12_12 : Alpha [7, 12, 12, 12] := alphaProof _ [[42, 5, 39, 7, 31, 9, 37], [43, 3, 38, 8, 33, 6, 32, 12, 30, 17, 34, 1], [41, 2, 40, 11, 27, 20, 22, 21, 24, 15, 29, 10], [36, 13, 28, 16, 26, 18, 23, 19, 25, 14, 35, 4]] (by decide +kernel)
private theorem q8_10_12_12 : Alpha [8, 10, 12, 12] := alphaProof _ [[40, 5, 34, 11, 39, 6, 38, 1], [42, 4, 35, 10, 31, 15, 32, 14, 28, 9], [41, 2, 29, 18, 26, 16, 25, 13, 33, 7, 37, 3], [36, 12, 27, 20, 22, 21, 24, 19, 23, 17, 30, 8]] (by decide +kernel)
private theorem q8_11_12_12 : Alpha [8, 11, 12, 12] := alphaProof _ [[42, 5, 39, 7, 33, 12, 35, 4], [41, 2, 40, 11, 27, 20, 22, 21, 24, 15, 37], [43, 3, 38, 8, 32, 13, 30, 17, 31, 6, 34, 1], [36, 9, 29, 14, 25, 19, 23, 18, 26, 16, 28, 10]] (by decide +kernel)
private theorem q8_12_12_12 : Alpha [8, 12, 12, 12] := alphaProof _ [[44, 2, 35, 13, 33, 9, 37, 6], [43, 3, 38, 8, 40, 14, 30, 7, 41, 4, 42, 1], [39, 12, 26, 22, 23, 21, 24, 17, 32, 15, 34, 5], [36, 11, 29, 16, 27, 18, 28, 20, 25, 19, 31, 10]] (by decide +kernel)
private theorem q9_10_12_12 : Alpha [9, 10, 12, 12] := alphaProof _ [[41, 2, 40, 11, 30, 17, 32, 9, 37], [42, 5, 39, 7, 33, 6, 31, 13, 35, 4], [43, 3, 38, 8, 29, 15, 24, 21, 22, 20, 27, 10], [36, 12, 28, 16, 26, 18, 23, 19, 25, 14, 34, 1]] (by decide +kernel)
private theorem q9_11_12_12 : Alpha [9, 11, 12, 12] := alphaProof _ [[43, 2, 33, 9, 39, 5, 41, 8, 37], [44, 4, 30, 15, 28, 14, 31, 12, 32, 11, 36], [42, 7, 34, 16, 25, 18, 23, 19, 27, 17, 29, 6], [38, 10, 26, 20, 22, 21, 24, 13, 35, 3, 40, 1]] (by decide +kernel)
private theorem q9_12_12_12 : Alpha [9, 12, 12, 12] := alphaProof _ [[44, 1, 43, 6, 42, 8, 31, 12, 38], [45, 5, 36, 14, 27, 17, 26, 20, 24, 19, 30, 10], [41, 11, 32, 16, 28, 13, 37, 9, 34, 7, 40, 2], [39, 4, 33, 15, 29, 21, 23, 22, 25, 18, 35, 3]] (by decide +kernel)
private theorem q10_10_10_12 : Alpha [10, 10, 10, 12] := alphaProof _ [[42, 4, 35, 10, 31, 15, 33, 7, 37, 3], [41, 2, 29, 18, 26, 16, 25, 13, 32, 9], [40, 5, 34, 14, 28, 11, 39, 6, 38, 1], [36, 12, 27, 20, 22, 21, 24, 19, 23, 17, 30, 8]] (by decide +kernel)
private theorem q10_10_11_12 : Alpha [10, 10, 11, 12] := alphaProof _ [[43, 3, 38, 8, 31, 17, 30, 9, 35, 4], [42, 5, 39, 7, 32, 13, 33, 6, 34, 1], [41, 2, 40, 11, 27, 20, 22, 21, 24, 15, 37], [36, 12, 29, 14, 25, 19, 23, 18, 26, 16, 28, 10]] (by decide +kernel)
private theorem q10_10_12_12 : Alpha [10, 10, 12, 12] := alphaProof _ [[44, 2, 35, 13, 33, 7, 41, 4, 42, 1], [43, 3, 38, 8, 40, 9, 30, 14, 37, 10], [39, 11, 29, 16, 27, 18, 28, 20, 25, 19, 31, 6], [36, 12, 26, 22, 23, 21, 24, 17, 32, 15, 34, 5]] (by decide +kernel)
private theorem q10_11_11_12 : Alpha [10, 11, 11, 12] := alphaProof _ [[38, 9, 39, 5, 41, 8, 35, 3, 40, 1], [44, 4, 30, 15, 28, 14, 31, 12, 32, 11, 36], [43, 2, 33, 10, 26, 20, 22, 21, 24, 13, 37], [42, 7, 29, 17, 27, 19, 23, 18, 25, 16, 34, 6]] (by decide +kernel)
private theorem q10_11_12_12 : Alpha [10, 11, 12, 12] := alphaProof _ [[45, 5, 36, 13, 28, 16, 32, 12, 31, 10], [39, 4, 30, 19, 24, 20, 26, 17, 27, 14, 38], [44, 1, 43, 6, 42, 8, 37, 9, 34, 7, 40, 2], [41, 11, 33, 15, 29, 21, 23, 22, 25, 18, 35, 3]] (by decide +kernel)
private theorem q10_12_12_12 : Alpha [10, 12, 12, 12] := alphaProof _ [[44, 6, 36, 13, 32, 15, 29, 16, 34, 2], [46, 5, 42, 7, 40, 12, 33, 8, 37, 10, 41, 1], [45, 3, 39, 17, 28, 18, 27, 21, 25, 20, 35, 9], [43, 4, 38, 14, 30, 22, 24, 23, 26, 19, 31, 11]] (by decide +kernel)
private theorem q11_11_11_12 : Alpha [11, 11, 11, 12] := alphaProof _ [[45, 2, 41, 1, 43, 5, 35, 6, 33, 7, 40], [44, 3, 31, 14, 27, 18, 26, 16, 34, 10, 42], [37, 12, 28, 17, 32, 11, 30, 8, 39, 4, 38], [36, 13, 25, 19, 24, 20, 23, 21, 22, 15, 29, 9]] (by decide +kernel)
private theorem q11_11_12_12 : Alpha [11, 11, 12, 12] := alphaProof _ [[38, 11, 30, 17, 25, 16, 32, 10, 40, 9, 41], [34, 19, 23, 22, 24, 21, 26, 20, 27, 15, 39], [46, 2, 44, 1, 37, 12, 29, 18, 28, 14, 35, 6], [45, 4, 43, 3, 36, 8, 31, 13, 33, 7, 42, 5]] (by decide +kernel)
private theorem q11_12_12_12 : Alpha [11, 12, 12, 12] := alphaProof _ [[46, 3, 41, 9, 35, 13, 34, 10, 38, 7, 43], [47, 5, 40, 11, 30, 19, 29, 15, 33, 8, 42, 1], [45, 6, 36, 20, 27, 21, 25, 22, 24, 23, 28, 16], [44, 4, 37, 14, 31, 18, 26, 17, 32, 12, 39, 2]] (by decide +kernel)
private theorem q12_12_12_12 : Alpha [12, 12, 12, 12] := alphaProof _ [[48, 3, 42, 9, 38, 13, 34, 15, 39, 5, 45, 2], [47, 6, 41, 10, 36, 16, 31, 20, 33, 11, 43, 1], [46, 8, 35, 19, 26, 24, 25, 22, 28, 23, 27, 17], [44, 7, 37, 14, 32, 18, 30, 21, 29, 12, 40, 4]] (by decide +kernel)

theorem supply {a b c d : Int} (p : a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ 12 ∧ 21 ≤ a/2+b/2+c/2+d/2) :
    Alpha [a,b,c,d] := by
  obtain rfl : d = 12 := by omega
  by_cases eq : c = 10
  · subst c
    obtain rfl : b = 10 := by omega
    obtain rfl : a = 10 := by omega
    exact q10_10_10_12
  by_cases eq : c = 11
  · subst c
    by_cases eq : b = 10
    · subst b
      obtain rfl : a = 10 := by omega
      exact q10_10_11_12
    obtain rfl : b = 11 := by omega
    by_cases eq : a = 10
    · subst a
      exact q10_11_11_12
    obtain rfl : a = 11 := by omega
    exact q11_11_11_12
  obtain rfl : c = 12 := by omega
  by_cases eq : b = 10
  · subst b
    by_cases eq : a = 8
    · subst a
      exact q8_10_12_12
    by_cases eq : a = 9
    · subst a
      exact q9_10_12_12
    obtain rfl : a = 10 := by omega
    exact q10_10_12_12
  by_cases eq : b = 11
  · subst b
    by_cases eq : a = 8
    · subst a
      exact q8_11_12_12
    by_cases eq : a = 9
    · subst a
      exact q9_11_12_12
    by_cases eq : a = 10
    · subst a
      exact q10_11_12_12
    obtain rfl : a = 11 := by omega
    exact q11_11_12_12
  obtain rfl : b = 12 := by omega
  by_cases eq : a = 6
  · subst a
    exact q6_12_12_12
  by_cases eq : a = 7
  · subst a
    exact q7_12_12_12
  by_cases eq : a = 8
  · subst a
    exact q8_12_12_12
  by_cases eq : a = 9
  · subst a
    exact q9_12_12_12
  by_cases eq : a = 10
  · subst a
    exact q10_12_12_12
  by_cases eq : a = 11
  · subst a
    exact q11_12_12_12
  obtain rfl : a = 12 := by omega
  exact q12_12_12_12

#print axioms supply
end Spider.Cert.Quad21
