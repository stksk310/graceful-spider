import Nest
namespace Spider.Pack
set_option maxHeartbeats 0
def cb (k p : Int) : Bag → Bool
 | [] => true
 | x::xs => decide ((p ≤ k-1 ∧ k-1 < x) ∨ (x ≤ k-1 ∧ k-1 < p)) && cb k x xs
theorem sound {w p k : Int} (l : Bag)
 (h : ((p::l).isPerm (I 0 w) && (walk p l).isPerm (I 1 (w-1)) &&
   (decide (k<0) || cb k p l)) = true) : Path w p k := by
 simp only [Bool.and_eq_true,List.isPerm_iff,Bool.or_eq_true,decide_eq_true_eq] at h
 refine ⟨l,h.1.1,h.1.2,h.2.imp_right ?_⟩
 clear h
 induction l generalizing p with
 | nil => exact fun _ => trivial
 | cons x xs ih =>
   simp only [cb,Bool.and_eq_true,decide_eq_true_eq]
   exact fun t => ⟨t.1,ih t.2⟩
theorem alternating {w p : Int} (hw : 1 ≤ w ∧ w ≤ 12) (hp : Rank.D w p) : Path w p ((w+1)/2) ∧ Path w (w-1-p) (w/2) := by
 unfold Rank.D at hp
 rcases (show w=1 ∨ w=2 ∨ w=3 ∨ w=4 ∨ w=5 ∨ w=6 ∨ w=7 ∨ w=8 ∨ w=9 ∨ w=10 ∨ w=11 ∨ w=12 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
 · rcases (show p=0 by omega) with rfl
   · exact ⟨sound [] (by decide +kernel),sound [] (by decide +kernel)⟩
 · rcases (show p=0 by omega) with rfl
   · exact ⟨sound [1] (by decide +kernel),sound [0] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 by omega) with rfl|rfl
   · exact ⟨sound [2, 1] (by decide +kernel),sound [0, 1] (by decide +kernel)⟩
   · exact ⟨sound [2, 0] (by decide +kernel),sound [0, 2] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 by omega) with rfl|rfl
   · exact ⟨sound [3, 1, 2] (by decide +kernel),sound [0, 2, 1] (by decide +kernel)⟩
   · exact ⟨sound [2, 0, 3] (by decide +kernel),sound [1, 3, 0] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=2 by omega) with rfl|rfl
   · exact ⟨sound [4, 1, 3, 2] (by decide +kernel),sound [0, 3, 1, 2] (by decide +kernel)⟩
   · exact ⟨sound [3, 1, 4, 0] (by decide +kernel),sound [1, 3, 0, 4] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 by omega) with rfl|rfl|rfl
   · exact ⟨sound [5, 1, 4, 2, 3] (by decide +kernel),sound [0, 4, 1, 3, 2] (by decide +kernel)⟩
   · exact ⟨sound [5, 0, 3, 2, 4] (by decide +kernel),sound [0, 5, 2, 3, 1] (by decide +kernel)⟩
   · exact ⟨sound [3, 1, 4, 0, 5] (by decide +kernel),sound [2, 4, 1, 5, 0] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 by omega) with rfl|rfl|rfl|rfl
   · exact ⟨sound [6, 1, 5, 2, 4, 3] (by decide +kernel),sound [0, 5, 1, 4, 2, 3] (by decide +kernel)⟩
   · exact ⟨sound [6, 0, 4, 3, 5, 2] (by decide +kernel),sound [0, 6, 2, 3, 1, 4] (by decide +kernel)⟩
   · exact ⟨sound [6, 0, 5, 3, 4, 1] (by decide +kernel),sound [0, 6, 1, 3, 2, 5] (by decide +kernel)⟩
   · exact ⟨sound [4, 2, 5, 1, 6, 0] (by decide +kernel),sound [2, 4, 1, 5, 0, 6] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 by omega) with rfl|rfl|rfl|rfl
   · exact ⟨sound [7, 1, 6, 2, 5, 3, 4] (by decide +kernel),sound [0, 6, 1, 5, 2, 4, 3] (by decide +kernel)⟩
   · exact ⟨sound [6, 0, 7, 3, 4, 2, 5] (by decide +kernel),sound [1, 7, 0, 4, 3, 5, 2] (by decide +kernel)⟩
   · exact ⟨sound [5, 3, 4, 0, 7, 1, 6] (by decide +kernel),sound [2, 4, 3, 7, 0, 6, 1] (by decide +kernel)⟩
   · exact ⟨sound [4, 2, 5, 1, 6, 0, 7] (by decide +kernel),sound [3, 5, 2, 6, 1, 7, 0] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=3 ∨ p=4 by omega) with rfl|rfl|rfl|rfl
   · exact ⟨sound [8, 1, 7, 2, 6, 3, 5, 4] (by decide +kernel),sound [0, 7, 1, 6, 2, 5, 3, 4] (by decide +kernel)⟩
   · exact ⟨sound [8, 0, 6, 2, 7, 4, 5, 3] (by decide +kernel),sound [0, 8, 2, 6, 1, 4, 3, 5] (by decide +kernel)⟩
   · exact ⟨sound [7, 0, 8, 2, 5, 4, 6, 1] (by decide +kernel),sound [1, 8, 0, 6, 3, 4, 2, 7] (by decide +kernel)⟩
   · exact ⟨sound [5, 3, 6, 2, 7, 1, 8, 0] (by decide +kernel),sound [3, 5, 2, 6, 1, 7, 0, 8] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 by omega) with rfl|rfl|rfl|rfl|rfl
   · exact ⟨sound [9, 1, 8, 2, 7, 3, 6, 4, 5] (by decide +kernel),sound [0, 8, 1, 7, 2, 6, 3, 5, 4] (by decide +kernel)⟩
   · exact ⟨sound [9, 0, 7, 2, 8, 4, 5, 3, 6] (by decide +kernel),sound [0, 9, 2, 7, 1, 5, 4, 6, 3] (by decide +kernel)⟩
   · exact ⟨sound [9, 0, 8, 3, 6, 4, 5, 1, 7] (by decide +kernel),sound [0, 9, 1, 6, 3, 5, 4, 8, 2] (by decide +kernel)⟩
   · exact ⟨sound [7, 0, 9, 1, 6, 4, 5, 2, 8] (by decide +kernel),sound [2, 9, 0, 8, 3, 5, 4, 7, 1] (by decide +kernel)⟩
   · exact ⟨sound [5, 3, 6, 2, 7, 1, 8, 0, 9] (by decide +kernel),sound [4, 6, 3, 7, 2, 8, 1, 9, 0] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
   · exact ⟨sound [10, 1, 9, 2, 8, 3, 7, 4, 6, 5] (by decide +kernel),sound [0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by decide +kernel)⟩
   · exact ⟨sound [10, 0, 8, 3, 9, 2, 6, 5, 7, 4] (by decide +kernel),sound [0, 10, 2, 7, 1, 8, 4, 5, 3, 6] (by decide +kernel)⟩
   · exact ⟨sound [10, 0, 9, 4, 8, 1, 7, 5, 6, 3] (by decide +kernel),sound [0, 10, 1, 6, 2, 9, 3, 5, 4, 7] (by decide +kernel)⟩
   · exact ⟨sound [10, 0, 9, 1, 6, 5, 7, 4, 8, 2] (by decide +kernel),sound [0, 10, 1, 9, 4, 5, 3, 6, 2, 8] (by decide +kernel)⟩
   · exact ⟨sound [8, 2, 7, 5, 6, 3, 10, 0, 9, 1] (by decide +kernel),sound [2, 8, 3, 5, 4, 7, 0, 10, 1, 9] (by decide +kernel)⟩
   · exact ⟨sound [6, 4, 7, 3, 8, 2, 9, 1, 10, 0] (by decide +kernel),sound [4, 6, 3, 7, 2, 8, 1, 9, 0, 10] (by decide +kernel)⟩
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
   · exact ⟨sound [11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by decide +kernel),sound [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5] (by decide +kernel)⟩
   · exact ⟨sound [11, 0, 9, 2, 10, 4, 8, 3, 6, 5, 7] (by decide +kernel),sound [0, 11, 2, 9, 1, 7, 3, 8, 5, 6, 4] (by decide +kernel)⟩
   · exact ⟨sound [11, 0, 10, 3, 9, 1, 6, 5, 7, 4, 8] (by decide +kernel),sound [0, 11, 1, 8, 2, 10, 5, 6, 4, 7, 3] (by decide +kernel)⟩
   · exact ⟨sound [11, 0, 10, 1, 8, 2, 7, 4, 6, 5, 9] (by decide +kernel),sound [0, 11, 1, 10, 3, 9, 4, 7, 5, 6, 2] (by decide +kernel)⟩
   · exact ⟨sound [8, 1, 11, 0, 9, 3, 6, 5, 7, 2, 10] (by decide +kernel),sound [3, 10, 0, 11, 2, 8, 5, 6, 4, 9, 1] (by decide +kernel)⟩
   · exact ⟨sound [6, 4, 7, 3, 8, 2, 9, 1, 10, 0, 11] (by decide +kernel),sound [5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by decide +kernel)⟩
