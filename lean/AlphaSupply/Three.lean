import AlphaSupply.Three.Small
import Ariadne.AInfinity.Main
import Mathlib.Tactic.IntervalCases

/-!
# A3: three-arm hub-zero α-labelings

For `c ≥ 7` this is the already formalized A∞ theorem
`Ariadne.AInfinity.ainf` (all `1 ≤ a ≤ b ≤ c`, `7 ≤ c`).  For `c ≤ 6` the
24 non-exceptional sorted triples with `a ≥ 2` are kernel-checked
certificates (`AlphaSupply.Three.Small`); the remaining 11 triples are exactly
the R02 exceptions.
-/
namespace AlphaSupply
open Ariadne

theorem a3_small {a b c : ℕ} (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hc : c ≤ 6)
    (hex : ¬ exceptional3 a b c) : Alpha ![a, b, c] := by
  have hb : b ≤ 6 := by omega
  have ha6 : a ≤ 6 := by omega
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    first
    | exact a3_2_2_5_alpha
    | exact a3_2_3_4_alpha
    | exact a3_2_3_5_alpha
    | exact a3_2_3_6_alpha
    | exact a3_2_4_5_alpha
    | exact a3_2_4_6_alpha
    | exact a3_2_5_5_alpha
    | exact a3_2_5_6_alpha
    | exact a3_2_6_6_alpha
    | exact a3_3_3_4_alpha
    | exact a3_3_3_5_alpha
    | exact a3_3_3_6_alpha
    | exact a3_3_4_5_alpha
    | exact a3_3_4_6_alpha
    | exact a3_3_5_5_alpha
    | exact a3_3_5_6_alpha
    | exact a3_3_6_6_alpha
    | exact a3_4_5_5_alpha
    | exact a3_4_5_6_alpha
    | exact a3_4_6_6_alpha
    | exact a3_5_5_5_alpha
    | exact a3_5_5_6_alpha
    | exact a3_5_6_6_alpha
    | exact a3_6_6_6_alpha
    | exact absurd (by decide) hex
    | omega

/-- **A3.** -/
theorem a3 : A3 := by
  intro a b c ha hab hbc hex
  by_cases hc : 7 ≤ c
  · exact Ariadne.AInfinity.ainf a b c (by omega) hab hbc hc
  · exact a3_small ha hab hbc (by omega) hex

end AlphaSupply
