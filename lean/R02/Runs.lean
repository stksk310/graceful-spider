import Take
namespace Spider.Pack
open Cover
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem run6_1 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q1).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 2) ((0+(y 5))-((0+((0+((y 0)/2))+((y 1)/2)))+1)) ∧ Rank.D (y 3) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2))+(((0+(y 3))+(y 4))+(y 5))-1-((((0+(y 2))+(y 3))+(y 4))+(y 5))) ∧ Rank.D (y 4) (((0+(y 4))+(y 5))-((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2))) ∧ (0 ≤ ((((0+(y 3))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2)))+(((y 4)+1)/2))) ∧ ((((0+(y 3))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2)))+(((y 4)+1)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+((y 3)/2))+(((y 4)+1)/2)) (y 5) 0 ((y 3)+((y 4)+(y 5))) ((y 3)+((y 4)+(y 5))) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+((y 3)/2)) (y 4) (y 5) ((y 4)+(y 5)) ((y 4)+(y 5)) (1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2)) (y 3) ((y 4)+(y 5)) ((y 2)+((y 3)+((y 4)+(y 5)))) ((y 2)+((y 3)+((y 4)+(y 5)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) (y 2) ((y 3)+((y 4)+(y 5))) (y 5) (y 5) (1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run6_2 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 3 y)) (ht : (steps 0 6 q2).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 3) ((0+(y 5))-((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1)) ∧ Rank.D (y 4) (((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2))+((0+(y 4))+(y 5))-1-(((0+(y 3))+(y 4))+(y 5))) ∧ (0 ≤ (((0+(y 4))+(y 5))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2)))+((y 4)/2))) ∧ (((0+(y 4))+(y 5))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,_⟩ := g
 have r2 := takeStep ((((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)+1)/2))+((y 4)/2)) (y 5) 0 ((y 4)+(y 5)) ((y 4)+(y 5)) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (startRun _)
 have r1 := takeStep (((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)+1)/2)) (y 4) (y 5) ((y 3)+((y 4)+(y 5))) ((y 3)+((y 4)+(y 5))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1) (y 3) ((y 4)+(y 5)) (y 5) (y 5) (1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 3 y (by decide)]
 have aeq : cut (block 0 3 y)+1 = (((y 0)/2)+(((y 1)/2)+(((y 2)/2)+1))) := by
   change cut [(y 0),(y 1),(y 2)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run6_3 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q3).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 2) ((0+(y 5))-((0+((0+((y 0)/2))+((y 1)/2)))+1)) ∧ Rank.D (y 3) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2))+(((0+(y 3))+(y 4))+(y 5))-1-((((0+(y 2))+(y 3))+(y 4))+(y 5))) ∧ Rank.D (y 4) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2))+((0+(y 4))+(y 5))-1-(((0+(y 3))+(y 4))+(y 5))) ∧ (0 ≤ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2)))+((y 4)/2))) ∧ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+((y 3)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+((y 3)/2))+((y 4)/2)) (y 5) 0 ((y 4)+(y 5)) ((y 4)+(y 5)) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+((y 3)/2)) (y 4) (y 5) ((y 3)+((y 4)+(y 5))) ((y 3)+((y 4)+(y 5))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2)) (y 3) ((y 4)+(y 5)) ((y 2)+((y 3)+((y 4)+(y 5)))) ((y 2)+((y 3)+((y 4)+(y 5)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) (y 2) ((y 3)+((y 4)+(y 5))) (y 5) (y 5) (1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run6_4 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 3 y)) (ht : (steps 0 6 q4).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 3) ((0+((y 5)-1))-((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1)) ∧ Rank.D (y 4) (((0+(y 4))+((y 5)-1))-((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2))) ∧ (0 ≤ (((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+(y 3))+(y 4))+((y 5)-1)))-(((0+(y 3))+(y 4))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2)))+(((y 4)+1)/2))) ∧ (((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+(y 3))+(y 4))+((y 5)-1)))-(((0+(y 3))+(y 4))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)+1)/2)))+(((y 4)+1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,_⟩ := g
 have r2 := takeStep ((((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)+1)/2))+(((y 4)+1)/2)) ((y 5)-1) 0 ((((y 0)+((y 1)+(y 2)))+(1+((y 3)+((y 4)+((y 5)-1)))))-((y 3)+((y 4)+((y 5)-1)))) ((y 3)+((y 4)+((y 5)-1))) (0) ((y 5)) [(((y 0)+((y 1)+(y 2)))+(1+((y 3)+((y 4)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (startRun _)
 have r1 := takeStep (((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)+1)/2)) (y 4) ((y 5)-1) ((y 4)+((y 5)-1)) ((y 4)+((y 5)-1)) (1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1) (y 3) ((y 4)+((y 5)-1)) ((y 5)-1) ((y 5)-1) (1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 3 y (by decide)]
 have aeq : cut (block 0 3 y)+1 = (((y 0)/2)+(((y 1)/2)+(((y 2)/2)+1))) := by
   change cut [(y 0),(y 1),(y 2)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1),(y 2)]+((y 3)+((y 4)+((y 5)-1)))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+((y 2)+0)))+((y 3)+((y 4)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(1+((y 3)+((y 4)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_5 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q5).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 1) ((0+(y 5))-((0+(0+((y 0)/2)))+1)) ∧ Rank.D ((y 2)-1) (((((0+(0+(y 0)))+2)+(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2))) ∧ Rank.D (y 3) (((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2))+(((0+(y 3))+((y 4)-1))+(y 5))-1-((((0+((y 2)-1))+(y 3))+((y 4)-1))+(y 5))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2))+((0+((y 4)-1))+(y 5))-1-((((0+(0+(y 0)))+1)+(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-((0+((y 4)-1))+(y 5)))) ∧ (0 ≤ ((((0+(y 3))+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2)))+(((y 4)-1)/2))) ∧ ((((0+(y 3))+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2)))+(((y 4)-1)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2))+((y 3)/2))+(((y 4)-1)/2)) (y 5) 0 ((y 3)+(((y 4)-1)+(y 5))) ((y 3)+(((y 4)-1)+(y 5))) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2))+((y 3)/2)) ((y 4)-1) (y 5) (((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))-(((y 4)-1)+(y 5))) (((y 4)-1)+(y 5)) (-1) ((y 4)) [((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2)) (y 3) (((y 4)-1)+(y 5)) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)+1)/2)) ((y 2)-1) ((y 3)+(((y 4)-1)+(y 5))) (((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))-((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))) ((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))) (1) ((y 2)) [((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) (y 1) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (y 5) (y 5) (1) ((y 1)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))))) by omega]
 rw [show 1+(((y 0)+0)+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run6_6 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q6).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 1)-1) (((0+(0+((y 0)/2)))+1)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+(y 5))-1-((((0+(0+(y 0)))+1)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+(y 5)))-(0+(y 5)))) ∧ Rank.D (y 2) (((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2))+((((0+(y 2))+(y 3))+(y 4))+(y 5))-1-(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+(y 5))) ∧ Rank.D (y 3) (((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2))+(((0+(y 3))+(y 4))+(y 5))-1-((((0+(y 2))+(y 3))+(y 4))+(y 5))) ∧ Rank.D (y 4) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2))+((0+(y 4))+(y 5))-1-(((0+(y 3))+(y 4))+(y 5))) ∧ (0 ≤ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2)))+((y 4)/2))) ∧ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((y 3)/2))+((y 4)/2)) (y 5) 0 ((y 4)+(y 5)) ((y 4)+(y 5)) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((y 3)/2)) (y 4) (y 5) ((y 3)+((y 4)+(y 5))) ((y 3)+((y 4)+(y 5))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2)) (y 3) ((y 4)+(y 5)) ((y 2)+((y 3)+((y 4)+(y 5)))) ((y 2)+((y 3)+((y 4)+(y 5)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)-1)/2)) (y 2) ((y 3)+((y 4)+(y 5))) (((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5))))) (((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5))))) (-1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) ((y 1)-1) ((y 2)+((y 3)+((y 4)+(y 5)))) (((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5)))))))-(y 5)) (y 5) (-1) ((y 1)) [((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+(((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5)))))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+(((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5)))))+1) = ((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run6_7 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q7).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 2)-1) (((0+((0+((y 0)/2))+((y 1)/2)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+3)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(0+((y 5)-1)))) ∧ Rank.D ((y 3)-1) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2))+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+4)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+2)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ (0 ≤ (((((0+((0+(y 0))+(y 1)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) ∧ (((((0+((0+(y 0))+(y 1)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 ((((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))) (((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (0) ((y 5)) [(((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2)) ((y 4)-1) ((y 5)-1) ((((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 4)) [(((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2)) ((y 3)-1) (((y 4)-1)+((y 5)-1)) ((((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) (-1) ((y 3)) [(((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) ((y 2)-1) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) ((((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-((y 5)-1)) ((y 5)-1) (-1) ((y 2)) [(((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1)]+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) 4)
 have ex (z : Int) : I z 4 = [(0:Int)+z,(1:Int)+z,(2:Int)+z,(3:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 2+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 3+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_8 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 3 y)) (ht : (steps 0 6 q8).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 3)-1) (((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1)+(((0+((y 3)-1))+(y 4))+((y 5)-1))-1-((((0+(((0+(y 0))+(y 1))+(y 2)))+2)+(((0+((y 3)-1))+(y 4))+((y 5)-1)))-((0+(y 4))+((y 5)-1)))) ∧ Rank.D (y 4) ((0+((y 5)-1))-((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2))) ∧ (0 ≤ (((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+((y 3)-1))+(y 4))+((y 5)-1)))-(((0+((y 3)-1))+(y 4))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)+1)/2))) ∧ (((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+((y 3)-1))+(y 4))+((y 5)-1)))-(((0+((y 3)-1))+(y 4))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)+1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,_⟩ := g
 have r2 := takeStep ((((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2))+(((y 4)+1)/2)) ((y 5)-1) 0 ((((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+((y 4)+((y 5)-1)))))-(((y 3)-1)+((y 4)+((y 5)-1)))) (((y 3)-1)+((y 4)+((y 5)-1))) (0) ((y 5)) [(((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+((y 4)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (startRun _)
 have r1 := takeStep (((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2)) (y 4) ((y 5)-1) ((y 5)-1) ((y 5)-1) (1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1) ((y 3)-1) ((y 4)+((y 5)-1)) ((((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+((y 4)+((y 5)-1)))))-((y 4)+((y 5)-1))) ((y 4)+((y 5)-1)) (-1) ((y 3)) [(((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+((y 4)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 3 y (by decide)]
 have aeq : cut (block 0 3 y)+1 = (((y 0)/2)+(((y 1)/2)+(((y 2)/2)+1))) := by
   change cut [(y 0),(y 1),(y 2)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1),(y 2)]+(((y 3)-1)+((y 4)+((y 5)-1)))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+((y 4)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(1+(((y 3)-1)+((y 4)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+((y 4)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(2+(((y 3)-1)+((y 4)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_9 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q9).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 2)-1) (((0+((0+((y 0)/2))+((y 1)/2)))+1)+((((0+((y 2)-1))+((y 3)-1))+(y 4))+(y 5))-1-((((0+((0+(y 0))+(y 1)))+1)+((((0+((y 2)-1))+((y 3)-1))+(y 4))+(y 5)))-(0+(y 5)))) ∧ Rank.D ((y 3)-1) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2))+(((0+((y 3)-1))+(y 4))+(y 5))-1-((((0+((0+(y 0))+(y 1)))+2)+((((0+((y 2)-1))+((y 3)-1))+(y 4))+(y 5)))-((0+(y 4))+(y 5)))) ∧ Rank.D (y 4) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2))+((0+(y 4))+(y 5))-1-((((0+((y 2)-1))+((y 3)-1))+(y 4))+(y 5))) ∧ (0 ≤ ((((0+((y 3)-1))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+((y 4)/2))) ∧ ((((0+((y 3)-1))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2))+((y 4)/2)) (y 5) 0 (((y 3)-1)+((y 4)+(y 5))) (((y 3)-1)+((y 4)+(y 5))) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2)) (y 4) (y 5) (((y 2)-1)+(((y 3)-1)+((y 4)+(y 5)))) (((y 2)-1)+(((y 3)-1)+((y 4)+(y 5)))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2)) ((y 3)-1) ((y 4)+(y 5)) ((((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))-((y 4)+(y 5))) ((y 4)+(y 5)) (-1) ((y 3)) [(((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) ((y 2)-1) (((y 3)-1)+((y 4)+(y 5))) ((((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))-(y 5)) (y 5) (-1) ((y 2)) [(((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1)]+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))+1) = ((y 0)+((y 1)+(1+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))+1) = ((y 0)+((y 1)+(2+(((y 2)-1)+(((y 3)-1)+((y 4)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run6_10 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q10).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 1) ((0+(y 5))-((0+(0+((y 0)/2)))+1)) ∧ Rank.D (y 2) (((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2))+((((0+(y 2))+((y 3)-1))+(y 4))+(y 5))-1-(((((0+(y 1))+(y 2))+((y 3)-1))+(y 4))+(y 5))) ∧ Rank.D ((y 3)-1) (((((0+(0+(y 0)))+1)+(((((0+(y 1))+(y 2))+((y 3)-1))+(y 4))+(y 5)))-((((0+(y 2))+((y 3)-1))+(y 4))+(y 5)))-((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2))) ∧ Rank.D (y 4) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2))+((0+(y 4))+(y 5))-1-(((0+((y 3)-1))+(y 4))+(y 5))) ∧ (0 ≤ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2)))+((y 4)/2))) ∧ (((0+(y 4))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2))+((((y 3)-1)+1)/2))+((y 4)/2)) (y 5) 0 ((y 4)+(y 5)) ((y 4)+(y 5)) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2))+((((y 3)-1)+1)/2)) (y 4) (y 5) (((y 3)-1)+((y 4)+(y 5))) (((y 3)-1)+((y 4)+(y 5))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2)) ((y 3)-1) ((y 4)+(y 5)) (((y 0)+(1+((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5)))))))-((y 2)+(((y 3)-1)+((y 4)+(y 5))))) ((y 2)+(((y 3)-1)+((y 4)+(y 5)))) (1) ((y 3)) [((y 0)+(1+((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)+1)/2)) (y 2) (((y 3)-1)+((y 4)+(y 5))) ((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5))))) ((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5))))) (-1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) (y 1) ((y 2)+(((y 3)-1)+((y 4)+(y 5)))) (y 5) (y 5) (1) ((y 1)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5)))))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5)))))+1) = ((y 0)+(1+((y 1)+((y 2)+(((y 3)-1)+((y 4)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run6_11 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 3 y)) (ht : (steps 0 6 q11).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 3)-1) (((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+(((0+(y 0))+(y 1))+(y 2)))+2)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(0+((y 5)-1)))) ∧ Rank.D ((y 4)-1) (((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ (0 ≤ (((((0+(((0+(y 0))+(y 1))+(y 2)))+3)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)-1)/2))) ∧ (((((0+(((0+(y 0))+(y 1))+(y 2)))+3)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,_⟩ := g
 have r2 := takeStep ((((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 ((((y 0)+((y 1)+(y 2)))+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) (0) ((y 5)) [(((y 0)+((y 1)+(y 2)))+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (startRun _)
 have r1 := takeStep (((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2)) ((y 4)-1) ((y 5)-1) ((((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 4)) [(((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1) ((y 3)-1) (((y 4)-1)+((y 5)-1)) ((((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-((y 5)-1)) ((y 5)-1) (-1) ((y 3)) [(((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 3 y (by decide)]
 have aeq : cut (block 0 3 y)+1 = (((y 0)/2)+(((y 1)/2)+(((y 2)/2)+1))) := by
   change cut [(y 0),(y 1),(y 2)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1),(y 2)]+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) 3)
 have ex (z : Int) : I z 3 = [(0:Int)+z,(1:Int)+z,(2:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 2+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_12 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q12).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 1)-1) (((0+(0+((y 0)/2)))+1)+(((((0+((y 1)-1))+(y 2))+((y 3)-1))+((y 4)-1))+(y 5))-1-((((0+(0+(y 0)))+1)+(((((0+((y 1)-1))+(y 2))+((y 3)-1))+((y 4)-1))+(y 5)))-(0+(y 5)))) ∧ Rank.D (y 2) (((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2))+((((0+(y 2))+((y 3)-1))+((y 4)-1))+(y 5))-1-(((((0+((y 1)-1))+(y 2))+((y 3)-1))+((y 4)-1))+(y 5))) ∧ Rank.D ((y 3)-1) (((((0+(0+(y 0)))+3)+(((((0+((y 1)-1))+(y 2))+((y 3)-1))+((y 4)-1))+(y 5)))-((((0+(y 2))+((y 3)-1))+((y 4)-1))+(y 5)))-((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2))+((0+((y 4)-1))+(y 5))-1-((((0+(0+(y 0)))+2)+(((((0+((y 1)-1))+(y 2))+((y 3)-1))+((y 4)-1))+(y 5)))-((0+((y 4)-1))+(y 5)))) ∧ (0 ≤ ((((0+((y 3)-1))+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2)))+(((y 4)-1)/2))) ∧ ((((0+((y 3)-1))+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((((y 3)-1)+1)/2)))+(((y 4)-1)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((((y 3)-1)+1)/2))+(((y 4)-1)/2)) (y 5) 0 (((y 3)-1)+(((y 4)-1)+(y 5))) (((y 3)-1)+(((y 4)-1)+(y 5))) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((((y 3)-1)+1)/2)) ((y 4)-1) (y 5) (((y 0)+(2+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))-(((y 4)-1)+(y 5))) (((y 4)-1)+(y 5)) (-1) ((y 4)) [((y 0)+(2+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2)) ((y 3)-1) (((y 4)-1)+(y 5)) (((y 0)+(3+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))-((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))) ((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))) (1) ((y 3)) [((y 0)+(3+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)-1)/2)) (y 2) (((y 3)-1)+(((y 4)-1)+(y 5))) (((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))) (((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))) (-1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) ((y 1)-1) ((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))) (((y 0)+(1+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))-(y 5)) (y 5) (-1) ((y 1)) [((y 0)+(1+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))+1) 3)
 have ex (z : Int) : I z 3 = [(0:Int)+z,(1:Int)+z,(2:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(1+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))))) by omega]
 rw [show 1+(((y 0)+0)+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(2+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))))) by omega]
 rw [show 2+(((y 0)+0)+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(3+(((y 1)-1)+((y 2)+(((y 3)-1)+(((y 4)-1)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run6_13 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q13).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 1) ((0+((y 5)-1))-((0+(0+((y 0)/2)))+1)) ∧ Rank.D (y 2) (((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2))+((((0+(y 2))+(y 3))+((y 4)-1))+((y 5)-1))-1-(((((0+(y 1))+(y 2))+(y 3))+((y 4)-1))+((y 5)-1))) ∧ Rank.D (y 3) (((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2))+(((0+(y 3))+((y 4)-1))+((y 5)-1))-1-((((0+(y 2))+(y 3))+((y 4)-1))+((y 5)-1))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((y 3)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+(0+(y 0)))+1)+(((((0+(y 1))+(y 2))+(y 3))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ (0 ≤ (((((0+(0+(y 0)))+2)+(((((0+(y 1))+(y 2))+(y 3))+((y 4)-1))+((y 5)-1)))-(((0+(y 3))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((y 3)/2)))+(((y 4)-1)/2))) ∧ (((((0+(0+(y 0)))+2)+(((((0+(y 1))+(y 2))+(y 3))+((y 4)-1))+((y 5)-1)))-(((0+(y 3))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((y 2)/2)))+((y 3)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2))+((y 3)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 (((y 0)+(2+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))))-((y 3)+(((y 4)-1)+((y 5)-1)))) ((y 3)+(((y 4)-1)+((y 5)-1))) (0) ((y 5)) [((y 0)+(2+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2))+((y 3)/2)) ((y 4)-1) ((y 5)-1) (((y 0)+(1+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 4)) [((y 0)+(1+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)+1)/2))+((y 2)/2)) (y 3) (((y 4)-1)+((y 5)-1)) ((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))) ((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)+1)/2)) (y 2) ((y 3)+(((y 4)-1)+((y 5)-1))) ((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1))))) ((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1))))) (-1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) (y 1) ((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))) ((y 5)-1) ((y 5)-1) (1) ((y 1)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))+1) = ((y 0)+(1+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+0)+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1)))))+1) = ((y 0)+(2+((y 1)+((y 2)+((y 3)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_14 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q14).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 1)-1) (((0+(0+((y 0)/2)))+1)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+((y 5)-1))-1-((((0+(0+(y 0)))+1)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+((y 5)-1)))-(0+((y 5)-1)))) ∧ Rank.D (y 2) (((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2))+((((0+(y 2))+(y 3))+(y 4))+((y 5)-1))-1-(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+((y 5)-1))) ∧ Rank.D (y 3) (((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2))+(((0+(y 3))+(y 4))+((y 5)-1))-1-((((0+(y 2))+(y 3))+(y 4))+((y 5)-1))) ∧ Rank.D (y 4) (((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2))+((0+(y 4))+((y 5)-1))-1-(((0+(y 3))+(y 4))+((y 5)-1))) ∧ (0 ≤ (((((0+(0+(y 0)))+2)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+((y 5)-1)))-((0+(y 4))+((y 5)-1)))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2)))+((y 4)/2))) ∧ (((((0+(0+(y 0)))+2)+(((((0+((y 1)-1))+(y 2))+(y 3))+(y 4))+((y 5)-1)))-((0+(y 4))+((y 5)-1)))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)-1)/2)))+((y 2)/2)))+((y 3)/2)))+((y 4)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((y 3)/2))+((y 4)/2)) ((y 5)-1) 0 (((y 0)+(2+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))))-((y 4)+((y 5)-1))) ((y 4)+((y 5)-1)) (0) ((y 5)) [((y 0)+(2+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2))+((y 3)/2)) (y 4) ((y 5)-1) ((y 3)+((y 4)+((y 5)-1))) ((y 3)+((y 4)+((y 5)-1))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)-1)/2))+((y 2)/2)) (y 3) ((y 4)+((y 5)-1)) ((y 2)+((y 3)+((y 4)+((y 5)-1)))) ((y 2)+((y 3)+((y 4)+((y 5)-1)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)-1)/2)) (y 2) ((y 3)+((y 4)+((y 5)-1))) (((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1))))) (((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1))))) (-1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) ((y 1)-1) ((y 2)+((y 3)+((y 4)+((y 5)-1)))) (((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))))-((y 5)-1)) ((y 5)-1) (-1) ((y 1)) [((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))+1) = ((y 0)+(1+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+0)+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1)))))+1) = ((y 0)+(2+(((y 1)-1)+((y 2)+((y 3)+((y 4)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_15 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q15).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 2) ((0+(y 5))-((0+((0+((y 0)/2))+((y 1)/2)))+1)) ∧ Rank.D (y 3) (((0+(y 4))+(y 5))-((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2))) ∧ Rank.D (y 4) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+(((y 3)+1)/2))+((0+(y 4))+(y 5))-1-((((0+(y 2))+(y 3))+(y 4))+(y 5))) ∧ (0 ≤ ((((0+(y 3))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+(((y 3)+1)/2)))+((y 4)/2))) ∧ ((((0+(y 3))+(y 4))+(y 5))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)+1)/2)))+(((y 3)+1)/2)))+((y 4)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+(((y 3)+1)/2))+((y 4)/2)) (y 5) 0 ((y 3)+((y 4)+(y 5))) ((y 3)+((y 4)+(y 5))) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2))+(((y 3)+1)/2)) (y 4) (y 5) ((y 2)+((y 3)+((y 4)+(y 5)))) ((y 2)+((y 3)+((y 4)+(y 5)))) (-1) ((y 4)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)+1)/2)) (y 3) ((y 4)+(y 5)) ((y 4)+(y 5)) ((y 4)+(y 5)) (1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) (y 2) ((y 3)+((y 4)+(y 5))) (y 5) (y 5) (1) ((y 2)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run6_16 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q16).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 2)-1) (((0+((0+((y 0)/2))+((y 1)/2)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(0+((y 5)-1)))) ∧ Rank.D ((y 3)-1) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2))+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+2)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+4)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))) ∧ (0 ≤ (((((0+((0+(y 0))+(y 1)))+3)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) ∧ (((((0+((0+(y 0))+(y 1)))+3)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+(((y 2)-1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 ((((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))) (((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (0) ((y 5)) [(((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2))+(((y 3)-1)/2)) ((y 4)-1) ((y 5)-1) ((((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) (-1) ((y 4)) [(((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+(((y 2)-1)/2)) ((y 3)-1) (((y 4)-1)+((y 5)-1)) ((((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 3)) [(((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) ((y 2)-1) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) ((((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-((y 5)-1)) ((y 5)-1) (-1) ((y 2)) [(((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1)]+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) 4)
 have ex (z : Int) : I z 4 = [(0:Int)+z,(1:Int)+z,(2:Int)+z,(3:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 2+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 3+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_17 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 2 y)) (ht : (steps 0 6 q17).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 2)-1) (((((0+((0+(y 0))+(y 1)))+2)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((y 0)/2))+((y 1)/2)))+1)) ∧ Rank.D ((y 3)-1) (((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+((((y 2)-1)+1)/2))+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+4)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ Rank.D ((y 4)-1) (((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+((((y 2)-1)+1)/2)))+(((y 3)-1)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+((0+(y 0))+(y 1)))+1)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(0+((y 5)-1)))) ∧ (0 ≤ (((((0+((0+(y 0))+(y 1)))+3)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+((((y 2)-1)+1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) ∧ (((((0+((0+(y 0))+(y 1)))+3)+((((0+((y 2)-1))+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+((0+((0+((y 0)/2))+((y 1)/2)))+1))+((((y 2)-1)+1)/2)))+(((y 3)-1)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 0)/2)+((y 1)/2))+1)+((((y 2)-1)+1)/2))+(((y 3)-1)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 ((((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) (0) ((y 5)) [(((y 0)+(y 1))+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 0)/2)+((y 1)/2))+1)+((((y 2)-1)+1)/2))+(((y 3)-1)/2)) ((y 4)-1) ((y 5)-1) ((((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-((y 5)-1)) ((y 5)-1) (-1) ((y 4)) [(((y 0)+(y 1))+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 0)/2)+((y 1)/2))+1)+((((y 2)-1)+1)/2)) ((y 3)-1) (((y 4)-1)+((y 5)-1)) ((((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 3)) [(((y 0)+(y 1))+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+((y 1)/2))+1) ((y 2)-1) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) ((((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))-(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))) (((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (1) ((y 2)) [(((y 0)+(y 1))+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 2 y (by decide)]
 have aeq : cut (block 0 2 y)+1 = (((y 0)/2)+(((y 1)/2)+1)) := by
   change cut [(y 0),(y 1)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1)]+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) 4)
 have ex (z : Int) : I z 4 = [(0:Int)+z,(1:Int)+z,(2:Int)+z,(3:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(1+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(2+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 2+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(3+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 3+(((y 0)+((y 1)+0))+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))+1) = ((y 0)+((y 1)+(4+(((y 2)-1)+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_18 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 3 y)) (ht : (steps 0 6 q18).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D ((y 3)-1) (((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1))-1-((((0+(((0+(y 0))+(y 1))+(y 2)))+1)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(0+((y 5)-1)))) ∧ Rank.D ((y 4)-1) (((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2))+((0+((y 4)-1))+((y 5)-1))-1-((((0+(((0+(y 0))+(y 1))+(y 2)))+3)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((y 4)-1))+((y 5)-1)))) ∧ (0 ≤ (((((0+(((0+(y 0))+(y 1))+(y 2)))+2)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)-1)/2))) ∧ (((((0+(((0+(y 0))+(y 1))+(y 2)))+2)+(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-(((0+((y 3)-1))+((y 4)-1))+((y 5)-1)))-((0+((0+((0+(((0+((y 0)/2))+((y 1)/2))+((y 2)/2)))+1))+(((y 3)-1)/2)))+(((y 4)-1)/2))) < ((y 5)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,_⟩ := g
 have r2 := takeStep ((((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2))+(((y 4)-1)/2)) ((y 5)-1) 0 ((((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-(((y 3)-1)+(((y 4)-1)+((y 5)-1)))) (((y 3)-1)+(((y 4)-1)+((y 5)-1))) (0) ((y 5)) [(((y 0)+((y 1)+(y 2)))+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (startRun _)
 have r1 := takeStep (((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1)+(((y 3)-1)/2)) ((y 4)-1) ((y 5)-1) ((((y 0)+((y 1)+(y 2)))+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-(((y 4)-1)+((y 5)-1))) (((y 4)-1)+((y 5)-1)) (-1) ((y 4)) [(((y 0)+((y 1)+(y 2)))+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 0)/2)+(((y 1)/2)+((y 2)/2)))+1) ((y 3)-1) (((y 4)-1)+((y 5)-1)) ((((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))-((y 5)-1)) ((y 5)-1) (-1) ((y 3)) [(((y 0)+((y 1)+(y 2)))+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 3 y (by decide)]
 have aeq : cut (block 0 3 y)+1 = (((y 0)/2)+(((y 1)/2)+(((y 2)/2)+1))) := by
   change cut [(y 0),(y 1),(y 2)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0),(y 1),(y 2)]+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) 3)
 have ex (z : Int) : I z 3 = [(0:Int)+z,(1:Int)+z,(2:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(1+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 1+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(2+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 rw [show 2+(((y 0)+((y 1)+((y 2)+0)))+(((y 3)-1)+(((y 4)-1)+((y 5)-1)))+1) = ((y 0)+((y 1)+((y 2)+(3+(((y 3)-1)+(((y 4)-1)+((y 5)-1))))))) by omega]
 all_goals ac_rfl
theorem run6_19 (y : X) (h : Short 6 (block 0 6 y))
 (ha : Alpha (block 0 1 y)) (ht : (steps 0 6 q19).holds y) : HZ (block 0 6 y) := by
 have b : ∀ i, i < 6 → 2 ≤ y (0+i) ∧ y (0+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 0) ∧ (y 0) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 1) ∧ (y 1) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 2) ∧ (y 2) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 5 (by decide)
 clear h b
 have g : Rank.D (y 1) ((0+(y 5))-((0+(0+((y 0)/2)))+1)) ∧ Rank.D ((y 2)-1) (((((0+(0+(y 0)))+1)+(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2))) ∧ Rank.D (y 3) (((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2))+(((0+(y 3))+((y 4)-1))+(y 5))-1-((((0+((y 2)-1))+(y 3))+((y 4)-1))+(y 5))) ∧ Rank.D ((y 4)-1) (((((0+(0+(y 0)))+2)+(((((0+(y 1))+((y 2)-1))+(y 3))+((y 4)-1))+(y 5)))-(((0+(y 3))+((y 4)-1))+(y 5)))-((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2))) ∧ (0 ≤ (((0+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2)))+((((y 4)-1)+1)/2))) ∧ (((0+((y 4)-1))+(y 5))-((0+((0+((0+((0+((0+(0+((y 0)/2)))+1))+(((y 1)+1)/2)))+((((y 2)-1)+1)/2)))+((y 3)/2)))+((((y 4)-1)+1)/2))) < (y 5)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep (((((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2))+((y 3)/2))+((((y 4)-1)+1)/2)) (y 5) 0 (((y 4)-1)+(y 5)) (((y 4)-1)+(y 5)) (0) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep ((((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2))+((y 3)/2)) ((y 4)-1) (y 5) (((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))-((y 3)+(((y 4)-1)+(y 5)))) ((y 3)+(((y 4)-1)+(y 5))) (1) ((y 4)) [((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep (((((y 0)/2)+1)+(((y 1)+1)/2))+((((y 2)-1)+1)/2)) (y 3) (((y 4)-1)+(y 5)) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (-1) ((y 3)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep ((((y 0)/2)+1)+(((y 1)+1)/2)) ((y 2)-1) ((y 3)+(((y 4)-1)+(y 5))) (((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))-((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))) ((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))) (1) ((y 2)) [((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep (((y 0)/2)+1) (y 1) (((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))) (y 5) (y 5) (1) ((y 1)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 0 6 1 y (by decide)]
 have aeq : cut (block 0 1 y)+1 = (((y 0)/2)+1) := by
   change cut [(y 0)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 0)]+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 0)+0)+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(1+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))))) by omega]
 rw [show 1+(((y 0)+0)+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5)))))+1) = ((y 0)+(2+((y 1)+(((y 2)-1)+((y 3)+(((y 4)-1)+(y 5))))))) by omega]
 all_goals ac_rfl
theorem run7_1 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 3 y)) (ht : (steps 3 7 q1).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D (y 6) ((0+(y 9))-((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1)) ∧ Rank.D (y 7) (((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2))+(((0+(y 7))+(y 8))+(y 9))-1-((((0+(y 6))+(y 7))+(y 8))+(y 9))) ∧ Rank.D (y 8) (((0+(y 8))+(y 9))-((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+((y 7)/2))) ∧ (0 ≤ ((((0+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+((y 7)/2)))+(((y 8)+1)/2))) ∧ ((((0+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+((y 7)/2)))+(((y 8)+1)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2))+((y 7)/2))+(((y 8)+1)/2)) (y 9) 0 ((y 7)+((y 8)+(y 9))) ((y 7)+((y 8)+(y 9))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2))+((y 7)/2)) (y 8) (y 9) ((y 8)+(y 9)) ((y 8)+(y 9)) (1) ((y 8)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2)) (y 7) ((y 8)+(y 9)) ((y 6)+((y 7)+((y 8)+(y 9)))) ((y 6)+((y 7)+((y 8)+(y 9)))) (-1) ((y 7)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1) (y 6) ((y 7)+((y 8)+(y 9))) (y 9) (y 9) (1) ((y 6)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 3 y (by decide)]
 have aeq : cut (block 3 3 y)+1 = (((y 3)/2)+(((y 4)/2)+(((y 5)/2)+1))) := by
   change cut [(y 3),(y 4),(y 5)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run7_5 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 2 y)) (ht : (steps 3 7 q5).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D (y 5) ((0+(y 9))-((0+((0+((y 3)/2))+((y 4)/2)))+1)) ∧ Rank.D ((y 6)-1) (((((0+((0+(y 3))+(y 4)))+2)+(((((0+(y 5))+((y 6)-1))+(y 7))+((y 8)-1))+(y 9)))-(((((0+(y 5))+((y 6)-1))+(y 7))+((y 8)-1))+(y 9)))-((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2))) ∧ Rank.D (y 7) (((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+((((y 6)-1)+1)/2))+(((0+(y 7))+((y 8)-1))+(y 9))-1-((((0+((y 6)-1))+(y 7))+((y 8)-1))+(y 9))) ∧ Rank.D ((y 8)-1) (((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+((((y 6)-1)+1)/2)))+((y 7)/2))+((0+((y 8)-1))+(y 9))-1-((((0+((0+(y 3))+(y 4)))+1)+(((((0+(y 5))+((y 6)-1))+(y 7))+((y 8)-1))+(y 9)))-((0+((y 8)-1))+(y 9)))) ∧ (0 ≤ ((((0+(y 7))+((y 8)-1))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+((((y 6)-1)+1)/2)))+((y 7)/2)))+(((y 8)-1)/2))) ∧ ((((0+(y 7))+((y 8)-1))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+((((y 6)-1)+1)/2)))+((y 7)/2)))+(((y 8)-1)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep ((((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+((((y 6)-1)+1)/2))+((y 7)/2))+(((y 8)-1)/2)) (y 9) 0 ((y 7)+(((y 8)-1)+(y 9))) ((y 7)+(((y 8)-1)+(y 9))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep (((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+((((y 6)-1)+1)/2))+((y 7)/2)) ((y 8)-1) (y 9) ((((y 3)+(y 4))+(1+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))-(((y 8)-1)+(y 9))) (((y 8)-1)+(y 9)) (-1) ((y 8)) [(((y 3)+(y 4))+(1+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep ((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+((((y 6)-1)+1)/2)) (y 7) (((y 8)-1)+(y 9)) (((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))) (((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))) (-1) ((y 7)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2)) ((y 6)-1) ((y 7)+(((y 8)-1)+(y 9))) ((((y 3)+(y 4))+(2+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))-((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))) ((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9))))) (1) ((y 6)) [(((y 3)+(y 4))+(2+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+((y 4)/2))+1) (y 5) (((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))) (y 9) (y 9) (1) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 2 y (by decide)]
 have aeq : cut (block 3 2 y)+1 = (((y 3)/2)+(((y 4)/2)+1)) := by
   change cut [(y 3),(y 4)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 3),(y 4)]+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 3)+((y 4)+0))+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))+1) = ((y 3)+((y 4)+(1+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))) by omega]
 rw [show 1+(((y 3)+((y 4)+0))+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))+1) = ((y 3)+((y 4)+(2+((y 5)+(((y 6)-1)+((y 7)+(((y 8)-1)+(y 9)))))))) by omega]
 all_goals ac_rfl
theorem run7_9 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 3 y)) (ht : (steps 3 7 q9).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D ((y 6)-1) (((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1)+((((0+((y 6)-1))+((y 7)-1))+(y 8))+(y 9))-1-((((0+(((0+(y 3))+(y 4))+(y 5)))+1)+((((0+((y 6)-1))+((y 7)-1))+(y 8))+(y 9)))-(0+(y 9)))) ∧ Rank.D ((y 7)-1) (((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2))+(((0+((y 7)-1))+(y 8))+(y 9))-1-((((0+(((0+(y 3))+(y 4))+(y 5)))+2)+((((0+((y 6)-1))+((y 7)-1))+(y 8))+(y 9)))-((0+(y 8))+(y 9)))) ∧ Rank.D (y 8) (((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2))+((0+(y 8))+(y 9))-1-((((0+((y 6)-1))+((y 7)-1))+(y 8))+(y 9))) ∧ (0 ≤ ((((0+((y 7)-1))+(y 8))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2)))+((y 8)/2))) ∧ ((((0+((y 7)-1))+(y 8))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2)))+((y 8)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2))+(((y 7)-1)/2))+((y 8)/2)) (y 9) 0 (((y 7)-1)+((y 8)+(y 9))) (((y 7)-1)+((y 8)+(y 9))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2))+(((y 7)-1)/2)) (y 8) (y 9) (((y 6)-1)+(((y 7)-1)+((y 8)+(y 9)))) (((y 6)-1)+(((y 7)-1)+((y 8)+(y 9)))) (-1) ((y 8)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2)) ((y 7)-1) ((y 8)+(y 9)) ((((y 3)+((y 4)+(y 5)))+(2+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))))-((y 8)+(y 9))) ((y 8)+(y 9)) (-1) ((y 7)) [(((y 3)+((y 4)+(y 5)))+(2+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1) ((y 6)-1) (((y 7)-1)+((y 8)+(y 9))) ((((y 3)+((y 4)+(y 5)))+(1+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))))-(y 9)) (y 9) (-1) ((y 6)) [(((y 3)+((y 4)+(y 5)))+(1+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 3 y (by decide)]
 have aeq : cut (block 3 3 y)+1 = (((y 3)/2)+(((y 4)/2)+(((y 5)/2)+1))) := by
   change cut [(y 3),(y 4),(y 5)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 3),(y 4),(y 5)]+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))+1) = ((y 3)+((y 4)+((y 5)+(1+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9)))))))) by omega]
 rw [show 1+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9))))+1) = ((y 3)+((y 4)+((y 5)+(2+(((y 6)-1)+(((y 7)-1)+((y 8)+(y 9)))))))) by omega]
 all_goals ac_rfl
theorem run7_16 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 3 y)) (ht : (steps 3 7 q16).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D ((y 6)-1) (((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1))-1-((((0+(((0+(y 3))+(y 4))+(y 5)))+1)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-(0+((y 9)-1)))) ∧ Rank.D ((y 7)-1) (((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2))+(((0+((y 7)-1))+((y 8)-1))+((y 9)-1))-1-((((0+(((0+(y 3))+(y 4))+(y 5)))+2)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-((0+((y 8)-1))+((y 9)-1)))) ∧ Rank.D ((y 8)-1) (((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2))+((0+((y 8)-1))+((y 9)-1))-1-((((0+(((0+(y 3))+(y 4))+(y 5)))+4)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-(((0+((y 7)-1))+((y 8)-1))+((y 9)-1)))) ∧ (0 ≤ (((((0+(((0+(y 3))+(y 4))+(y 5)))+3)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2)))+(((y 8)-1)/2))) ∧ (((((0+(((0+(y 3))+(y 4))+(y 5)))+3)+((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-((((0+((y 6)-1))+((y 7)-1))+((y 8)-1))+((y 9)-1)))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)-1)/2)))+(((y 7)-1)/2)))+(((y 8)-1)/2))) < ((y 9)-1)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2))+(((y 7)-1)/2))+(((y 8)-1)/2)) ((y 9)-1) 0 ((((y 3)+((y 4)+(y 5)))+(3+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))-(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))) (((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1)))) (0) ((y 9)) [(((y 3)+((y 4)+(y 5)))+(3+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2))+(((y 7)-1)/2)) ((y 8)-1) ((y 9)-1) ((((y 3)+((y 4)+(y 5)))+(4+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))-(((y 7)-1)+(((y 8)-1)+((y 9)-1)))) (((y 7)-1)+(((y 8)-1)+((y 9)-1))) (-1) ((y 8)) [(((y 3)+((y 4)+(y 5)))+(4+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)-1)/2)) ((y 7)-1) (((y 8)-1)+((y 9)-1)) ((((y 3)+((y 4)+(y 5)))+(2+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))-(((y 8)-1)+((y 9)-1))) (((y 8)-1)+((y 9)-1)) (-1) ((y 7)) [(((y 3)+((y 4)+(y 5)))+(2+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1) ((y 6)-1) (((y 7)-1)+(((y 8)-1)+((y 9)-1))) ((((y 3)+((y 4)+(y 5)))+(1+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))-((y 9)-1)) ((y 9)-1) (-1) ((y 6)) [(((y 3)+((y 4)+(y 5)))+(1+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 3 y (by decide)]
 have aeq : cut (block 3 3 y)+1 = (((y 3)/2)+(((y 4)/2)+(((y 5)/2)+1))) := by
   change cut [(y 3),(y 4),(y 5)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 3),(y 4),(y 5)]+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))+1) 4)
 have ex (z : Int) : I z 4 = [(0:Int)+z,(1:Int)+z,(2:Int)+z,(3:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))+1) = ((y 3)+((y 4)+((y 5)+(1+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1)))))))) by omega]
 rw [show 1+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))+1) = ((y 3)+((y 4)+((y 5)+(2+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1)))))))) by omega]
 rw [show 2+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))+1) = ((y 3)+((y 4)+((y 5)+(3+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1)))))))) by omega]
 rw [show 3+(((y 3)+((y 4)+((y 5)+0)))+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1))))+1) = ((y 3)+((y 4)+((y 5)+(4+(((y 6)-1)+(((y 7)-1)+(((y 8)-1)+((y 9)-1)))))))) by omega]
 all_goals ac_rfl
