import Forms
namespace Cover
open Test E
set_option maxHeartbeats 2000000
theorem F6_1_0_eq (x : X) : F6_1_0.holds x = F6_1_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_1_0,F6_1_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_1_1_eq (x : X) : F6_1_1.holds x = F6_1_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_1_1,F6_1_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_1_2_eq (x : X) : F6_1_2.holds x = F6_1_2P.holds x := by
 have hp : E.val x (sub (sub (v 4) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (v 5))) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_1_2,F6_1_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_1_3_eq (x : X) : F6_1_3.holds x = F6_1_3P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (half (v 4)))) = E.val x (sub (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3)))) (ceilE (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_1_3,F6_1_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_1_eq (x : X) : F6_1.holds x = F6_1P.holds x := by
 simp only [F6_1,F6_1P,allT,List.foldr, Test.holds, F6_1_0_eq,F6_1_1_eq,F6_1_2_eq,F6_1_3_eq]
theorem F6_2_0_eq (x : X) : F6_2_0.holds x = F6_2_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_2_0,F6_2_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_2_1_eq (x : X) : F6_2_1.holds x = F6_2_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (half (v 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_2_1,F6_2_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_2_2_eq (x : X) : F6_2_2.holds x = F6_2_2P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (ceilE (v 4)))) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3)))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_2_2,F6_2_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_2_eq (x : X) : F6_2.holds x = F6_2P.holds x := by
 simp only [F6_2,F6_2P,allT,List.foldr, Test.holds, F6_2_0_eq,F6_2_1_eq,F6_2_2_eq]
theorem F6_3_0_eq (x : X) : F6_3_0.holds x = F6_3_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_3_0,F6_3_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_3_1_eq (x : X) : F6_3_1.holds x = F6_3_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_3_1,F6_3_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_3_2_eq (x : X) : F6_3_2.holds x = F6_3_2P.holds x := by
 have hp : E.val x (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (ceilE (v 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_3_2,F6_3_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_3_3_eq (x : X) : F6_3_3.holds x = F6_3_3P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4)))) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3)))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_3_3,F6_3_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_3_eq (x : X) : F6_3.holds x = F6_3P.holds x := by
 simp only [F6_3,F6_3P,allT,List.foldr, Test.holds, F6_3_0_eq,F6_3_1_eq,F6_3_2_eq,F6_3_3_eq]
theorem F6_4_0_eq (x : X) : F6_4_0.holds x = F6_4_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (v 5)) (c 2)) = E.val x (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_4_0,F6_4_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_4_1_eq (x : X) : F6_4_1.holds x = F6_4_1P.holds x := by
 have hp : E.val x (sub (sub (v 4) (c 1)) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (v 5)) (c 1))) = E.val x (sub (plus (plus (c 0) (v 4)) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_4_1,F6_4_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_4_2_eq (x : X) : F6_4_2.holds x = F6_4_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3)))) (ceilE (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_4_2,F6_4_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_4_eq (x : X) : F6_4.holds x = F6_4P.holds x := by
 simp only [F6_4,F6_4P,allT,List.foldr, Test.holds, F6_4_0_eq,F6_4_1_eq,F6_4_2_eq]
theorem F6_5_0_eq (x : X) : F6_5_0.holds x = F6_5_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_5_0,F6_5_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_5_1_eq (x : X) : F6_5_1.holds x = F6_5_1P.holds x := by
 have hp : E.val x (plus (sub (plus (c 0) (plus (c 0) (ceilE (v 0)))) (ceilE (v 1))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_5_1,F6_5_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_5_2_eq (x : X) : F6_5_2.holds x = F6_5_2P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_5_2,F6_5_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_5_3_eq (x : X) : F6_5_3.holds x = F6_5_3P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (sub (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5)) (c 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_5_3,F6_5_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_5_4_eq (x : X) : F6_5_4.holds x = F6_5_4P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (half (v 4)))) = E.val x (sub (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3)))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_5_4,F6_5_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_5_eq (x : X) : F6_5.holds x = F6_5P.holds x := by
 simp only [F6_5,F6_5P,allT,List.foldr, Test.holds, F6_5_0_eq,F6_5_1_eq,F6_5_2_eq,F6_5_3_eq,F6_5_4_eq]
theorem F6_6_0_eq (x : X) : F6_6_0.holds x = F6_6_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5))) (plus (c 0) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_6_0,F6_6_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_6_1_eq (x : X) : F6_6_1.holds x = F6_6_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_6_1,F6_6_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_6_2_eq (x : X) : F6_6_2.holds x = F6_6_2P.holds x := by
 have hp : E.val x (sub (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_6_2,F6_6_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_6_3_eq (x : X) : F6_6_3.holds x = F6_6_3P.holds x := by
 have hp : E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_6_3,F6_6_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_6_4_eq (x : X) : F6_6_4.holds x = F6_6_4P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3)))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_6_4,F6_6_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_6_eq (x : X) : F6_6.holds x = F6_6P.holds x := by
 simp only [F6_6,F6_6P,allT,List.foldr, Test.holds, F6_6_0_eq,F6_6_1_eq,F6_6_2_eq,F6_6_3_eq,F6_6_4_eq]
