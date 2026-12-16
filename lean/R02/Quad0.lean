import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_1_1_1 : Box4 [1, 1, 1, 1] 1 0 := smallProof [1, 1, 1, 1] [[1], [2], [3], [4]] (by decide +kernel)
theorem b_1_1_1_2 : Box4 [1, 1, 1, 2] 2 0 := smallProof [1, 1, 1, 2] [[4], [3], [5], [2, 1]] (by decide +kernel)
theorem b_1_1_1_3 : Box4 [1, 1, 1, 3] 3 0 := smallProof [1, 1, 1, 3] [[5], [4], [6], [3, 1, 2]] (by decide +kernel)
theorem b_1_1_1_4 : Box4 [1, 1, 1, 4] 4 0 := smallProof [1, 1, 1, 4] [[6], [5], [7], [4, 1, 3, 2]] (by decide +kernel)
theorem b_1_1_1_5 : Box4 [1, 1, 1, 5] 5 0 := smallProof [1, 1, 1, 5] [[7], [6], [8], [5, 1, 4, 2, 3]] (by decide +kernel)
theorem b_1_1_1_6 : Box4 [1, 1, 1, 6] 6 0 := smallProof [1, 1, 1, 6] [[8], [7], [9], [6, 1, 5, 2, 4, 3]] (by decide +kernel)
theorem b_1_1_1_7 : Box4 [1, 1, 1, 7] 7 0 := smallProof [1, 1, 1, 7] [[9], [8], [10], [7, 1, 6, 2, 5, 3, 4]] (by decide +kernel)
theorem b_1_1_1_8 : Box4 [1, 1, 1, 8] 8 0 := smallProof [1, 1, 1, 8] [[10], [9], [11], [8, 1, 7, 2, 6, 3, 5, 4]] (by decide +kernel)
theorem b_1_1_1_9 : Box4 [1, 1, 1, 9] 9 0 := smallProof [1, 1, 1, 9] [[11], [10], [12], [9, 1, 8, 2, 7, 3, 6, 4, 5]] (by decide +kernel)
theorem b_1_1_1_10 : Box4 [1, 1, 1, 10] 10 0 := smallProof [1, 1, 1, 10] [[12], [11], [13], [10, 1, 9, 2, 8, 3, 7, 4, 6, 5]] (by decide +kernel)
theorem b_1_1_1_11 : Box4 [1, 1, 1, 11] 11 0 := smallProof [1, 1, 1, 11] [[13], [12], [14], [11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6]] (by decide +kernel)
theorem b_1_1_1_12 : Box4 [1, 1, 1, 12] 12 0 := smallProof [1, 1, 1, 12] [[14], [13], [15], [12, 1, 11, 2, 10, 3, 9, 4, 8, 5, 7, 6]] (by decide +kernel)
theorem b_1_1_1 : Box4 [1, 1, 1] 1 1 := by
 apply pushBox b_1_1_1_1
 apply pushBox b_1_1_1_2
 apply pushBox b_1_1_1_3
 apply pushBox b_1_1_1_4
 apply pushBox b_1_1_1_5
 apply pushBox b_1_1_1_6
 apply pushBox b_1_1_1_7
 apply pushBox b_1_1_1_8
 apply pushBox b_1_1_1_9
 apply pushBox b_1_1_1_10
 apply pushBox b_1_1_1_11
 apply pushBox b_1_1_1_12
 exact stopBox
