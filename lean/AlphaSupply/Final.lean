import AlphaSupply.Integrate
import AlphaSupply.A4Reduction
import AlphaSupply.Tiny
import AlphaSupply.O22

/-!
# The 8–10 arm theorem from the remaining R10/R11 obligations

`graceful810_of_R10` is the R02 final theorem with `AlphaBase` discharged except
for the explicitly stated propositions of `AlphaSupply.R10`.
-/
namespace AlphaSupply

theorem graceful810_of_R10 (hS : R10.Separated) (hDB : R10.DirectBalanced)
    (hDS : R10.DirectSmall) (h22 : R10.P22) (h33 : R10.P33) (hT : R10.Tiny)
    (hF : R10.FiniteBridge) (L : Spider.Arms)
    (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L :=
  graceful810_of_A4 (R10.a4_of_obligations hS hDB hDS h22 h33 hT hF) L n p

/-- `R10.Tiny` is now proved (R10 tiny sharp families, 35 kernel-checked sources + C4). -/
theorem tiny_ok : R10.Tiny := fun n hn => TinyFam.tiny n hn

/-- The final theorem with `R10.Tiny` discharged. -/
theorem graceful810_of_R10' (hS : R10.Separated) (hDB : R10.DirectBalanced)
    (hDS : R10.DirectSmall) (h22 : R10.P22) (h33 : R10.P33) (hF : R10.FiniteBridge)
    (L : Spider.Arms) (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L :=
  graceful810_of_R10 hS hDB hDS h22 h33 tiny_ok hF L n p

end AlphaSupply
