import AlphaSupply.FiniteBridge

/-!
# GRACEFUL SPIDER 8–10: the unconditional theorem

* `a4` — four-arm hub-zero α-supply (`1 ≤ a ≤ b ≤ c ≤ d`, `13 ≤ d`), from
  the R10 infinite routers (`Routers.lean`) and the kernel-checked finite bridge
  (`FiniteBridge.lean`);
* `alphaBase` — R02's `Spider.Pack.AlphaBase` (A2, A3, A4), with no hypothesis;
* `graceful810_complete` — R02's `Spider.Pack.fromAlpha` applied to `alphaBase`.
-/
namespace AlphaSupply

/-- **A4**, unconditionally. -/
theorem a4 : A4 := R10.a4_of_bridge FB.finiteBridge

/-- The three supply obligations in this project's own form. -/
theorem alphaBase' : AlphaBase := ⟨a2, a3, a4⟩

/-- **R02's `AlphaBase`, unconditionally.** -/
theorem alphaBase : Spider.Pack.AlphaBase := alphaBase_of_A4 a4

end AlphaSupply

open AlphaSupply in
/-- **Every spider with 8, 9 or 10 arms of positive integer length is graceful.** -/
theorem graceful810_complete (L : Spider.Arms)
    (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L :=
  Spider.Pack.fromAlpha alphaBase L n p

theorem graceful8_complete (L : Spider.Arms) (n : L.length = 8) (p : Spider.Pos L) :
    Spider.Graceful L := graceful810_complete L (Or.inl n) p

theorem graceful9_complete (L : Spider.Arms) (n : L.length = 9) (p : Spider.Pos L) :
    Spider.Graceful L := graceful810_complete L (Or.inr (Or.inl n)) p

theorem graceful10_complete (L : Spider.Arms) (n : L.length = 10) (p : Spider.Pos L) :
    Spider.Graceful L := graceful810_complete L (Or.inr (Or.inr n)) p