theorem terminal {w p : Int} (hw : 1 ≤ w ∧ w ≤ 12) (hp : 0 ≤ p ∧ p < w) : Path w p (-1) := by
 rcases (show w=1 ∨ w=2 ∨ w=3 ∨ w=4 ∨ w=5 ∨ w=6 ∨ w=7 ∨ w=8 ∨ w=9 ∨ w=10 ∨ w=11 ∨ w=12 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
 · rcases (show p=0 by omega) with rfl
   · exact sound [] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 by omega) with rfl|rfl
   · exact sound [1] (by decide +kernel)
   · exact sound [0] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 by omega) with rfl|rfl|rfl
   · exact sound [2, 1] (by decide +kernel)
   · exact sound [0, 2] (by decide +kernel)
   · exact sound [0, 1] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 by omega) with rfl|rfl|rfl|rfl
   · exact sound [3, 1, 2] (by decide +kernel)
   · exact sound [2, 0, 3] (by decide +kernel)
   · exact sound [1, 3, 0] (by decide +kernel)
   · exact sound [0, 2, 1] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 by omega) with rfl|rfl|rfl|rfl|rfl
   · exact sound [4, 1, 3, 2] (by decide +kernel)
   · exact sound [4, 0, 2, 3] (by decide +kernel)
   · exact sound [1, 3, 0, 4] (by decide +kernel)
   · exact sound [0, 4, 2, 1] (by decide +kernel)
   · exact sound [0, 3, 1, 2] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [5, 1, 4, 2, 3] (by decide +kernel)
   · exact sound [5, 0, 3, 2, 4] (by decide +kernel)
   · exact sound [5, 0, 4, 3, 1] (by decide +kernel)
   · exact sound [0, 5, 1, 2, 4] (by decide +kernel)
   · exact sound [0, 5, 2, 1, 3] (by decide +kernel)
   · exact sound [0, 4, 1, 3, 2] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [6, 1, 5, 2, 4, 3] (by decide +kernel)
   · exact sound [6, 0, 4, 3, 5, 2] (by decide +kernel)
   · exact sound [6, 0, 5, 3, 4, 1] (by decide +kernel)
   · exact sound [0, 6, 1, 5, 4, 2] (by decide +kernel)
   · exact sound [0, 6, 1, 3, 2, 5] (by decide +kernel)
   · exact sound [0, 6, 2, 3, 1, 4] (by decide +kernel)
   · exact sound [0, 5, 1, 4, 2, 3] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 ∨ p=7 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [7, 1, 6, 2, 5, 3, 4] (by decide +kernel)
   · exact sound [7, 0, 5, 2, 6, 4, 3] (by decide +kernel)
   · exact sound [7, 0, 6, 3, 1, 5, 4] (by decide +kernel)
   · exact sound [0, 7, 1, 6, 2, 4, 5] (by decide +kernel)
   · exact sound [1, 7, 0, 5, 3, 2, 6] (by decide +kernel)
   · exact sound [0, 7, 1, 4, 6, 2, 3] (by decide +kernel)
   · exact sound [0, 7, 2, 5, 1, 3, 4] (by decide +kernel)
   · exact sound [0, 6, 1, 5, 2, 4, 3] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 ∨ p=7 ∨ p=8 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [8, 1, 7, 2, 6, 3, 5, 4] (by decide +kernel)
   · exact sound [8, 0, 6, 2, 7, 4, 3, 5] (by decide +kernel)
   · exact sound [8, 0, 7, 3, 5, 4, 1, 6] (by decide +kernel)
   · exact sound [8, 0, 7, 1, 4, 2, 6, 5] (by decide +kernel)
   · exact sound [1, 8, 0, 6, 5, 3, 7, 2] (by decide +kernel)
   · exact sound [0, 8, 1, 7, 4, 6, 2, 3] (by decide +kernel)
   · exact sound [0, 8, 1, 5, 3, 2, 7, 4] (by decide +kernel)
   · exact sound [0, 8, 2, 6, 1, 4, 3, 5] (by decide +kernel)
   · exact sound [0, 7, 1, 6, 2, 5, 3, 4] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 ∨ p=7 ∨ p=8 ∨ p=9 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [9, 1, 8, 2, 7, 3, 6, 4, 5] (by decide +kernel)
   · exact sound [9, 0, 7, 2, 8, 4, 5, 3, 6] (by decide +kernel)
   · exact sound [9, 0, 8, 3, 7, 1, 4, 6, 5] (by decide +kernel)
   · exact sound [9, 0, 8, 1, 5, 2, 7, 6, 4] (by decide +kernel)
   · exact sound [9, 0, 8, 1, 7, 6, 2, 5, 3] (by decide +kernel)
   · exact sound [0, 9, 1, 8, 2, 3, 7, 4, 6] (by decide +kernel)
   · exact sound [0, 9, 1, 8, 4, 7, 2, 3, 5] (by decide +kernel)
   · exact sound [0, 9, 1, 6, 2, 8, 5, 3, 4] (by decide +kernel)
   · exact sound [0, 9, 2, 7, 1, 5, 4, 6, 3] (by decide +kernel)
   · exact sound [0, 8, 1, 7, 2, 6, 3, 5, 4] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 ∨ p=7 ∨ p=8 ∨ p=9 ∨ p=10 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [10, 1, 9, 2, 8, 3, 7, 4, 6, 5] (by decide +kernel)
   · exact sound [10, 0, 8, 2, 9, 4, 7, 3, 5, 6] (by decide +kernel)
   · exact sound [10, 0, 9, 3, 8, 1, 5, 6, 4, 7] (by decide +kernel)
   · exact sound [10, 0, 9, 1, 7, 2, 6, 8, 5, 4] (by decide +kernel)
   · exact sound [10, 0, 9, 1, 8, 3, 5, 2, 6, 7] (by decide +kernel)
   · exact sound [0, 10, 1, 9, 2, 8, 7, 3, 6, 4] (by decide +kernel)
   · exact sound [0, 10, 1, 9, 2, 7, 5, 8, 4, 3] (by decide +kernel)
   · exact sound [0, 10, 1, 9, 3, 8, 4, 2, 5, 6] (by decide +kernel)
   · exact sound [0, 10, 1, 7, 2, 9, 5, 4, 6, 3] (by decide +kernel)
   · exact sound [0, 10, 2, 8, 1, 6, 3, 7, 5, 4] (by decide +kernel)
   · exact sound [0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by decide +kernel)
 · rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 ∨ p=7 ∨ p=8 ∨ p=9 ∨ p=10 ∨ p=11 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
   · exact sound [11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by decide +kernel)
   · exact sound [11, 0, 9, 2, 10, 4, 8, 3, 6, 5, 7] (by decide +kernel)
   · exact sound [11, 0, 10, 3, 9, 1, 6, 5, 7, 4, 8] (by decide +kernel)
   · exact sound [11, 0, 10, 1, 8, 2, 7, 4, 6, 5, 9] (by decide +kernel)
   · exact sound [11, 0, 10, 1, 9, 3, 8, 5, 7, 6, 2] (by decide +kernel)
   · exact sound [11, 0, 10, 1, 9, 2, 7, 8, 4, 6, 3] (by decide +kernel)
   · exact sound [0, 11, 1, 10, 2, 9, 4, 3, 7, 5, 8] (by decide +kernel)
   · exact sound [0, 11, 1, 10, 2, 8, 3, 6, 4, 5, 9] (by decide +kernel)
   · exact sound [0, 11, 1, 10, 3, 9, 4, 7, 5, 6, 2] (by decide +kernel)
   · exact sound [0, 11, 1, 8, 2, 10, 5, 4, 6, 3, 7] (by decide +kernel)
   · exact sound [0, 11, 2, 9, 1, 7, 3, 8, 5, 4, 6] (by decide +kernel)
   · exact sound [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5] (by decide +kernel)
#print axioms alternating
#print axioms terminal
end Spider.Pack
