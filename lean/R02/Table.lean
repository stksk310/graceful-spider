import BaseAlpha
namespace Spider.Pack
open Cover E Test
def skip3 (x y z : Int) := either (avoids (v 0) x) (either (avoids (v 1) y) (avoids (v 2) z))
def checks3 (r : Int × Int × Int) : List Test :=
 let (i,j,l) := r
 [skip3 i j l,skip3 i l j,skip3 j i l,skip3 j l i,skip3 l i j,skip3 l j i]
theorem notExc {y : X} (h : (alpha 0 3).holds y) (a b c : Int)
 (g : skip3 (y 0) (y 1) (y 2) ∈ checks3 (a,b,c)) : ¬ Nine.exceptional a b c := by
 intro e
 have m : (a,b,c) ∈ exc := by
   simp [exc]
   unfold Nine.exceptional at e
   rcases e with ⟨rfl,rfl,e⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,e⟩
   all_goals try (rcases e with rfl|rfl|rfl|rfl)
   all_goals try (rcases e with rfl|rfl|rfl)
   all_goals decide
 change (allT (exc.map fun r => allT (checks3 r))).holds y at h
 have t := everyTest (everyTest h _ (List.mem_map_of_mem (f:=fun r => allT (checks3 r)) m)) _ g
 simp [skip3,avoids,ltT,Test.holds,E.val] at t
 omega

theorem tableBase (u : AlphaBase) {y : X} (p : Short 3 [y 0,y 1,y 2])
 (h : (alpha 0 3).holds y) : Alpha [y 0,y 1,y 2] := by
 have r := p.2
 simp at r
 have choose (i j k : Int) (a : 2≤i) (b : i≤j) (c : j≤k)
     (g : skip3 (y 0) (y 1) (y 2) ∈ checks3 (i,j,k))
     (s : [i,j,k].Perm [y 0,y 1,y 2]) : Alpha [y 0,y 1,y 2] :=
   alphaPerm (u.three i j k a b c (notExc h _ _ _ g)) s
 rcases (show (y 0≤y 1 ∧ y 1≤y 2) ∨ (y 0≤y 2 ∧ y 2≤y 1) ∨ (y 1≤y 0 ∧ y 0≤y 2) ∨
      (y 1≤y 2 ∧ y 2≤y 0) ∨ (y 2≤y 0 ∧ y 0≤y 1) ∨ (y 2≤y 1 ∧ y 1≤y 0) by omega)
    with ⟨b,c⟩|⟨b,c⟩|⟨b,c⟩|⟨b,c⟩|⟨b,c⟩|⟨b,c⟩
 all_goals exact choose _ _ _ (by omega) b c (by simp [checks3]) (by first | exact .refl _ | shuffle)

theorem shells (u : AlphaBase) {A} (h : Shell A) : Alpha A := by
 cases h with
 | one g => exact single _ g
 | two a b e => exact u.two _ _ a b e
 | three a b c e => exact u.three _ _ _ a b c e
 | four a b c d => exact fourShell u _ _ _ _ a b c d
 | table p h => exact tableBase u p h
#print axioms shells
end Spider.Pack
