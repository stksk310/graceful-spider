import Scale
import Verified
namespace Spider.Pack
open Cover
set_option maxHeartbeats 0
set_option maxRecDepth 5000
def FourRows := ∀ a b c d : Int, 1≤a → 1≤b → 1≤c → 1≤d → Labeled [a,b,c,d]
theorem middle {L B} (x : Int) (h : Lift L B 0) : ∃ t, Lift (x/2 :: L) (x :: B) t := by
 by_cases e : 2*(x/2)=x
 · exact ⟨0,by simpa only [e] using Lift.cons (x/2) h⟩
 · have g : 2*(x/2)+1=x := by omega
   exact ⟨1,by simpa only [g] using Lift.bump (x/2) h⟩
theorem before {L B} (x : Int) (e : 2*(x/2)=x) (h : ∃ t, Lift L B t) :
 ∃ t, Lift (x/2 :: L) (x :: B) t := by
 obtain ⟨t,r⟩ := h
 exact ⟨t,by simpa only [e] using Lift.cons (x/2) r⟩
theorem afterE {L B} (x : Int) (e : 2*(x/2)=x) (h : Lift L B 0) :
 Lift (x/2 :: L) (x :: B) 0 := by simpa only [e] using Lift.cons (x/2) h

theorem half6 (four : FourRows) {s y} (h : Short 6 (block s 6 y))
 (g : (doubleT s 6).holds y) : HZ (block s 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (s+i) ∧ y (s+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 := b 0 (by decide)
 have b1 := b 1 (by decide)
 have b2 := b 2 (by decide)
 have b3 := b 3 (by decide)
 have b4 := b 4 (by decide)
 have b5 := b 5 (by decide)
 have low : (y (s+0)) ≤ 3 ∧ (y (s+1)) ≤ 3 ∧ (0:Int)≤0 := g.1
 have parent : Labeled [(y (s+0))/2,(y (s+1))/2,(y (s+2))/2,(y (s+3))/2,(y (s+4))/2,(y (s+5))/2] := by
   rw [show (y (s+0))/2=1 by omega];apply Labeled.unit
   rw [show (y (s+1))/2=1 by omega];apply Labeled.unit
   exact four _ _ _ _ (by omega) (by omega) (by omega) (by omega)
 have e : (((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ (0:Int)≤0) ∨ (1:Int)≤0 := g.2
 have r : ∃ t, Lift [(y (s+0))/2,(y (s+1))/2,(y (s+2))/2,(y (s+3))/2,(y (s+4))/2,(y (s+5))/2] [(y (s+0)),(y (s+1)),(y (s+2)),(y (s+3)),(y (s+4)),(y (s+5))] t := by
   rcases e with e|e|e|e|e|e|e
   · apply middle (y (s+0))
     apply afterE (y (s+1)) (by omega)
     apply afterE (y (s+2)) (by omega)
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply middle (y (s+1))
     apply afterE (y (s+2)) (by omega)
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply middle (y (s+2))
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply middle (y (s+3))
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply before (y (s+3)) (by omega)
     apply middle (y (s+4))
     apply afterE (y (s+5)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply before (y (s+3)) (by omega)
     apply before (y (s+4)) (by omega)
     apply middle (y (s+5))
     exact .nil
   · omega
 obtain ⟨_,r⟩ := r
 exact double parent r
theorem half7 (four : FourRows) {s y} (h : Short 7 (block s 7 y))
 (g : (doubleT s 7).holds y) : HZ (block s 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (s+i) ∧ y (s+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 := b 0 (by decide)
 have b1 := b 1 (by decide)
 have b2 := b 2 (by decide)
 have b3 := b 3 (by decide)
 have b4 := b 4 (by decide)
 have b5 := b 5 (by decide)
 have b6 := b 6 (by decide)
 have low : (y (s+0)) ≤ 3 ∧ (y (s+1)) ≤ 3 ∧ (y (s+2)) ≤ 3 ∧ (0:Int)≤0 := g.1
 have parent : Labeled [(y (s+0))/2,(y (s+1))/2,(y (s+2))/2,(y (s+3))/2,(y (s+4))/2,(y (s+5))/2,(y (s+6))/2] := by
   rw [show (y (s+0))/2=1 by omega];apply Labeled.unit
   rw [show (y (s+1))/2=1 by omega];apply Labeled.unit
   rw [show (y (s+2))/2=1 by omega];apply Labeled.unit
   exact four _ _ _ _ (by omega) (by omega) (by omega) (by omega)
 have e : (((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+6)) ≤ (y (s+6))/2+(y (s+6))/2 ∧ (y (s+6))/2+(y (s+6))/2 ≤ (y (s+6))) ∧ (0:Int)≤0) ∨
   (((y (s+0)) ≤ (y (s+0))/2+(y (s+0))/2 ∧ (y (s+0))/2+(y (s+0))/2 ≤ (y (s+0))) ∧ ((y (s+1)) ≤ (y (s+1))/2+(y (s+1))/2 ∧ (y (s+1))/2+(y (s+1))/2 ≤ (y (s+1))) ∧ ((y (s+2)) ≤ (y (s+2))/2+(y (s+2))/2 ∧ (y (s+2))/2+(y (s+2))/2 ≤ (y (s+2))) ∧ ((y (s+3)) ≤ (y (s+3))/2+(y (s+3))/2 ∧ (y (s+3))/2+(y (s+3))/2 ≤ (y (s+3))) ∧ ((y (s+4)) ≤ (y (s+4))/2+(y (s+4))/2 ∧ (y (s+4))/2+(y (s+4))/2 ≤ (y (s+4))) ∧ ((y (s+5)) ≤ (y (s+5))/2+(y (s+5))/2 ∧ (y (s+5))/2+(y (s+5))/2 ≤ (y (s+5))) ∧ (0:Int)≤0) ∨ (1:Int)≤0 := g.2
 have r : ∃ t, Lift [(y (s+0))/2,(y (s+1))/2,(y (s+2))/2,(y (s+3))/2,(y (s+4))/2,(y (s+5))/2,(y (s+6))/2] [(y (s+0)),(y (s+1)),(y (s+2)),(y (s+3)),(y (s+4)),(y (s+5)),(y (s+6))] t := by
   rcases e with e|e|e|e|e|e|e|e
   · apply middle (y (s+0))
     apply afterE (y (s+1)) (by omega)
     apply afterE (y (s+2)) (by omega)
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply middle (y (s+1))
     apply afterE (y (s+2)) (by omega)
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply middle (y (s+2))
     apply afterE (y (s+3)) (by omega)
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply middle (y (s+3))
     apply afterE (y (s+4)) (by omega)
     apply afterE (y (s+5)) (by omega)
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply before (y (s+3)) (by omega)
     apply middle (y (s+4))
     apply afterE (y (s+5)) (by omega)
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply before (y (s+3)) (by omega)
     apply before (y (s+4)) (by omega)
     apply middle (y (s+5))
     apply afterE (y (s+6)) (by omega)
     exact .nil
   · apply before (y (s+0)) (by omega)
     apply before (y (s+1)) (by omega)
     apply before (y (s+2)) (by omega)
     apply before (y (s+3)) (by omega)
     apply before (y (s+4)) (by omega)
     apply before (y (s+5)) (by omega)
     apply middle (y (s+6))
     exact .nil
   · omega
 obtain ⟨_,r⟩ := r
 exact double parent r
structure Inputs : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : FourRows
 extend : ∀ {A T}, Alpha A → Pos T → Tail (cut A) (odds A) T → HZ (A++T)
def resolve (u : Inputs) : Verified.Remaining where
 shell := u.shell
 four := fun a b c d ha hb hc hd => (u.four a b c d ha hb hc hd).hz
 extend := u.extend
 doubling := by
   intro s n y hn h g
   rcases hn with rfl|rfl
   · exact half6 u.four h g
   · exact half7 u.four h g
theorem fromThree (u : Inputs) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := Verified.fromRemaining (resolve u) L n p
#print axioms fromThree
end Spider.Pack