theorem F6_7_0_eq (x : X) : F6_7_0.holds x = F6_7_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 4)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_7_0,F6_7_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_7_1_eq (x : X) : F6_7_1.holds x = F6_7_1P.holds x := by
 have hp : E.val x (sub (sub (sub (v 3) (c 1)) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 5))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_7_1,F6_7_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_7_2_eq (x : X) : F6_7_2.holds x = F6_7_2P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (plus (sub (plus (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (half (v 3))) (v 5)) (c 2))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_7_2,F6_7_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_7_3_eq (x : X) : F6_7_3.holds x = F6_7_3P.holds x := by
 have hp : E.val x (plus (sub (sub (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 3)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_7_3,F6_7_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_7_eq (x : X) : F6_7.holds x = F6_7P.holds x := by
 simp only [F6_7,F6_7P,allT,List.foldr, Test.holds, F6_7_0_eq,F6_7_1_eq,F6_7_2_eq,F6_7_3_eq]
theorem F6_8_0_eq (x : X) : F6_8_0.holds x = F6_8_0P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 4)) (v 5)) (c 3)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_8_0,F6_8_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_8_1_eq (x : X) : F6_8_1.holds x = F6_8_1P.holds x := by
 have hp : E.val x (sub (plus (sub (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_8_1,F6_8_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_8_2_eq (x : X) : F6_8_2.holds x = F6_8_2P.holds x := by
 have hp : E.val x (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (ceilE (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_8_2,F6_8_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_8_eq (x : X) : F6_8.holds x = F6_8P.holds x := by
 simp only [F6_8,F6_8P,allT,List.foldr, Test.holds, F6_8_0_eq,F6_8_1_eq,F6_8_2_eq]
theorem F6_9_0_eq (x : X) : F6_9_0.holds x = F6_9_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (c 0) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_9_0,F6_9_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_9_1_eq (x : X) : F6_9_1.holds x = F6_9_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (c 0) (v 4)) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_9_1,F6_9_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_9_2_eq (x : X) : F6_9_2.holds x = F6_9_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) (half (v 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_9_2,F6_9_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_9_3_eq (x : X) : F6_9_3.holds x = F6_9_3P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))) = E.val x (sub (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_9_3,F6_9_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_9_eq (x : X) : F6_9.holds x = F6_9P.holds x := by
 simp only [F6_9,F6_9P,allT,List.foldr, Test.holds, F6_9_0_eq,F6_9_1_eq,F6_9_2_eq,F6_9_3_eq]
theorem F6_10_0_eq (x : X) : F6_10_0.holds x = F6_10_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_10_0,F6_10_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_10_1_eq (x : X) : F6_10_1.holds x = F6_10_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_10_1,F6_10_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_10_2_eq (x : X) : F6_10_2.holds x = F6_10_2P.holds x := by
 have hp : E.val x (sub (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (half (v 2))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_10_2,F6_10_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_10_3_eq (x : X) : F6_10_3.holds x = F6_10_3P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (ceilE (sub (v 3) (c 1)))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_10_3,F6_10_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_10_4_eq (x : X) : F6_10_4.holds x = F6_10_4P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4)))) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (ceilE (sub (v 3) (c 1))))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_10_4,F6_10_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_10_eq (x : X) : F6_10.holds x = F6_10P.holds x := by
 simp only [F6_10,F6_10P,allT,List.foldr, Test.holds, F6_10_0_eq,F6_10_1_eq,F6_10_2_eq,F6_10_3_eq,F6_10_4_eq]
theorem F6_11_0_eq (x : X) : F6_11_0.holds x = F6_11_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 5)) (c 3)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_11_0,F6_11_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_11_1_eq (x : X) : F6_11_1.holds x = F6_11_1P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (half (v 3))) (v 5)) (c 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_11_1,F6_11_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_11_2_eq (x : X) : F6_11_2.holds x = F6_11_2P.holds x := by
 have hp : E.val x (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 4)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 3)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_11_2,F6_11_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_11_eq (x : X) : F6_11.holds x = F6_11P.holds x := by
 simp only [F6_11,F6_11P,allT,List.foldr, Test.holds, F6_11_0_eq,F6_11_1_eq,F6_11_2_eq]