theorem b_1_1_2_2 : Box4 [1, 1, 2, 2] 2 0 := smallProof [1, 1, 2, 2] [[5], [6], [4, 1], [2, 3]] (by decide +kernel)
theorem b_1_1_2_3 : Box4 [1, 1, 2, 3] 3 0 := smallProof [1, 1, 2, 3] [[6], [7], [5, 1], [3, 2, 4]] (by decide +kernel)
theorem b_1_1_2_4 : Box4 [1, 1, 2, 4] 4 0 := smallProof [1, 1, 2, 4] [[7], [8], [6, 1], [4, 3, 5, 2]] (by decide +kernel)
theorem b_1_1_2_5 : Box4 [1, 1, 2, 5] 5 0 := smallProof [1, 1, 2, 5] [[8], [9], [7, 1], [5, 2, 6, 4, 3]] (by decide +kernel)
theorem b_1_1_2_6 : Box4 [1, 1, 2, 6] 6 0 := smallProof [1, 1, 2, 6] [[9], [10], [8, 1], [6, 2, 7, 4, 5, 3]] (by decide +kernel)
theorem b_1_1_2_7 : Box4 [1, 1, 2, 7] 7 0 := smallProof [1, 1, 2, 7] [[10], [11], [9, 1], [7, 2, 8, 4, 5, 3, 6]] (by decide +kernel)
theorem b_1_1_2_8 : Box4 [1, 1, 2, 8] 8 0 := smallProof [1, 1, 2, 8] [[11], [12], [10, 1], [8, 3, 9, 2, 6, 5, 7, 4]] (by decide +kernel)
theorem b_1_1_2_9 : Box4 [1, 1, 2, 9] 9 0 := smallProof [1, 1, 2, 9] [[12], [13], [11, 1], [9, 2, 10, 4, 8, 3, 6, 5, 7]] (by decide +kernel)
theorem b_1_1_2_10 : Box4 [1, 1, 2, 10] 10 0 := smallProof [1, 1, 2, 10] [[13], [14], [12, 1], [10, 2, 11, 4, 9, 3, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_1_2_11 : Box4 [1, 1, 2, 11] 11 0 := smallProof [1, 1, 2, 11] [[14], [15], [13, 1], [11, 2, 12, 4, 9, 3, 10, 6, 7, 5, 8]] (by decide +kernel)
theorem b_1_1_2_12 : Box4 [1, 1, 2, 12] 12 0 := smallProof [1, 1, 2, 12] [[15], [16], [14, 1], [12, 2, 13, 4, 11, 3, 9, 5, 10, 7, 8, 6]] (by decide +kernel)
theorem b_1_1_2 : Box4 [1, 1, 2] 2 1 := by
 apply pushBox b_1_1_2_2
 apply pushBox b_1_1_2_3
 apply pushBox b_1_1_2_4
 apply pushBox b_1_1_2_5
 apply pushBox b_1_1_2_6
 apply pushBox b_1_1_2_7
 apply pushBox b_1_1_2_8
 apply pushBox b_1_1_2_9
 apply pushBox b_1_1_2_10
 apply pushBox b_1_1_2_11
 apply pushBox b_1_1_2_12
 exact stopBox
theorem b_1_1_3_3 : Box4 [1, 1, 3, 3] 3 0 := smallProof [1, 1, 3, 3] [[7], [8], [6, 1, 5], [3, 2, 4]] (by decide +kernel)
theorem b_1_1_3_4 : Box4 [1, 1, 3, 4] 4 0 := smallProof [1, 1, 3, 4] [[8], [9], [7, 1, 6], [4, 3, 5, 2]] (by decide +kernel)
theorem b_1_1_3_5 : Box4 [1, 1, 3, 5] 5 0 := smallProof [1, 1, 3, 5] [[9], [10], [8, 1, 7], [5, 2, 6, 4, 3]] (by decide +kernel)
theorem b_1_1_3_6 : Box4 [1, 1, 3, 6] 6 0 := smallProof [1, 1, 3, 6] [[10], [11], [9, 1, 8], [6, 2, 7, 4, 5, 3]] (by decide +kernel)
theorem b_1_1_3_7 : Box4 [1, 1, 3, 7] 7 0 := smallProof [1, 1, 3, 7] [[11], [12], [10, 1, 9], [7, 2, 8, 4, 5, 3, 6]] (by decide +kernel)
theorem b_1_1_3_8 : Box4 [1, 1, 3, 8] 8 0 := smallProof [1, 1, 3, 8] [[12], [13], [11, 1, 10], [8, 3, 9, 2, 6, 5, 7, 4]] (by decide +kernel)
theorem b_1_1_3_9 : Box4 [1, 1, 3, 9] 9 0 := smallProof [1, 1, 3, 9] [[13], [14], [12, 1, 11], [9, 2, 10, 4, 8, 3, 6, 5, 7]] (by decide +kernel)
theorem b_1_1_3_10 : Box4 [1, 1, 3, 10] 10 0 := smallProof [1, 1, 3, 10] [[14], [15], [13, 1, 12], [10, 2, 11, 4, 9, 3, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_1_3_11 : Box4 [1, 1, 3, 11] 11 0 := smallProof [1, 1, 3, 11] [[15], [16], [14, 1, 13], [11, 2, 12, 4, 9, 3, 10, 6, 7, 5, 8]] (by decide +kernel)
theorem b_1_1_3_12 : Box4 [1, 1, 3, 12] 12 0 := smallProof [1, 1, 3, 12] [[16], [17], [15, 1, 14], [12, 2, 13, 4, 11, 3, 9, 5, 10, 7, 8, 6]] (by decide +kernel)
theorem b_1_1_3 : Box4 [1, 1, 3] 3 1 := by
 apply pushBox b_1_1_3_3
 apply pushBox b_1_1_3_4
 apply pushBox b_1_1_3_5
 apply pushBox b_1_1_3_6
 apply pushBox b_1_1_3_7
 apply pushBox b_1_1_3_8
 apply pushBox b_1_1_3_9
 apply pushBox b_1_1_3_10
 apply pushBox b_1_1_3_11
 apply pushBox b_1_1_3_12
 exact stopBox
theorem b_1_1_4_4 : Box4 [1, 1, 4, 4] 4 0 := smallProof [1, 1, 4, 4] [[9], [10], [8, 1, 7, 2], [4, 5, 3, 6]] (by decide +kernel)
theorem b_1_1_4_5 : Box4 [1, 1, 4, 5] 5 0 := smallProof [1, 1, 4, 5] [[10], [11], [9, 1, 8, 2], [5, 4, 6, 3, 7]] (by decide +kernel)
theorem b_1_1_4_6 : Box4 [1, 1, 4, 6] 6 0 := smallProof [1, 1, 4, 6] [[11], [12], [10, 1, 9, 2], [6, 5, 7, 4, 8, 3]] (by decide +kernel)
theorem b_1_1_4_7 : Box4 [1, 1, 4, 7] 7 0 := smallProof [1, 1, 4, 7] [[12], [13], [11, 1, 10, 2], [7, 5, 6, 3, 9, 4, 8]] (by decide +kernel)
theorem b_1_1_4_8 : Box4 [1, 1, 4, 8] 8 0 := smallProof [1, 1, 4, 8] [[13], [14], [12, 1, 11, 2], [8, 5, 7, 6, 10, 3, 9, 4]] (by decide +kernel)
theorem b_1_1_4_9 : Box4 [1, 1, 4, 9] 9 0 := smallProof [1, 1, 4, 9] [[14], [15], [13, 1, 12, 2], [9, 4, 10, 3, 11, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_1_4_10 : Box4 [1, 1, 4, 10] 10 0 := smallProof [1, 1, 4, 10] [[15], [16], [14, 1, 13, 2], [10, 4, 11, 3, 12, 7, 8, 6, 9, 5]] (by decide +kernel)
theorem b_1_1_4_11 : Box4 [1, 1, 4, 11] 11 0 := smallProof [1, 1, 4, 11] [[16], [17], [15, 1, 14, 2], [11, 4, 12, 3, 13, 7, 8, 6, 9, 5, 10]] (by decide +kernel)
theorem b_1_1_4_12 : Box4 [1, 1, 4, 12] 12 0 := smallProof [1, 1, 4, 12] [[17], [18], [16, 1, 15, 2], [12, 4, 13, 3, 14, 7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_1_4 : Box4 [1, 1, 4] 4 1 := by
 apply pushBox b_1_1_4_4
 apply pushBox b_1_1_4_5
 apply pushBox b_1_1_4_6
 apply pushBox b_1_1_4_7
 apply pushBox b_1_1_4_8
 apply pushBox b_1_1_4_9
 apply pushBox b_1_1_4_10
 apply pushBox b_1_1_4_11
 apply pushBox b_1_1_4_12
 exact stopBox
theorem b_1_1_5_5 : Box4 [1, 1, 5, 5] 5 0 := smallProof [1, 1, 5, 5] [[11], [12], [10, 1, 9, 2, 8], [5, 4, 6, 3, 7]] (by decide +kernel)
theorem b_1_1_5_6 : Box4 [1, 1, 5, 6] 6 0 := smallProof [1, 1, 5, 6] [[12], [13], [11, 1, 10, 2, 9], [6, 5, 7, 4, 8, 3]] (by decide +kernel)
theorem b_1_1_5_7 : Box4 [1, 1, 5, 7] 7 0 := smallProof [1, 1, 5, 7] [[13], [14], [12, 1, 11, 2, 10], [7, 5, 6, 3, 9, 4, 8]] (by decide +kernel)
theorem b_1_1_5_8 : Box4 [1, 1, 5, 8] 8 0 := smallProof [1, 1, 5, 8] [[14], [15], [13, 1, 12, 2, 11], [8, 5, 7, 6, 10, 3, 9, 4]] (by decide +kernel)
theorem b_1_1_5_9 : Box4 [1, 1, 5, 9] 9 0 := smallProof [1, 1, 5, 9] [[15], [16], [14, 1, 13, 2, 12], [9, 4, 10, 3, 11, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_1_5_10 : Box4 [1, 1, 5, 10] 10 0 := smallProof [1, 1, 5, 10] [[16], [17], [15, 1, 14, 2, 13], [10, 4, 11, 3, 12, 7, 8, 6, 9, 5]] (by decide +kernel)
theorem b_1_1_5_11 : Box4 [1, 1, 5, 11] 11 0 := smallProof [1, 1, 5, 11] [[17], [18], [16, 1, 15, 2, 14], [11, 4, 12, 3, 13, 7, 8, 6, 9, 5, 10]] (by decide +kernel)
theorem b_1_1_5_12 : Box4 [1, 1, 5, 12] 12 0 := smallProof [1, 1, 5, 12] [[18], [19], [17, 1, 16, 2, 15], [12, 4, 13, 3, 14, 7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_1_5 : Box4 [1, 1, 5] 5 1 := by
 apply pushBox b_1_1_5_5
 apply pushBox b_1_1_5_6
 apply pushBox b_1_1_5_7
 apply pushBox b_1_1_5_8
 apply pushBox b_1_1_5_9
 apply pushBox b_1_1_5_10
 apply pushBox b_1_1_5_11
 apply pushBox b_1_1_5_12
 exact stopBox
theorem b_1_1_6_6 : Box4 [1, 1, 6, 6] 6 0 := smallProof [1, 1, 6, 6] [[13], [14], [12, 1, 11, 2, 10, 3], [6, 7, 5, 8, 4, 9]] (by decide +kernel)
theorem b_1_1_6_7 : Box4 [1, 1, 6, 7] 7 0 := smallProof [1, 1, 6, 7] [[14], [15], [13, 1, 12, 2, 11, 3], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_1_6_8 : Box4 [1, 1, 6, 8] 8 0 := smallProof [1, 1, 6, 8] [[15], [16], [14, 1, 13, 2, 12, 3], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_1_6_9 : Box4 [1, 1, 6, 9] 9 0 := smallProof [1, 1, 6, 9] [[16], [17], [15, 1, 14, 2, 13, 3], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_1_6_10 : Box4 [1, 1, 6, 10] 10 0 := smallProof [1, 1, 6, 10] [[17], [18], [16, 1, 15, 2, 14, 3], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_1_6_11 : Box4 [1, 1, 6, 11] 11 0 := smallProof [1, 1, 6, 11] [[18], [19], [17, 1, 16, 2, 15, 3], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_1_6_12 : Box4 [1, 1, 6, 12] 12 0 := smallProof [1, 1, 6, 12] [[19], [20], [18, 1, 17, 2, 16, 3], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_1_6 : Box4 [1, 1, 6] 6 1 := by
 apply pushBox b_1_1_6_6
 apply pushBox b_1_1_6_7
 apply pushBox b_1_1_6_8
 apply pushBox b_1_1_6_9
 apply pushBox b_1_1_6_10
 apply pushBox b_1_1_6_11
 apply pushBox b_1_1_6_12
 exact stopBox
theorem b_1_1_7_7 : Box4 [1, 1, 7, 7] 7 0 := smallProof [1, 1, 7, 7] [[15], [16], [14, 1, 13, 2, 12, 3, 11], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_1_7_8 : Box4 [1, 1, 7, 8] 8 0 := smallProof [1, 1, 7, 8] [[16], [17], [15, 1, 14, 2, 13, 3, 12], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_1_7_9 : Box4 [1, 1, 7, 9] 9 0 := smallProof [1, 1, 7, 9] [[17], [18], [16, 1, 15, 2, 14, 3, 13], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_1_7_10 : Box4 [1, 1, 7, 10] 10 0 := smallProof [1, 1, 7, 10] [[18], [19], [17, 1, 16, 2, 15, 3, 14], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_1_7_11 : Box4 [1, 1, 7, 11] 11 0 := smallProof [1, 1, 7, 11] [[19], [20], [18, 1, 17, 2, 16, 3, 15], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_1_7_12 : Box4 [1, 1, 7, 12] 12 0 := smallProof [1, 1, 7, 12] [[20], [21], [19, 1, 18, 2, 17, 3, 16], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_1_7 : Box4 [1, 1, 7] 7 1 := by
 apply pushBox b_1_1_7_7
 apply pushBox b_1_1_7_8
 apply pushBox b_1_1_7_9
 apply pushBox b_1_1_7_10
 apply pushBox b_1_1_7_11
 apply pushBox b_1_1_7_12
 exact stopBox
theorem b_1_1_8_8 : Box4 [1, 1, 8, 8] 8 0 := smallProof [1, 1, 8, 8] [[17], [18], [16, 1, 15, 2, 14, 3, 13, 4], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_1_8_9 : Box4 [1, 1, 8, 9] 9 0 := smallProof [1, 1, 8, 9] [[18], [19], [17, 1, 16, 2, 15, 3, 14, 4], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_1_8_10 : Box4 [1, 1, 8, 10] 10 0 := smallProof [1, 1, 8, 10] [[19], [20], [18, 1, 17, 2, 16, 3, 15, 4], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_1_8_11 : Box4 [1, 1, 8, 11] 11 0 := smallProof [1, 1, 8, 11] [[20], [21], [19, 1, 18, 2, 17, 3, 16, 4], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_1_8_12 : Box4 [1, 1, 8, 12] 12 0 := smallProof [1, 1, 8, 12] [[21], [22], [20, 1, 19, 2, 18, 3, 17, 4], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_1_8 : Box4 [1, 1, 8] 8 1 := by
 apply pushBox b_1_1_8_8
 apply pushBox b_1_1_8_9
 apply pushBox b_1_1_8_10
 apply pushBox b_1_1_8_11
 apply pushBox b_1_1_8_12
 exact stopBox
theorem b_1_1_9_9 : Box4 [1, 1, 9, 9] 9 0 := smallProof [1, 1, 9, 9] [[19], [20], [18, 1, 17, 2, 16, 3, 15, 4, 14], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_1_9_10 : Box4 [1, 1, 9, 10] 10 0 := smallProof [1, 1, 9, 10] [[20], [21], [19, 1, 18, 2, 17, 3, 16, 4, 15], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_1_9_11 : Box4 [1, 1, 9, 11] 11 0 := smallProof [1, 1, 9, 11] [[21], [22], [20, 1, 19, 2, 18, 3, 17, 4, 16], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_1_9_12 : Box4 [1, 1, 9, 12] 12 0 := smallProof [1, 1, 9, 12] [[22], [23], [21, 1, 20, 2, 19, 3, 18, 4, 17], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_1_9 : Box4 [1, 1, 9] 9 1 := by
 apply pushBox b_1_1_9_9
 apply pushBox b_1_1_9_10
 apply pushBox b_1_1_9_11
 apply pushBox b_1_1_9_12
 exact stopBox
theorem b_1_1_10_10 : Box4 [1, 1, 10, 10] 10 0 := smallProof [1, 1, 10, 10] [[21], [22], [20, 1, 19, 2, 18, 3, 17, 4, 16, 5], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_1_10_11 : Box4 [1, 1, 10, 11] 11 0 := smallProof [1, 1, 10, 11] [[22], [23], [21, 1, 20, 2, 19, 3, 18, 4, 17, 5], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_1_10_12 : Box4 [1, 1, 10, 12] 12 0 := smallProof [1, 1, 10, 12] [[23], [24], [22, 1, 21, 2, 20, 3, 19, 4, 18, 5], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_1_10 : Box4 [1, 1, 10] 10 1 := by
 apply pushBox b_1_1_10_10
 apply pushBox b_1_1_10_11
 apply pushBox b_1_1_10_12
 exact stopBox
theorem b_1_1_11_11 : Box4 [1, 1, 11, 11] 11 0 := smallProof [1, 1, 11, 11] [[23], [24], [22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_1_11_12 : Box4 [1, 1, 11, 12] 12 0 := smallProof [1, 1, 11, 12] [[24], [25], [23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_1_11 : Box4 [1, 1, 11] 11 1 := by
 apply pushBox b_1_1_11_11
 apply pushBox b_1_1_11_12
 exact stopBox
theorem b_1_1_12_12 : Box4 [1, 1, 12, 12] 12 0 := smallProof [1, 1, 12, 12] [[25], [26], [24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_1_12 : Box4 [1, 1, 12] 12 1 := by
 apply pushBox b_1_1_12_12
 exact stopBox
theorem b_1_1 : Box4 [1, 1] 1 2 := by
 apply pushBox b_1_1_1
 apply pushBox b_1_1_2
 apply pushBox b_1_1_3
 apply pushBox b_1_1_4
 apply pushBox b_1_1_5
 apply pushBox b_1_1_6
 apply pushBox b_1_1_7
 apply pushBox b_1_1_8
 apply pushBox b_1_1_9
 apply pushBox b_1_1_10
 apply pushBox b_1_1_11
 apply pushBox b_1_1_12
 exact stopBox
theorem b_3_7_7_7 : Box4 [3, 7, 7, 7] 7 0 := smallProof [3, 7, 7, 7] [[24, 1, 23], [21, 2, 22, 4, 19, 3, 20], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_7_7_8 : Box4 [3, 7, 7, 8] 8 0 := smallProof [3, 7, 7, 8] [[25, 1, 22], [23, 4, 21, 3, 18, 2, 24], [20, 7, 16, 6, 17, 5, 19], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_3_7_7_9 : Box4 [3, 7, 7, 9] 9 0 := smallProof [3, 7, 7, 9] [[26, 1, 23], [24, 4, 22, 3, 19, 2, 25], [21, 7, 17, 6, 18, 5, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_7_7_10 : Box4 [3, 7, 7, 10] 10 0 := smallProof [3, 7, 7, 10] [[27, 1, 24], [25, 4, 23, 3, 20, 2, 26], [22, 7, 18, 6, 19, 5, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_7_7_11 : Box4 [3, 7, 7, 11] 11 0 := smallProof [3, 7, 7, 11] [[28, 1, 25], [26, 4, 24, 3, 21, 2, 27], [23, 7, 19, 6, 20, 5, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_7_7_12 : Box4 [3, 7, 7, 12] 12 0 := smallProof [3, 7, 7, 12] [[29, 1, 26], [27, 4, 25, 3, 22, 2, 28], [24, 7, 20, 6, 21, 5, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_7_7 : Box4 [3, 7, 7] 7 1 := by
 apply pushBox b_3_7_7_7
 apply pushBox b_3_7_7_8
 apply pushBox b_3_7_7_9
 apply pushBox b_3_7_7_10
 apply pushBox b_3_7_7_11
 apply pushBox b_3_7_7_12
 exact stopBox
theorem b_3_7_8_8 : Box4 [3, 7, 8, 8] 8 0 := smallProof [3, 7, 8, 8] [[26, 1, 25], [23, 2, 24, 4, 21, 3, 22], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_3_7_8_9 : Box4 [3, 7, 8, 9] 9 0 := smallProof [3, 7, 8, 9] [[27, 1, 24], [25, 4, 23, 3, 20, 2, 26], [22, 6, 21, 7, 19, 8, 18, 5], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_3_7_8_10 : Box4 [3, 7, 8, 10] 10 0 := smallProof [3, 7, 8, 10] [[28, 1, 25], [26, 4, 24, 3, 21, 2, 27], [23, 6, 22, 7, 20, 8, 19, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_7_8_11 : Box4 [3, 7, 8, 11] 11 0 := smallProof [3, 7, 8, 11] [[29, 1, 26], [27, 4, 25, 3, 22, 2, 28], [24, 6, 23, 7, 21, 8, 20, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_7_8_12 : Box4 [3, 7, 8, 12] 12 0 := smallProof [3, 7, 8, 12] [[30, 1, 27], [28, 4, 26, 3, 23, 2, 29], [25, 6, 24, 7, 22, 8, 21, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_7_8 : Box4 [3, 7, 8] 8 1 := by
 apply pushBox b_3_7_8_8
 apply pushBox b_3_7_8_9
 apply pushBox b_3_7_8_10
 apply pushBox b_3_7_8_11
 apply pushBox b_3_7_8_12
 exact stopBox
theorem b_3_7_9_9 : Box4 [3, 7, 9, 9] 9 0 := smallProof [3, 7, 9, 9] [[26, 2, 27], [28, 1, 24, 3, 20, 7, 21], [22, 6, 18, 8, 19, 4, 23, 5, 25], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_3_7_9_10 : Box4 [3, 7, 9, 10] 10 0 := smallProof [3, 7, 9, 10] [[27, 2, 28], [29, 1, 25, 3, 21, 7, 22], [23, 6, 19, 8, 20, 4, 24, 5, 26], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_7_9_11 : Box4 [3, 7, 9, 11] 11 0 := smallProof [3, 7, 9, 11] [[28, 2, 29], [30, 1, 26, 3, 22, 7, 23], [24, 6, 20, 8, 21, 4, 25, 5, 27], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_7_9_12 : Box4 [3, 7, 9, 12] 12 0 := smallProof [3, 7, 9, 12] [[29, 2, 30], [31, 1, 27, 3, 23, 7, 24], [25, 6, 21, 8, 22, 4, 26, 5, 28], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_7_9 : Box4 [3, 7, 9] 9 1 := by
 apply pushBox b_3_7_9_9
 apply pushBox b_3_7_9_10
 apply pushBox b_3_7_9_11
 apply pushBox b_3_7_9_12
 exact stopBox
theorem b_3_7_10_10 : Box4 [3, 7, 10, 10] 10 0 := smallProof [3, 7, 10, 10] [[28, 2, 29], [30, 1, 24, 5, 23, 3, 27], [25, 4, 26, 9, 20, 8, 21, 7, 22, 6], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_3_7_10_11 : Box4 [3, 7, 10, 11] 11 0 := smallProof [3, 7, 10, 11] [[29, 2, 30], [31, 1, 25, 5, 24, 3, 28], [26, 4, 27, 9, 21, 8, 22, 7, 23, 6], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_7_10_12 : Box4 [3, 7, 10, 12] 12 0 := smallProof [3, 7, 10, 12] [[30, 2, 31], [32, 1, 26, 5, 25, 3, 29], [27, 4, 28, 9, 22, 8, 23, 7, 24, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_7_10 : Box4 [3, 7, 10] 10 1 := by
 apply pushBox b_3_7_10_10
 apply pushBox b_3_7_10_11
 apply pushBox b_3_7_10_12
 exact stopBox
theorem b_3_7_11_11 : Box4 [3, 7, 11, 11] 11 0 := smallProof [3, 7, 11, 11] [[30, 2, 31], [27, 5, 26, 3, 29, 4, 28], [32, 1, 21, 9, 22, 8, 23, 7, 24, 6, 25], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_7_11_12 : Box4 [3, 7, 11, 12] 12 0 := smallProof [3, 7, 11, 12] [[31, 2, 32], [28, 5, 27, 3, 30, 4, 29], [33, 1, 22, 9, 23, 8, 24, 7, 25, 6, 26], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_7_11 : Box4 [3, 7, 11] 11 1 := by
 apply pushBox b_3_7_11_11
 apply pushBox b_3_7_11_12
 exact stopBox
theorem b_3_7_12_12 : Box4 [3, 7, 12, 12] 12 0 := smallProof [3, 7, 12, 12] [[31, 5, 26], [34, 2, 29, 7, 27, 4, 32], [33, 3, 28, 9, 25, 8, 23, 10, 24, 6, 30, 1], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_7_12 : Box4 [3, 7, 12] 12 1 := by
 apply pushBox b_3_7_12_12
 exact stopBox
theorem b_3_7 : Box4 [3, 7] 7 2 := by
 apply pushBox b_3_7_7
 apply pushBox b_3_7_8
 apply pushBox b_3_7_9
 apply pushBox b_3_7_10
 apply pushBox b_3_7_11
 apply pushBox b_3_7_12
 exact stopBox
theorem b_3_10_10_10 : Box4 [3, 10, 10, 10] 10 0 := smallProof [3, 10, 10, 10] [[33, 1, 32], [30, 2, 31, 4, 29, 3, 27, 6, 28, 5], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_3_10_10_11 : Box4 [3, 10, 10, 11] 11 0 := smallProof [3, 10, 10, 11] [[34, 1, 33], [31, 2, 32, 4, 30, 3, 28, 6, 29, 5], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_3_10_10_12 : Box4 [3, 10, 10, 12] 12 0 := smallProof [3, 10, 10, 12] [[35, 2, 33], [32, 5, 26, 6, 31, 3, 29, 7, 30, 1], [34, 4, 28, 9, 27, 10, 25, 11, 24, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_3_10_10 : Box4 [3, 10, 10] 10 1 := by
 apply pushBox b_3_10_10_10
 apply pushBox b_3_10_10_11
 apply pushBox b_3_10_10_12
 exact stopBox
theorem b_3_10_11_11 : Box4 [3, 10, 11, 11] 11 0 := smallProof [3, 10, 11, 11] [[35, 1, 34], [32, 2, 33, 4, 31, 3, 29, 6, 30, 5], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_3_10_11_12 : Box4 [3, 10, 11, 12] 12 0 := smallProof [3, 10, 11, 12] [[34, 2, 35], [31, 10, 24, 11, 26, 9, 25, 7, 27, 8], [36, 1, 28, 6, 29, 5, 30, 4, 32, 3, 33], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_3_10_11 : Box4 [3, 10, 11] 11 1 := by
 apply pushBox b_3_10_11_11
 apply pushBox b_3_10_11_12
 exact stopBox
theorem b_3_10_12_12 : Box4 [3, 10, 12, 12] 12 0 := smallProof [3, 10, 12, 12] [[37, 1, 36], [34, 2, 35, 4, 33, 3, 31, 6, 32, 5], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_3_10_12 : Box4 [3, 10, 12] 12 1 := by
 apply pushBox b_3_10_12_12
 exact stopBox
theorem b_3_10 : Box4 [3, 10] 10 2 := by
 apply pushBox b_3_10_10
 apply pushBox b_3_10_11
 apply pushBox b_3_10_12
 exact stopBox
theorem b_8_11_11_11 : Box4 [8, 11, 11, 11] 11 0 := smallProof [8, 11, 11, 11] [[41, 1, 40, 2, 39, 3, 38, 4], [33, 9, 32, 7, 35, 8, 34, 5, 37, 6, 36], [11, 31, 10, 29, 13, 30, 12, 27, 15, 28, 14], [22, 20, 21, 18, 24, 19, 23, 16, 26, 17, 25]] (by decide +kernel)
theorem b_8_11_11_12 : Box4 [8, 11, 11, 12] 12 0 := smallProof [8, 11, 11, 12] [[42, 1, 41, 2, 40, 3, 39, 4], [34, 9, 33, 7, 36, 8, 35, 5, 38, 6, 37], [12, 31, 11, 32, 10, 28, 15, 29, 14, 30, 13], [23, 21, 22, 19, 24, 20, 26, 18, 25, 16, 27, 17]] (by decide +kernel)
theorem b_8_11_11 : Box4 [8, 11, 11] 11 1 := by
 apply pushBox b_8_11_11_11
 apply pushBox b_8_11_11_12
 exact stopBox
theorem b_8_11_12_12 : Box4 [8, 11, 12, 12] 12 0 := smallProof [8, 11, 12, 12] [[43, 1, 42, 2, 41, 3, 40, 4], [35, 9, 34, 7, 37, 8, 36, 5, 39, 6, 38], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_8_11_12 : Box4 [8, 11, 12] 12 1 := by
 apply pushBox b_8_11_12_12
 exact stopBox
theorem b_8_11 : Box4 [8, 11] 11 2 := by
 apply pushBox b_8_11_11
 apply pushBox b_8_11_12
 exact stopBox
end Spider.Pack
