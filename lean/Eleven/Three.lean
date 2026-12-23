import Eleven.RowSpec
import Cfour
import Offset

/- Three ordered additions to an arbitrary supplied base. No hypothesis on the
   number of arms in the base. The same entering-difference order [2,0,1]
   works throughout, using three row orders and at most two unit prefixes. -/
namespace Spider.Pack.Three
open RowSpec
set_option maxHeartbeats 1800000
set_option maxRecDepth 5000

/-- The first two rows receive prefixes of ranks 1 and 0. -/
def both (s o x y z : Int) : Prop :=
  Band.ok (x-1) (z-s-o-2) ∧ Band.ok (y-1) (s+o-(x-1)/2) ∧
  Two.Last z (y-1+z-s-1-(x-1)/2-y/2)

/-- Only the middle row receives a prefix. -/
def middle (s o x y z : Int) : Prop :=
  Band.ok x (y-s-1) ∧ Band.ok (z-1) (s+o-(x+1)/2) ∧
  Two.Last y (z-1+y-s-1-(x+1)/2-z/2)

theorem choose (s o x y z : Int)
    (h : 1 ≤ s ∧ 0 ≤ o ∧ s < x ∧ x ≤ y ∧ y ≤ z ∧ y ≤ 2*s ∧ z ≤ 2*y ∧ 4*o+2 ≤ x) :
    Band.J s x y z ∨ both s o x y z ∨ Band.J s y z x ∨
    Bridge.fixedFirst s o y z x ∨ middle s o x y z := by
  by_cases f : z = 4*(s-y/2)+1
  · by_cases a : Band.J s x y z
    · exact .inl a
    by_cases b : both s o x y z
    · exact .inr (.inl b)
    right; right; right; right
    unfold Band.J both middle Band.ok Two.Last at *
    omega
  right; right
  by_cases e : y = 4*(x-s-1)+1
  · right; left
    simp [Bridge.fixedFirst,Bridge.alt,Bridge.last]
    omega
  left
  unfold Band.J Band.ok
  omega
#print axioms choose

private def plan (A : Arms) (rows : List (Int × Int × Nat × Option Nat)) : List RowSpec :=
  let ws := rows.map Prod.fst
  rows.map fun (w,d,i,p) =>
    ⟨w, d, total (ws.drop i), p.map fun j => total A + ((1+j:Nat):Int) + total ws⟩

local macro "usePlan" A:ident h:ident q:ident spec:term : tactic =>
  `(tactic| (
    let table : List (Int × Int × Nat × Option Nat) := $spec
    let rs := plan $A table
    have hn : 0 ≤ total $A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := $h; omega
    simp [both,middle,Band.ok,Two.Last,odds] at $q:ident
    suffices aux : HZ ($A ++ rs.map RowSpec.size) by
      simpa [rs,table,plan,RowSpec.size,pre] using aux
    apply RowSpec.finishAll allPaths rs $h
    · simp [rs,table,plan,total,RowSpec.fits]
      omega
    · simp [rs,table,plan,guards,Guard,RowSpec.gap,first,total,K,Rank.D]
      omega
    · simp [rs,table,plan,depths,RowSpec.gap,total] <;> shuffle
    · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)))

/-- Attach the three arms in the stated order. The resulting labeling has hub zero. -/
theorem attach {A : Arms} (h : Alpha A) {x y z : Int}
    (hs : 1 ≤ cut A) (ho : 0 ≤ odds A)
    (ord : cut A < x ∧ x ≤ y ∧ y ≤ z)
    (caps : y ≤ 2*cut A ∧ z ≤ 2*y) (large : 4*odds A+2 ≤ x) :
    HZ (A ++ [x,y,z]) := by
  have hx : 2 ≤ x := by omega
  have hy : 2 ≤ y := by omega
  have hz : 2 ≤ z := by omega
  rcases choose (cut A) (odds A) x y z (by omega) with q|q|q|q|q
  · exact jRow allPaths h x y z (by omega) (by omega) (by omega) q
  · usePlan A h q [(x-1,-1,2,some 1), (y-1,1,0,some 0), (z,0,1,none)]
  · exact (jRow allPaths h y z x (by omega) (by omega) (by omega) q).perm
      (List.Perm.append_left A (by shuffle))
  · exact (prefRow allPaths h y z x hy (by omega) (by omega) q).perm
      (List.Perm.append_left A (by shuffle))
  · suffices hz : HZ (A ++ [x,z,y]) from
      hz.perm (List.Perm.append_left A (by shuffle))
    usePlan A h q [(x,1,2,none), (z-1,1,0,some 0), (y,0,1,none)]

#print axioms attach
end Spider.Pack.Three