theorem F6_12_0_eq (x : X) : F6_12_0.holds x = F6_12_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (c 0) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_12_0,F6_12_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_12_1_eq (x : X) : F6_12_1.holds x = F6_12_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_12_1,F6_12_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_12_2_eq (x : X) : F6_12_2.holds x = F6_12_2P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (half (v 2))) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 3)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_12_2,F6_12_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_12_3_eq (x : X) : F6_12_3.holds x = F6_12_3P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (ceilE (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_12_3,F6_12_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_12_4_eq (x : X) : F6_12_4.holds x = F6_12_4P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (half (v 4)))) = E.val x (sub (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (ceilE (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_12_4,F6_12_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_12_eq (x : X) : F6_12.holds x = F6_12P.holds x := by
 simp only [F6_12,F6_12P,allT,List.foldr, Test.holds, F6_12_0_eq,F6_12_1_eq,F6_12_2_eq,F6_12_3_eq,F6_12_4_eq]
theorem F6_13_0_eq (x : X) : F6_13_0.holds x = F6_13_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 2)) = E.val x (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_13_0,F6_13_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_13_1_eq (x : X) : F6_13_1.holds x = F6_13_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_13_1,F6_13_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_13_2_eq (x : X) : F6_13_2.holds x = F6_13_2P.holds x := by
 have hp : E.val x (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_13_2,F6_13_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_13_3_eq (x : X) : F6_13_3.holds x = F6_13_3P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5)) (c 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_13_3,F6_13_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_13_4_eq (x : X) : F6_13_4.holds x = F6_13_4P.holds x := by
 have hp : E.val x (plus (sub (sub (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4))) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (half (v 3)))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_13_4,F6_13_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_13_eq (x : X) : F6_13.holds x = F6_13P.holds x := by
 simp only [F6_13,F6_13P,allT,List.foldr, Test.holds, F6_13_0_eq,F6_13_1_eq,F6_13_2_eq,F6_13_3_eq,F6_13_4_eq]
theorem F6_14_0_eq (x : X) : F6_14_0.holds x = F6_14_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_14_0,F6_14_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_14_1_eq (x : X) : F6_14_1.holds x = F6_14_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_14_1,F6_14_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_14_2_eq (x : X) : F6_14_2.holds x = F6_14_2P.holds x := by
 have hp : E.val x (sub (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_14_2,F6_14_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_14_3_eq (x : X) : F6_14_3.holds x = F6_14_3P.holds x := by
 have hp : E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_14_3,F6_14_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_14_4_eq (x : X) : F6_14_4.holds x = F6_14_4P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (half (v 4))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3)))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_14_4,F6_14_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_14_eq (x : X) : F6_14.holds x = F6_14P.holds x := by
 simp only [F6_14,F6_14P,allT,List.foldr, Test.holds, F6_14_0_eq,F6_14_1_eq,F6_14_2_eq,F6_14_3_eq,F6_14_4_eq]
theorem F6_15_0_eq (x : X) : F6_15_0.holds x = F6_15_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_15_0,F6_15_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_15_1_eq (x : X) : F6_15_1.holds x = F6_15_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (v 4)) (v 5)) (c 1)) = E.val x (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_15_1,F6_15_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_15_2_eq (x : X) : F6_15_2.holds x = F6_15_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) (half (v 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (ceilE (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_15_2,F6_15_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_15_3_eq (x : X) : F6_15_3.holds x = F6_15_3P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4)))) = E.val x (sub (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (ceilE (v 3)))) (half (v 4)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_15_3,F6_15_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_15_eq (x : X) : F6_15.holds x = F6_15P.holds x := by
 simp only [F6_15,F6_15P,allT,List.foldr, Test.holds, F6_15_0_eq,F6_15_1_eq,F6_15_2_eq,F6_15_3_eq]
theorem F6_16_0_eq (x : X) : F6_16_0.holds x = F6_16_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_16_0,F6_16_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_16_1_eq (x : X) : F6_16_1.holds x = F6_16_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 4)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_16_1,F6_16_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_16_2_eq (x : X) : F6_16_2.holds x = F6_16_2P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (ceilE (v 3))) (v 5)) (c 5))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_16_2,F6_16_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_16_3_eq (x : X) : F6_16_3.holds x = F6_16_3P.holds x := by
 have hp : E.val x (plus (sub (sub (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 5)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_16_3,F6_16_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_16_eq (x : X) : F6_16.holds x = F6_16P.holds x := by
 simp only [F6_16,F6_16P,allT,List.foldr, Test.holds, F6_16_0_eq,F6_16_1_eq,F6_16_2_eq,F6_16_3_eq]
theorem F6_17_0_eq (x : X) : F6_17_0.holds x = F6_17_0P.holds x := by
 have hp : E.val x (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_17_0,F6_17_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_17_1_eq (x : X) : F6_17_1.holds x = F6_17_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (v 4)) (v 5)) (c 5)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_17_1,F6_17_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_17_2_eq (x : X) : F6_17_2.holds x = F6_17_2P.holds x := by
 have hp : E.val x (sub (plus (sub (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (half (v 3))) (v 5)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_17_2,F6_17_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_17_3_eq (x : X) : F6_17_3.holds x = F6_17_3P.holds x := by
 have hp : E.val x (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 3)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_17_3,F6_17_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_17_eq (x : X) : F6_17.holds x = F6_17P.holds x := by
 simp only [F6_17,F6_17P,allT,List.foldr, Test.holds, F6_17_0_eq,F6_17_1_eq,F6_17_2_eq,F6_17_3_eq]
theorem F6_18_0_eq (x : X) : F6_18_0.holds x = F6_18_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 5)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_18_0,F6_18_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_18_1_eq (x : X) : F6_18_1.holds x = F6_18_1P.holds x := by
 have hp : E.val x (sub (sub (sub (v 4) (c 1)) (c 1)) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (half (v 3))) (v 5)) (c 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 3)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_18_1,F6_18_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_18_2_eq (x : X) : F6_18_2.holds x = F6_18_2P.holds x := by
 have hp : E.val x (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 3)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_18_2,F6_18_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_18_eq (x : X) : F6_18.holds x = F6_18P.holds x := by
 simp only [F6_18,F6_18P,allT,List.foldr, Test.holds, F6_18_0_eq,F6_18_1_eq,F6_18_2_eq]
theorem F6_19_0_eq (x : X) : F6_19_0.holds x = F6_19_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1)) = E.val x (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_19_0,F6_19_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_19_1_eq (x : X) : F6_19_1.holds x = F6_19_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (c 0) (ceilE (v 0)))) (ceilE (v 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_19_1,F6_19_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_19_2_eq (x : X) : F6_19_2.holds x = F6_19_2P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_19_2,F6_19_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_19_3_eq (x : X) : F6_19_3.holds x = F6_19_3P.holds x := by
 have hp : E.val x (sub (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (half (v 3))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_19_3,F6_19_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_19_4_eq (x : X) : F6_19_4.holds x = F6_19_4P.holds x := by
 have hp : E.val x (sub (sub (v 5) (c 1)) (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))) = E.val x (sub (plus (plus (c 0) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3)))) (ceilE (sub (v 4) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F6_19_4,F6_19_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F6_19_eq (x : X) : F6_19.holds x = F6_19P.holds x := by
 simp only [F6_19,F6_19P,allT,List.foldr, Test.holds, F6_19_0_eq,F6_19_1_eq,F6_19_2_eq,F6_19_3_eq,F6_19_4_eq]
theorem rules6_eq (x : X) (f : Nat) : (rules6 f).holds x = (rules6P f).holds x := by
 unfold rules6 rules6P
 split <;> first | rfl | simp only [F6_1_eq,F6_2_eq,F6_3_eq,F6_4_eq,F6_5_eq,F6_6_eq,F6_7_eq,F6_8_eq,F6_9_eq,F6_10_eq,F6_11_eq,F6_12_eq,F6_13_eq,F6_14_eq,F6_15_eq,F6_16_eq,F6_17_eq,F6_18_eq,F6_19_eq]
theorem F10_1_0_eq (x : X) : F10_1_0.holds x = F10_1_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (v 9)) (c 1)) = E.val x (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_1_0,F10_1_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_1_1_eq (x : X) : F10_1_1.holds x = F10_1_1P.holds x := by
 have hp : E.val x (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (half (v 6))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (v 8)) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_1_1,F10_1_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_1_2_eq (x : X) : F10_1_2.holds x = F10_1_2P.holds x := by
 have hp : E.val x (sub (sub (v 8) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (v 9))) = E.val x (sub (plus (plus (c 0) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (half (v 7)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_1_2,F10_1_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_1_3_eq (x : X) : F10_1_3.holds x = F10_1_3P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (ceilE (v 7))) (half (v 8)))) = E.val x (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (half (v 7)))) (ceilE (v 8)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_1_3,F10_1_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_1_eq (x : X) : F10_1.holds x = F10_1P.holds x := by
 simp only [F10_1,F10_1P,allT,List.foldr, Test.holds, F10_1_0_eq,F10_1_1_eq,F10_1_2_eq,F10_1_3_eq]
theorem F10_5_0_eq (x : X) : F10_5_0.holds x = F10_5_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (v 9)) (c 1)) = E.val x (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_5_0,F10_5_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_5_1_eq (x : X) : F10_5_1.holds x = F10_5_1P.holds x := by
 have hp : E.val x (plus (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (ceilE (v 5))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_5_1,F10_5_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_5_2_eq (x : X) : F10_5_2.holds x = F10_5_2P.holds x := by
 have hp : E.val x (plus (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_5_2,F10_5_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_5_3_eq (x : X) : F10_5_3.holds x = F10_5_3P.holds x := by
 have hp : E.val x (sub (sub (sub (v 8) (c 1)) (c 1)) (sub (sub (plus (plus (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (half (v 5))) (ceilE (v 6))) (ceilE (v 7))) (v 9)) (c 1))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1))))) (half (v 7))) (plus (plus (c 0) (sub (v 8) (c 1))) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (sub (v 8) (c 1))) (v 9)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_5_3,F10_5_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_5_4_eq (x : X) : F10_5_4.holds x = F10_5_4P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (half (v 8)))) = E.val x (sub (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1))))) (half (v 7)))) (half (sub (v 8) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_5_4,F10_5_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_5_eq (x : X) : F10_5.holds x = F10_5P.holds x := by
 simp only [F10_5,F10_5P,allT,List.foldr, Test.holds, F10_5_0_eq,F10_5_1_eq,F10_5_2_eq,F10_5_3_eq,F10_5_4_eq]
theorem F10_9_0_eq (x : X) : F10_9_0.holds x = F10_9_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (v 9)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (plus (c 0) (v 9)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_9_0,F10_9_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_9_1_eq (x : X) : F10_9_1.holds x = F10_9_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (v 8)) (v 9)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (plus (plus (c 0) (v 8)) (v 9)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_9_1,F10_9_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_9_2_eq (x : X) : F10_9_2.holds x = F10_9_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (half (v 6))) (half (v 7))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1)))) (plus (plus (c 0) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_9_2,F10_9_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_9_3_eq (x : X) : F10_9_3.holds x = F10_9_3P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (sub (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (ceilE (v 8))) (c 1))) = E.val x (sub (plus (plus (plus (c 0) (sub (v 7) (c 1))) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1))))) (half (v 8)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_9_3,F10_9_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_9_eq (x : X) : F10_9.holds x = F10_9P.holds x := by
 simp only [F10_9,F10_9P,allT,List.foldr, Test.holds, F10_9_0_eq,F10_9_1_eq,F10_9_2_eq,F10_9_3_eq]
theorem F10_16_0_eq (x : X) : F10_16_0.holds x = F10_16_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (v 9)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (c 0) (sub (v 9) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_16_0,F10_16_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_16_1_eq (x : X) : F10_16_1.holds x = F10_16_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (v 8)) (v 9)) (c 4)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (c 0) (sub (v 8) (c 1))) (sub (v 9) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_16_1,F10_16_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_16_2_eq (x : X) : F10_16_2.holds x = F10_16_2P.holds x := by
 have hp : E.val x (sub (sub (sub (v 8) (c 1)) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (ceilE (v 7))) (v 9)) (c 5))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1)))) (plus (plus (c 0) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_16_2,F10_16_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_16_3_eq (x : X) : F10_16_3.holds x = F10_16_3P.holds x := by
 have hp : E.val x (plus (sub (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (ceilE (v 6))) (ceilE (v 7))) (ceilE (v 8))) (c 5)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1))))) (half (sub (v 8) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_16_3,F10_16_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_16_eq (x : X) : F10_16.holds x = F10_16P.holds x := by
 simp only [F10_16,F10_16P,allT,List.foldr, Test.holds, F10_16_0_eq,F10_16_1_eq,F10_16_2_eq,F10_16_3_eq]
theorem F10_20_0_eq (x : X) : F10_20_0.holds x = F10_20_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (v 9)) (c 1)) = E.val x (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_20_0,F10_20_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_20_1_eq (x : X) : F10_20_1.holds x = F10_20_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (v 8)) (v 9)) (c 1)) = E.val x (sub (plus (plus (c 0) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_20_1,F10_20_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_20_2_eq (x : X) : F10_20_2.holds x = F10_20_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (half (v 5))) (half (v 6))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 5)) (v 6)) (v 7)) (v 8)) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_20_2,F10_20_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_20_3_eq (x : X) : F10_20_3.holds x = F10_20_3P.holds x := by
 have hp : E.val x (sub (sub (v 8) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (ceilE (v 7))) (v 9))) = E.val x (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6)))) (half (v 7)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_20_3,F10_20_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_20_4_eq (x : X) : F10_20_4.holds x = F10_20_4P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (half (v 8)))) = E.val x (sub (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6)))) (half (v 7)))) (ceilE (v 8)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_20_4,F10_20_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_20_eq (x : X) : F10_20.holds x = F10_20P.holds x := by
 simp only [F10_20,F10_20P,allT,List.foldr, Test.holds, F10_20_0_eq,F10_20_1_eq,F10_20_2_eq,F10_20_3_eq,F10_20_4_eq]
theorem F10_21_0_eq (x : X) : F10_21_0.holds x = F10_21_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (v 9)) (c 1)) = E.val x (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_21_0,F10_21_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_21_1_eq (x : X) : F10_21_1.holds x = F10_21_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (v 8)) (v 9)) (c 2)) = E.val x (sub (plus (plus (c 0) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_21_1,F10_21_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_21_2_eq (x : X) : F10_21_2.holds x = F10_21_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (ceilE (v 6))) (ceilE (v 7))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (ceilE (v 7)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_21_2,F10_21_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_21_3_eq (x : X) : F10_21_3.holds x = F10_21_3P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (ceilE (v 8))) (c 1))) = E.val x (sub (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (ceilE (v 7)))) (ceilE (sub (v 8) (c 1))))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_21_3,F10_21_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_21_eq (x : X) : F10_21.holds x = F10_21P.holds x := by
 simp only [F10_21,F10_21P,allT,List.foldr, Test.holds, F10_21_0_eq,F10_21_1_eq,F10_21_2_eq,F10_21_3_eq]
