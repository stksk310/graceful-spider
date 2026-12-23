import Eleven.RowSpec
import AlphaSupply.Complete

/- The 52 remaining cores, with two schedules and no external arithmetic oracle. -/
namespace Spider.Pack.Tiny
open RowSpec
set_option maxHeartbeats 5000000
set_option maxRecDepth 8000

def shape (a b c d : Int) : Prop :=
  (a,b,c,d) = (4,4,4,10) ∨ (a,b,c,d) = (4,4,6,8) ∨
  (a,b,c,d) = (4,6,6,6) ∨ (a,b,c,d) = (5,6,6,6) ∨
  (a,b,c,d) = (6,6,6,6) ∨ (a,b,c,d) = (6,6,6,7) ∨
  (a,b,c,d) = (6,6,6,8) ∨ (a,b,c,d) = (6,6,7,7)

private def leftRows (n h d i : Int) : List RowSpec :=
  let q := h-1+(d+i)
  [⟨h-1,-1,i,some (n+q+1)⟩, ⟨d,1,d+i,none⟩, ⟨i,0,q,none⟩]

private def rightRows (h c a b g : Int) : List RowSpec :=
  [⟨h,1,g,none⟩, ⟨c,1,b+g,none⟩, ⟨a,-1,h+(c+(a+(b+g))),none⟩,
   ⟨b,1,a+(b+g),none⟩, ⟨g,0,c+(a+(b+g)),none⟩]

private theorem cover {a b c d g h i : Int} (s : shape a b c d)
    (h0 : 21 ≤ g) (h1 : g ≤ h) (h2 : h ≤ i) (h3 : i ≤ cut [a,b,c,d,g]) :
    guards (cut [a,b,c,g]+1) (leftRows (total [a,b,c,g]) h d i) ∨
    guards (cut [d,i]+1) (rightRows h c a b g) := by
  simp only [shape,Prod.mk.injEq] at s
  rcases s with s|s|s|s|s|s|s|s
  all_goals
    obtain ⟨rfl,rfl,rfl,rfl⟩ := s
    simp [cut] at h3
    simp [leftRows,rightRows,guards,cut,Guard,RowSpec.gap,first,total,K,Rank.D]
    first
    | omega
    | have gg : g = 21 ∨ g = 22 ∨ g = 23 ∨ g = 24 ∨ g = 25 ∨ g = 26 := by omega
      rcases gg with rfl|rfl|rfl|rfl|rfl|rfl <;> omega

/-- The extra hypotheses only recognize the input. HZ is the full labeling assertion. -/
theorem seven {a b c d g h i : Int} (s : shape a b c d)
    (h0 : 21 ≤ g) (h1 : g ≤ h) (h2 : h ≤ i) (h3 : i ≤ cut [a,b,c,d,g]) :
    HZ [a,b,c,d,g,h,i] := by
  have u : 4 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ 10 := by
    simp only [shape,Prod.mk.injEq] at s
    omega
  rcases cover s h0 h1 h2 h3 with hl|hr
  · have hA := AlphaSupply.alphaBase.four a b c g (by omega) u.2.1 u.2.2.1 (by omega) (by omega)
    have z := finishAll allPaths (leftRows (total [a,b,c,g]) h d i) hA
      (by simp [leftRows,RowSpec.fits,total]; omega) hl
      (by simp [leftRows,depths,RowSpec.gap,total]; shuffle)
      (by simp [leftRows,RowSpec.pre,RowSpec.gap,I,total])
    simp [leftRows,RowSpec.size,RowSpec.pre] at z
    exact z.perm (by shuffle)
  · have hA := AlphaSupply.alphaBase.two d i (by omega) (by omega) (by omega)
    have z := finishAll allPaths (rightRows h c a b g) hA
      (by simp [rightRows,RowSpec.fits]; omega) hr
      (by simp [rightRows,depths,RowSpec.gap,total]; shuffle)
      (by exact .refl [])
    simp [rightRows,RowSpec.size,RowSpec.pre] at z
    exact z.perm (by shuffle)

#print axioms seven
end Spider.Pack.Tiny
