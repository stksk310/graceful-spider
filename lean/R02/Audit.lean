import Boundary

namespace Audit
open Cover Cover.E Cover.Test
-- The initial example from chapter 2 §4. A forbidden start occurs only inside.
def box (a b : Int) : B := fun i => match i with
 | 0 => (2,2)
 | 1 => (4,4)
 | 2 => (a,b)
 | 3 | 4 => (3,3)
 | _ => (5,5)
theorem gap :
 (rules6 1).check (box 4 4) = true ∧
 (rules6 1).check (box 6 6) = true ∧
 (rules6 1).check (box 4 6) = false ∧
 (rules6 1).check (box 5 5) = false := by decide +kernel

theorem badPermutation :
 verify 6 rules6 (.leaf [0,1,2,3,4,4] 1) (box 4 4) = false := by decide +kernel
theorem badCut :
 verify 6 rules6 (.cut 6 4 (.leaf [0,1,2,3,4,5] 1) (.leaf [0,1,2,3,4,5] 1)) (box 4 4) = false := by
 decide +kernel
theorem badVertex :
 Spider.Cert.check [2,2] [[4,1],[2,1]] = false := by decide +kernel
theorem badDifference :
 Spider.Cert.check [2,2] [[1,2],[3,4]] = false := by decide +kernel
theorem badRootOrder :
 Spider.valid 6 ⟨[3,0,2,2],[1,-1,1,0],[none,none,none,none]⟩ = false := by decide +kernel

#print axioms gap
#print axioms badPermutation
#print axioms badCut
#print axioms badVertex
#print axioms badDifference
#print axioms badRootOrder
end Audit

namespace Spider
-- Width-one core of any odd size, with arbitrary actual unit arms anywhere.
theorem narrowAndUnits {L A : Arms} {r : Int} {t : Nat}
 (h : Odd.narrow A) (p : Pos A) (hr : 0 ≤ r)
 (n : (A.length:Int) = 2*r+1) (u : (List.replicate t 1 ++ A).Perm L) : HZ L := by
 apply HZ.perm _ u
 clear u
 induction t with
 | zero => exact Odd.oddWidth h p hr n
 | succ _ ih => exact ih.unit

example : Graceful [5,4,1,5,4,5,4,5,1,1] := by
 apply Low.graceful; apply HZ.low
 exact narrowAndUnits (A:=[5,4,5,4,5,4,5]) (t:=3) (r:=3)
   (by simp [Odd.narrow]) (by simp [Pos]) (by decide) (by decide) (by decide)
#print axioms narrowAndUnits
end Spider