theorem F10_22_0_eq (x : X) : F10_22_0.holds x = F10_22_0P.holds x := by
 have hp : E.val x (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (v 9)) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (plus (c 0) (v 9)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_22_0,F10_22_0P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_22_1_eq (x : X) : F10_22_1.holds x = F10_22_1P.holds x := by
 have hp : E.val x (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (half (v 5))) (v 8)) (v 9)) (c 2)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (plus (plus (c 0) (v 8)) (v 9)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_22_1,F10_22_1P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_22_2_eq (x : X) : F10_22_2.holds x = F10_22_2P.holds x := by
 have hp : E.val x (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (half (v 5))) (half (v 6))) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_22_2,F10_22_2P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_22_3_eq (x : X) : F10_22_3.holds x = F10_22_3P.holds x := by
 have hp : E.val x (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (c 1)) = E.val x (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1))))) (half (v 7))) (plus (plus (c 0) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_22_3,F10_22_3P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_22_4_eq (x : X) : F10_22_4.holds x = F10_22_4P.holds x := by
 have hp : E.val x (sub (sub (v 9) (c 1)) (sub (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (ceilE (v 7))) (ceilE (v 8))) (c 2))) = E.val x (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1))))) (half (v 7)))) (half (v 8)))) := by
  simp only [E.val,ceilE]; omega
 simp only [F10_22_4,F10_22_4P,Test.holds, E.val,ceilE,if_true,if_false,Bool.false_eq_true] at *
 rw [hp]
theorem F10_22_eq (x : X) : F10_22.holds x = F10_22P.holds x := by
 simp only [F10_22,F10_22P,allT,List.foldr, Test.holds, F10_22_0_eq,F10_22_1_eq,F10_22_2_eq,F10_22_3_eq,F10_22_4_eq]
theorem rules10_eq (x : X) (f : Nat) : (rules10 f).holds x = (rules10P f).holds x := by
 unfold rules10 rules10P
 split
 · rfl
 simp only [Test.holds]
 split <;> first | rfl | simp only [F10_1_eq,F10_5_eq,F10_9_eq,F10_16_eq,F10_20_eq,F10_21_eq,F10_22_eq]
end Cover