theorem run7_20 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 2 y)) (ht : (steps 3 7 q20).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D (y 5) ((0+(y 9))-((0+((0+((y 3)/2))+((y 4)/2)))+1)) ∧ Rank.D (y 6) (((0+(y 8))+(y 9))-((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2))) ∧ Rank.D (y 7) (((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+(((y 6)+1)/2))+(((0+(y 7))+(y 8))+(y 9))-1-(((((0+(y 5))+(y 6))+(y 7))+(y 8))+(y 9))) ∧ Rank.D (y 8) ((((0+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+(((y 6)+1)/2)))+((y 7)/2))) ∧ (0 ≤ (((((0+(y 6))+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+(((y 6)+1)/2)))+((y 7)/2)))+(((y 8)+1)/2))) ∧ (((((0+(y 6))+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)+1)/2)))+(((y 6)+1)/2)))+((y 7)/2)))+(((y 8)+1)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep ((((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+(((y 6)+1)/2))+((y 7)/2))+(((y 8)+1)/2)) (y 9) 0 ((y 6)+((y 7)+((y 8)+(y 9)))) ((y 6)+((y 7)+((y 8)+(y 9)))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep (((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+(((y 6)+1)/2))+((y 7)/2)) (y 8) (y 9) ((y 7)+((y 8)+(y 9))) ((y 7)+((y 8)+(y 9))) (1) ((y 8)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep ((((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2))+(((y 6)+1)/2)) (y 7) ((y 8)+(y 9)) ((y 5)+((y 6)+((y 7)+((y 8)+(y 9))))) ((y 5)+((y 6)+((y 7)+((y 8)+(y 9))))) (-1) ((y 7)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+((y 4)/2))+1)+(((y 5)+1)/2)) (y 6) ((y 7)+((y 8)+(y 9))) ((y 8)+(y 9)) ((y 8)+(y 9)) (1) ((y 6)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+((y 4)/2))+1) (y 5) ((y 6)+((y 7)+((y 8)+(y 9)))) (y 9) (y 9) (1) ((y 5)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 2 y (by decide)]
 have aeq : cut (block 3 2 y)+1 = (((y 3)/2)+(((y 4)/2)+1)) := by
   change cut [(y 3),(y 4)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 exact .refl []
theorem run7_21 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 3 y)) (ht : (steps 3 7 q21).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D (y 6) ((0+(y 9))-((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1)) ∧ Rank.D (y 7) (((0+((y 8)-1))+(y 9))-((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2))) ∧ Rank.D ((y 8)-1) (((((0+(((0+(y 3))+(y 4))+(y 5)))+1)+((((0+(y 6))+(y 7))+((y 8)-1))+(y 9)))-((((0+(y 6))+(y 7))+((y 8)-1))+(y 9)))-((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+(((y 7)+1)/2))) ∧ (0 ≤ ((((0+(y 7))+((y 8)-1))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+(((y 7)+1)/2)))+((((y 8)-1)+1)/2))) ∧ ((((0+(y 7))+((y 8)-1))+(y 9))-((0+((0+((0+((0+(((0+((y 3)/2))+((y 4)/2))+((y 5)/2)))+1))+(((y 6)+1)/2)))+(((y 7)+1)/2)))+((((y 8)-1)+1)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,_⟩ := g
 have r3 := takeStep (((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2))+(((y 7)+1)/2))+((((y 8)-1)+1)/2)) (y 9) 0 ((y 7)+(((y 8)-1)+(y 9))) ((y 7)+(((y 8)-1)+(y 9))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (startRun _)
 have r2 := takeStep ((((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2))+(((y 7)+1)/2)) ((y 8)-1) (y 9) ((((y 3)+((y 4)+(y 5)))+(1+((y 6)+((y 7)+(((y 8)-1)+(y 9))))))-((y 6)+((y 7)+(((y 8)-1)+(y 9))))) ((y 6)+((y 7)+(((y 8)-1)+(y 9)))) (1) ((y 8)) [(((y 3)+((y 4)+(y 5)))+(1+((y 6)+((y 7)+(((y 8)-1)+(y 9))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1)+(((y 6)+1)/2)) (y 7) (((y 8)-1)+(y 9)) (((y 8)-1)+(y 9)) (((y 8)-1)+(y 9)) (1) ((y 7)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+(((y 4)/2)+((y 5)/2)))+1) (y 6) ((y 7)+(((y 8)-1)+(y 9))) (y 9) (y 9) (1) ((y 6)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 3 y (by decide)]
 have aeq : cut (block 3 3 y)+1 = (((y 3)/2)+(((y 4)/2)+(((y 5)/2)+1))) := by
   change cut [(y 3),(y 4),(y 5)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 3),(y 4),(y 5)]+((y 6)+((y 7)+(((y 8)-1)+(y 9))))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 3)+((y 4)+((y 5)+0)))+((y 6)+((y 7)+(((y 8)-1)+(y 9))))+1) = ((y 3)+((y 4)+((y 5)+(1+((y 6)+((y 7)+(((y 8)-1)+(y 9)))))))) by omega]
 all_goals ac_rfl
theorem run7_22 (y : X) (h : Short 7 (block 3 7 y))
 (ha : Alpha (block 3 2 y)) (ht : (steps 3 7 q22).holds y) : HZ (block 3 7 y) := by
 have b : ∀ i, i < 7 → 2 ≤ y (3+i) ∧ y (3+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 have b0 : 2 ≤ (y 3) ∧ (y 3) ≤ 12 := b 0 (by decide)
 have b1 : 2 ≤ (y 4) ∧ (y 4) ≤ 12 := b 1 (by decide)
 have b2 : 2 ≤ (y 5) ∧ (y 5) ≤ 12 := b 2 (by decide)
 have b3 : 2 ≤ (y 6) ∧ (y 6) ≤ 12 := b 3 (by decide)
 have b4 : 2 ≤ (y 7) ∧ (y 7) ≤ 12 := b 4 (by decide)
 have b5 : 2 ≤ (y 8) ∧ (y 8) ≤ 12 := b 5 (by decide)
 have b6 : 2 ≤ (y 9) ∧ (y 9) ≤ 12 := b 6 (by decide)
 clear h b
 have g : Rank.D ((y 5)-1) (((0+((0+((y 3)/2))+((y 4)/2)))+1)+(((((0+((y 5)-1))+((y 6)-1))+(y 7))+(y 8))+(y 9))-1-((((0+((0+(y 3))+(y 4)))+1)+(((((0+((y 5)-1))+((y 6)-1))+(y 7))+(y 8))+(y 9)))-(0+(y 9)))) ∧ Rank.D ((y 6)-1) (((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)-1)/2))+((((0+((y 6)-1))+(y 7))+(y 8))+(y 9))-1-((((0+((0+(y 3))+(y 4)))+2)+(((((0+((y 5)-1))+((y 6)-1))+(y 7))+(y 8))+(y 9)))-((0+(y 8))+(y 9)))) ∧ Rank.D (y 7) (((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)-1)/2)))+(((y 6)-1)/2))+(((0+(y 7))+(y 8))+(y 9))-1-(((((0+((y 5)-1))+((y 6)-1))+(y 7))+(y 8))+(y 9))) ∧ Rank.D (y 8) (((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)-1)/2)))+(((y 6)-1)/2)))+((y 7)/2))+((0+(y 8))+(y 9))-1-((((0+((y 6)-1))+(y 7))+(y 8))+(y 9))) ∧ (0 ≤ ((((0+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)-1)/2)))+(((y 6)-1)/2)))+((y 7)/2)))+((y 8)/2))) ∧ ((((0+(y 7))+(y 8))+(y 9))-((0+((0+((0+((0+((0+((0+((y 3)/2))+((y 4)/2)))+1))+(((y 5)-1)/2)))+(((y 6)-1)/2)))+((y 7)/2)))+((y 8)/2))) < (y 9)) ∧ (0:Int) ≤ 0 := ht.2
 clear ht
 simp only [Int.zero_add,Int.add_assoc] at g
 obtain ⟨g0,g1,g2,g3,g4,_⟩ := g
 have r4 := takeStep ((((((((y 3)/2)+((y 4)/2))+1)+(((y 5)-1)/2))+(((y 6)-1)/2))+((y 7)/2))+((y 8)/2)) (y 9) 0 ((y 7)+((y 8)+(y 9))) ((y 7)+((y 8)+(y 9))) (0) ((y 9)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g4)
   (startRun _)
 have r3 := takeStep (((((((y 3)/2)+((y 4)/2))+1)+(((y 5)-1)/2))+(((y 6)-1)/2))+((y 7)/2)) (y 8) (y 9) (((y 6)-1)+((y 7)+((y 8)+(y 9)))) (((y 6)-1)+((y 7)+((y 8)+(y 9)))) (-1) ((y 8)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g3)
   (by simp [K, Int.add_assoc] at r4 ⊢;exact r4)
 have r2 := takeStep ((((((y 3)/2)+((y 4)/2))+1)+(((y 5)-1)/2))+(((y 6)-1)/2)) (y 7) ((y 8)+(y 9)) (((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9))))) (((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9))))) (-1) ((y 7)) []
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g2)
   (by simp [K, Int.add_assoc] at r3 ⊢;exact r3)
 have r1 := takeStep (((((y 3)/2)+((y 4)/2))+1)+(((y 5)-1)/2)) ((y 6)-1) ((y 7)+((y 8)+(y 9))) ((((y 3)+(y 4))+(2+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))-((y 8)+(y 9))) ((y 8)+(y 9)) (-1) ((y 6)) [(((y 3)+(y 4))+(2+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g1)
   (by simp [K, Int.add_assoc] at r2 ⊢;exact r2)
 have r0 := takeStep ((((y 3)/2)+((y 4)/2))+1) ((y 5)-1) (((y 6)-1)+((y 7)+((y 8)+(y 9)))) ((((y 3)+(y 4))+(1+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))-(y 9)) (y 9) (-1) ((y 5)) [(((y 3)+(y 4))+(1+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))]
   (by omega) (by omega) (by simp only [List.length_cons,List.length_nil,Int.natCast_zero,Int.natCast_succ];omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp only [Guard, K, Int.add_assoc, Int.add_zero, show (1:Int) ≠ -1 by decide, show (-1:Int) ≠ 1 by decide,show (0:Int) ≠ 1 by decide,show (0:Int) ≠ -1 by decide, if_pos,if_neg,true_and]; exact g0)
   (by simp [K, Int.add_assoc] at r1 ⊢;exact r1)
 rw [blockSplit 3 7 2 y (by decide)]
 have aeq : cut (block 3 2 y)+1 = (((y 3)/2)+(((y 4)/2)+1)) := by
   change cut [(y 3),(y 4)]+1 = _;simp [cut,Int.add_assoc]
 simp only [Int.add_assoc] at r0; rw [← aeq] at r0
 refine endRun ha r0 (by shuffle) ?_
 change _root_.List.Perm _ (I (total [(y 3),(y 4)]+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [total,List.cons_append,List.nil_append]
 apply List.perm_iff_count.mpr; intro z
 simp only [List.count_cons,List.count_nil]
 rw [show 0+(((y 3)+((y 4)+0))+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))+1) = ((y 3)+((y 4)+(1+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))) by omega]
 rw [show 1+(((y 3)+((y 4)+0))+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))+1) = ((y 3)+((y 4)+(2+(((y 5)-1)+(((y 6)-1)+((y 7)+((y 8)+(y 9)))))))) by omega]
 all_goals ac_rfl
end Spider.Pack
