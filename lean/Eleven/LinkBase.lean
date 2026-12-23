import Eleven.Plan
import Eleven.Hit
import Eleven.Cut
/- Translates the packed inequalities into the row conditions. -/
namespace Spider11.Link
open Spider Spider.Pack Spider.Pack.Selection Spider.Pack.RowSpec Spider11.Cut
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

theorem d0 {q p : Int} (h : 0 ≤ p ∧ p ≤ 1) : (2*q+p)/2 = q := by omega
theorem d1 {q p : Int} (h : 0 ≤ p ∧ p ≤ 1) : (2*q+p+1)/2 = q+p := by omega
theorem d2 {q p : Int} (h : 0 ≤ p ∧ p ≤ 1) : (2*q+p-1)/2 = q+p-1 := by omega
theorem d3 {q p : Int} (h : 0 ≤ p ∧ p ≤ 1) : (2*q+p-1+1)/2 = q := by omega

theorem ge {n : Nat} {v : List Int} (z : holds v n) (h : n % 2 = 0) :
    0 ≤ Cut.val (Cut.digs 17 (n/2)) v := by unfold holds at z; rwa [if_pos h] at z
theorem ne {n : Nat} {v : List Int} (z : holds v n) (h : n % 2 ≠ 0) :
    Cut.val (Cut.digs 17 (n/2)) v ≠ 0 := by unfold holds at z; rwa [if_neg h] at z
/-- Reads a packed number whose digits are given explicitly. -/
theorem rd {m : Nat} (l : List Nat) (v : List Int) (h : Cut.digs 17 m = l) : Cut.val (Cut.digs 17 m) v = Cut.val l v := by
  rw [h]
end Spider11.Link
