import Eleven.RowSpec
import Cfour
import Offset

/- Five arbitrary positive-width rows above a supplied base.
   The same permutation of entering differences serves every branch. -/
namespace Spider.Pack.DenseFive
open RowSpec
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

private theorem up (x : Int) : (x+1)/2 = x-x/2 := by omega
private theorem down (x : Int) : (x-1)/2 = x-1-x/2 := by omega

private def plan (A : Arms) (rows : List (Int × Int × Nat × Option Nat)) : List RowSpec :=
  let ws := rows.map Prod.fst
  rows.map fun (w,d,i,p) =>
    ⟨w, d, total (ws.drop i), p.map fun j => total A + ((1+j:Nat):Int) + total ws⟩

local macro "usePlan" A:ident h:ident x:ident y:ident z:ident w:ident t:ident
    u:term:arg v:term:arg a:term:arg b:term:arg : tactic =>
  `(tactic| (
    let table : List (Int × Int × Nat × Option Nat) :=
      [($x - (Option.toList ($u : Option Nat)).length, if ($u : Option Nat).isSome then -1 else 1, 4, $u),
       ($y - (Option.toList ($v : Option Nat)).length, if ($v : Option Nat).isSome then 1 else -1, 0, $v),
       ($z - (Option.toList ($a : Option Nat)).length, if ($a : Option Nat).isSome then -1 else 1, 3, $a),
       ($w - (Option.toList ($b : Option Nat)).length, if ($b : Option Nat).isSome then 1 else -1, 1, $b),
       ($t,0,2,none)]
    let rs := plan $A table
    suffices aux : HZ ($A ++ rs.map RowSpec.size) by
      simpa [rs,table,plan,RowSpec.size,pre] using aux
    apply RowSpec.finishAll allPaths rs $h
    · simp [rs,table,plan,total,RowSpec.fits]
      repeat' apply And.intro
      all_goals omega
    · simp [rs,table,plan,guards,Guard,RowSpec.gap,first,total,K,Rank.D]
      simp only [up,down] at *
      repeat' apply And.intro
      all_goals try apply Or.inr
      all_goals omega
    · simp [rs,table,plan,depths,RowSpec.gap,total] <;> shuffle
    · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)))

/-- The five lengths are sorted as t ≤ x ≤ y ≤ z ≤ w.
    The shortest one is processed last. -/
theorem attach {A : Arms} (h : Alpha A) {t x y z w : Int}
    (ord : cut A < t ∧ t ≤ x ∧ x ≤ y ∧ y ≤ z ∧ z ≤ w)
    (dense : w ≤ cut A + t/2) (large : 13 ≤ w)
    (ho : 0 ≤ odds A ∧ odds A ≤ 2) : HZ (A ++ [x,y,z,w,t]) := by
  by_cases eq : t = w
  · obtain rfl : t = x := by omega
    obtain rfl : t = y := by omega
    obtain rfl : t = z := by omega
    subst w
    exact equalTail h (offset allPaths) 4 ord.1
  unfold odds at ho
  by_cases f0 : x = 4*(t - cut A - 1)+1
  · by_cases f1 : y = 4*(cut A - x/2)+1
    · usePlan A h x y z w t (some 1) (some 0) none none
    · usePlan A h x y z w t (some 0) none none none
  by_cases f1 : y = 4*(cut A - x/2)+1
  · by_cases f2 : z = 4*(w+t-cut A-1-(x+1)/2-y/2)+1 ∨
        w = 4*(cut A+(x+1)/2-(y+1)/2-z/2+1)+1
    · by_cases f3 : z = 4*(w+t-cut A-2-(x+1)/2-y/2)+1 ∨
          w-1 = 4*(total A-cut A+1+x/2-y/2-(z+1)/2)+1
      · rcases f2 with F|F <;> rcases f3 with G|G
        · omega
        · usePlan A h x y z w t (some 0) (some 1) none none
        · have e1 : x = y := by omega
          have e2 : y = z := by omega
          have e3 : w = y+4 := by omega
          usePlan A h x y z w t (some 0) (some 1) none none
        · omega
      · rcases f2 with F|F <;> usePlan A h x y z w t none (some 0) none (some 1)
    · usePlan A h x y z w t none (some 0) none none
  by_cases f2 : z = 4*(w+t-cut A-1-(x+1)/2-y/2)+1
  · by_cases f3 : w = 4*(cut A+(x+1)/2-(y+1)/2-z/2)+1
    · usePlan A h x y z w t none none none (some 0)
    · usePlan A h x y z w t none none (some 0) none
  by_cases f3 : w = 4*(cut A+(x+1)/2-(y+1)/2-z/2)+1
  · by_cases f4 : z = 4*(w+t-cut A-2-(x+1)/2-y/2)+1
    · usePlan A h x y z w t none none (some 0) (some 1)
    · have less : x < w := by
        apply Int.lt_of_not_ge; intro same
        have xy : x = y := by omega
        have xz : x = z := by omega
        have xw : x = w := by omega
        rw [← xy, ← xz, ← xw] at f3
        rw [← xy] at f1
        omega
      have strict : (x+1)/2 < (w+1)/2 := by omega
      usePlan A h x y z w t none none none (some 0)
  usePlan A h x y z w t none none none none

#print axioms attach
end Spider.Pack.DenseFive
