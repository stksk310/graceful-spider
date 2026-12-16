import Schedule
namespace Spider
open Cover
set_option maxRecDepth 8000
set_option maxHeartbeats 0
def q1 : Schedule := ⟨[3,0,2,1],[1,-1,1,0],[none,none,none,none]⟩
def q2 : Schedule := ⟨[2,0,1],[1,-1,0],[none,none,none]⟩
def q3 : Schedule := ⟨[3,0,1,2],[1,-1,-1,0],[none,none,none,none]⟩
def q4 : Schedule := ⟨[2,1,0],[1,1,0],[none,none,some 0]⟩
def q5 : Schedule := ⟨[4,0,1,3,2],[1,1,-1,-1,0],[none,some 1,none,some 0,none]⟩
def q6 : Schedule := ⟨[4,0,1,2,3],[-1,-1,-1,-1,0],[some 0,none,none,none,none]⟩
def q7 : Schedule := ⟨[3,1,2,0],[-1,-1,-1,0],[some 2,some 3,some 1,some 0]⟩
def q8 : Schedule := ⟨[1,2,0],[-1,1,0],[some 1,none,some 0]⟩
def q9 : Schedule := ⟨[3,2,0,1],[-1,-1,-1,0],[some 0,some 1,none,none]⟩
def q10 : Schedule := ⟨[4,0,1,2,3],[1,-1,1,-1,0],[none,none,some 0,none,none]⟩
def q11 : Schedule := ⟨[2,1,0],[-1,-1,0],[some 1,some 0,some 2]⟩
def q12 : Schedule := ⟨[4,0,1,3,2],[-1,-1,1,-1,0],[some 0,none,some 2,some 1,none]⟩
def q13 : Schedule := ⟨[4,0,1,3,2],[1,-1,-1,-1,0],[none,none,none,some 0,some 1]⟩
def q14 : Schedule := ⟨[4,0,1,2,3],[-1,-1,-1,-1,0],[some 0,none,none,none,some 1]⟩
def q15 : Schedule := ⟨[3,2,0,1],[1,1,-1,0],[none,none,none,none]⟩
def q16 : Schedule := ⟨[3,2,1,0],[-1,-1,-1,0],[some 0,some 1,some 3,some 2]⟩
def q17 : Schedule := ⟨[0,2,3,1],[1,-1,-1,0],[some 1,some 3,some 0,some 2]⟩
def q18 : Schedule := ⟨[2,1,0],[-1,-1,0],[some 0,some 2,some 1]⟩
def q19 : Schedule := ⟨[4,0,1,2,3],[1,1,-1,1,0],[none,some 0,none,some 1,none]⟩
def q20 : Schedule := ⟨[4,3,0,2,1],[1,1,-1,1,0],[none,none,none,none,none]⟩
def q21 : Schedule := ⟨[3,2,0,1],[1,1,1,0],[none,none,some 0,none]⟩
def q22 : Schedule := ⟨[4,3,0,1,2],[-1,-1,-1,-1,0],[some 0,some 1,none,none,none]⟩
theorem decode6 (y : X) (f : Nat) (h : (rules6P f).holds y) : Ready 0 6 y := by
 unfold rules6P at h
 split at h
 · exact .schedule q1 (by decide +kernel) h
 · exact .schedule q2 (by decide +kernel) h
 · exact .schedule q3 (by decide +kernel) h
 · exact .schedule q4 (by decide +kernel) h
 · exact .schedule q5 (by decide +kernel) h
 · exact .schedule q6 (by decide +kernel) h
 · exact .schedule q7 (by decide +kernel) h
 · exact .schedule q8 (by decide +kernel) h
 · exact .schedule q9 (by decide +kernel) h
 · exact .schedule q10 (by decide +kernel) h
 · exact .schedule q11 (by decide +kernel) h
 · exact .schedule q12 (by decide +kernel) h
 · exact .schedule q13 (by decide +kernel) h
 · exact .schedule q14 (by decide +kernel) h
 · exact .schedule q15 (by decide +kernel) h
 · exact .schedule q16 (by decide +kernel) h
 · exact .schedule q17 (by decide +kernel) h
 · exact .schedule q18 (by decide +kernel) h
 · exact .schedule q19 (by decide +kernel) h
 · exact .constant h
 · exact .even h
 · exact .packetT 1 (by decide) (by decide) h
 · exact .packetT 2 (by decide) (by decide) h
 · exact .packetT 3 (by decide) (by decide) h
 · exact False.elim ((by decide : ¬ (1:Int) ≤ 0) h)
theorem decode7 (y : X) (f : Nat) (hne : f ≠ 36) (h : (rules10P f).holds y) : Ready 3 7 y := by
 unfold rules10P at h
 rw [if_neg (by simpa using hne)] at h
 rw [Test.holds] at h
 replace h := h.2
 split at h
 · exact .schedule q1 (by decide +kernel) h
 · exact .schedule q5 (by decide +kernel) h
 · exact .schedule q9 (by decide +kernel) h
 · exact .schedule q16 (by decide +kernel) h
 · exact .schedule q20 (by decide +kernel) h
 · exact .schedule q21 (by decide +kernel) h
 · exact .schedule q22 (by decide +kernel) h
 · exact .constant h
 · exact .even h
 · exact .narrow rfl h
 · exact .packetT 1 (by decide) (by decide) h
 · exact .packetT 2 (by decide) (by decide) h
 · exact .packetT 3 (by decide) (by decide) h
 · exact False.elim ((by decide : ¬ (1:Int) ≤ 0) h)
#print axioms decode6
#print axioms decode7
end Spider
