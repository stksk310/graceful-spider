import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_2_2_2 : Box4 [1, 2, 2, 2] 2 0 := smallProof [1, 2, 2, 2] [[7], [2, 5], [4, 3], [6, 1]] (by decide +kernel)
theorem b_1_2_2_3 : Box4 [1, 2, 2, 3] 3 0 := smallProof [1, 2, 2, 3] [[8], [2, 5], [4, 3], [7, 1, 6]] (by decide +kernel)
theorem b_1_2_2_4 : Box4 [1, 2, 2, 4] 4 0 := smallProof [1, 2, 2, 4] [[9], [8, 1], [6, 3], [4, 5, 7, 2]] (by decide +kernel)
theorem b_1_2_2_5 : Box4 [1, 2, 2, 5] 5 0 := smallProof [1, 2, 2, 5] [[10], [8, 1], [6, 3], [9, 5, 4, 2, 7]] (by decide +kernel)
theorem b_1_2_2_6 : Box4 [1, 2, 2, 6] 6 0 := smallProof [1, 2, 2, 6] [[11], [10, 1], [8, 3], [6, 5, 9, 2, 4, 7]] (by decide +kernel)
theorem b_1_2_2_7 : Box4 [1, 2, 2, 7] 7 0 := smallProof [1, 2, 2, 7] [[12], [10, 1], [8, 3], [11, 5, 6, 2, 9, 7, 4]] (by decide +kernel)
theorem b_1_2_2_8 : Box4 [1, 2, 2, 8] 8 0 := smallProof [1, 2, 2, 8] [[13], [12, 1], [10, 3], [8, 5, 11, 2, 6, 7, 9, 4]] (by decide +kernel)
theorem b_1_2_2_9 : Box4 [1, 2, 2, 9] 9 0 := smallProof [1, 2, 2, 9] [[14], [12, 1], [10, 3], [13, 5, 8, 2, 11, 7, 6, 4, 9]] (by decide +kernel)
theorem b_1_2_2_10 : Box4 [1, 2, 2, 10] 10 0 := smallProof [1, 2, 2, 10] [[15], [14, 1], [12, 3], [10, 5, 13, 2, 8, 7, 11, 4, 6, 9]] (by decide +kernel)
theorem b_1_2_2_11 : Box4 [1, 2, 2, 11] 11 0 := smallProof [1, 2, 2, 11] [[16], [14, 1], [12, 3], [15, 5, 10, 2, 13, 7, 8, 4, 11, 9, 6]] (by decide +kernel)
theorem b_1_2_2_12 : Box4 [1, 2, 2, 12] 12 0 := smallProof [1, 2, 2, 12] [[17], [16, 1], [14, 3], [12, 5, 15, 2, 10, 7, 13, 4, 8, 9, 11, 6]] (by decide +kernel)
theorem b_1_2_2 : Box4 [1, 2, 2] 2 1 := by
 apply pushBox b_1_2_2_2
 apply pushBox b_1_2_2_3
 apply pushBox b_1_2_2_4
 apply pushBox b_1_2_2_5
 apply pushBox b_1_2_2_6
 apply pushBox b_1_2_2_7
 apply pushBox b_1_2_2_8
 apply pushBox b_1_2_2_9
 apply pushBox b_1_2_2_10
 apply pushBox b_1_2_2_11
 apply pushBox b_1_2_2_12
 exact stopBox
theorem b_1_2_3_3 : Box4 [1, 2, 3, 3] 3 0 := smallProof [1, 2, 3, 3] [[9], [8, 1], [6, 2, 7], [3, 5, 4]] (by decide +kernel)
theorem b_1_2_3_4 : Box4 [1, 2, 3, 4] 4 0 := smallProof [1, 2, 3, 4] [[10], [9, 1], [7, 2, 8], [4, 5, 3, 6]] (by decide +kernel)
theorem b_1_2_3_5 : Box4 [1, 2, 3, 5] 5 0 := smallProof [1, 2, 3, 5] [[11], [10, 1], [8, 2, 9], [5, 4, 6, 3, 7]] (by decide +kernel)
theorem b_1_2_3_6 : Box4 [1, 2, 3, 6] 6 0 := smallProof [1, 2, 3, 6] [[12], [11, 1], [9, 2, 10], [6, 5, 7, 4, 8, 3]] (by decide +kernel)
theorem b_1_2_3_7 : Box4 [1, 2, 3, 7] 7 0 := smallProof [1, 2, 3, 7] [[13], [12, 1], [10, 2, 11], [7, 5, 6, 3, 9, 4, 8]] (by decide +kernel)
theorem b_1_2_3_8 : Box4 [1, 2, 3, 8] 8 0 := smallProof [1, 2, 3, 8] [[14], [13, 1], [11, 2, 12], [8, 5, 7, 6, 10, 3, 9, 4]] (by decide +kernel)
theorem b_1_2_3_9 : Box4 [1, 2, 3, 9] 9 0 := smallProof [1, 2, 3, 9] [[15], [14, 1], [12, 2, 13], [9, 4, 10, 3, 11, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_2_3_10 : Box4 [1, 2, 3, 10] 10 0 := smallProof [1, 2, 3, 10] [[16], [15, 1], [13, 2, 14], [10, 4, 11, 3, 12, 7, 8, 6, 9, 5]] (by decide +kernel)
theorem b_1_2_3_11 : Box4 [1, 2, 3, 11] 11 0 := smallProof [1, 2, 3, 11] [[17], [16, 1], [14, 2, 15], [11, 4, 12, 3, 13, 7, 8, 6, 9, 5, 10]] (by decide +kernel)
theorem b_1_2_3_12 : Box4 [1, 2, 3, 12] 12 0 := smallProof [1, 2, 3, 12] [[18], [17, 1], [15, 2, 16], [12, 4, 13, 3, 14, 7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_2_3 : Box4 [1, 2, 3] 3 1 := by
 apply pushBox b_1_2_3_3
 apply pushBox b_1_2_3_4
 apply pushBox b_1_2_3_5
 apply pushBox b_1_2_3_6
 apply pushBox b_1_2_3_7
 apply pushBox b_1_2_3_8
 apply pushBox b_1_2_3_9
 apply pushBox b_1_2_3_10
 apply pushBox b_1_2_3_11
 apply pushBox b_1_2_3_12
 exact stopBox
theorem b_1_2_4_4 : Box4 [1, 2, 4, 4] 4 0 := smallProof [1, 2, 4, 4] [[11], [10, 1], [8, 3, 9, 2], [4, 7, 5, 6]] (by decide +kernel)
theorem b_1_2_4_5 : Box4 [1, 2, 4, 5] 5 0 := smallProof [1, 2, 4, 5] [[12], [11, 1], [9, 3, 10, 2], [5, 8, 4, 6, 7]] (by decide +kernel)
theorem b_1_2_4_6 : Box4 [1, 2, 4, 6] 6 0 := smallProof [1, 2, 4, 6] [[13], [12, 1], [10, 3, 11, 2], [6, 7, 5, 8, 4, 9]] (by decide +kernel)
theorem b_1_2_4_7 : Box4 [1, 2, 4, 7] 7 0 := smallProof [1, 2, 4, 7] [[14], [13, 1], [11, 3, 12, 2], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_2_4_8 : Box4 [1, 2, 4, 8] 8 0 := smallProof [1, 2, 4, 8] [[15], [14, 1], [12, 3, 13, 2], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_2_4_9 : Box4 [1, 2, 4, 9] 9 0 := smallProof [1, 2, 4, 9] [[16], [15, 1], [13, 3, 14, 2], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_2_4_10 : Box4 [1, 2, 4, 10] 10 0 := smallProof [1, 2, 4, 10] [[17], [16, 1], [14, 3, 15, 2], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_2_4_11 : Box4 [1, 2, 4, 11] 11 0 := smallProof [1, 2, 4, 11] [[18], [17, 1], [15, 3, 16, 2], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_2_4_12 : Box4 [1, 2, 4, 12] 12 0 := smallProof [1, 2, 4, 12] [[19], [18, 1], [16, 3, 17, 2], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_2_4 : Box4 [1, 2, 4] 4 1 := by
 apply pushBox b_1_2_4_4
 apply pushBox b_1_2_4_5
 apply pushBox b_1_2_4_6
 apply pushBox b_1_2_4_7
 apply pushBox b_1_2_4_8
 apply pushBox b_1_2_4_9
 apply pushBox b_1_2_4_10
 apply pushBox b_1_2_4_11
 apply pushBox b_1_2_4_12
 exact stopBox
theorem b_1_2_5_5 : Box4 [1, 2, 5, 5] 5 0 := smallProof [1, 2, 5, 5] [[13], [11, 1], [12, 3, 9, 2, 10], [5, 8, 4, 6, 7]] (by decide +kernel)
theorem b_1_2_5_6 : Box4 [1, 2, 5, 6] 6 0 := smallProof [1, 2, 5, 6] [[14], [12, 1], [13, 3, 10, 2, 11], [6, 7, 5, 8, 4, 9]] (by decide +kernel)
theorem b_1_2_5_7 : Box4 [1, 2, 5, 7] 7 0 := smallProof [1, 2, 5, 7] [[15], [13, 1], [14, 3, 11, 2, 12], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_2_5_8 : Box4 [1, 2, 5, 8] 8 0 := smallProof [1, 2, 5, 8] [[16], [14, 1], [15, 3, 12, 2, 13], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_2_5_9 : Box4 [1, 2, 5, 9] 9 0 := smallProof [1, 2, 5, 9] [[17], [15, 1], [16, 3, 13, 2, 14], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_2_5_10 : Box4 [1, 2, 5, 10] 10 0 := smallProof [1, 2, 5, 10] [[18], [16, 1], [17, 3, 14, 2, 15], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_2_5_11 : Box4 [1, 2, 5, 11] 11 0 := smallProof [1, 2, 5, 11] [[19], [17, 1], [18, 3, 15, 2, 16], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_2_5_12 : Box4 [1, 2, 5, 12] 12 0 := smallProof [1, 2, 5, 12] [[20], [18, 1], [19, 3, 16, 2, 17], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_2_5 : Box4 [1, 2, 5] 5 1 := by
 apply pushBox b_1_2_5_5
 apply pushBox b_1_2_5_6
 apply pushBox b_1_2_5_7
 apply pushBox b_1_2_5_8
 apply pushBox b_1_2_5_9
 apply pushBox b_1_2_5_10
 apply pushBox b_1_2_5_11
 apply pushBox b_1_2_5_12
 exact stopBox
theorem b_1_2_6_6 : Box4 [1, 2, 6, 6] 6 0 := smallProof [1, 2, 6, 6] [[15], [14, 1], [12, 2, 13, 4, 11, 3], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_1_2_6_7 : Box4 [1, 2, 6, 7] 7 0 := smallProof [1, 2, 6, 7] [[16], [15, 1], [13, 2, 14, 4, 12, 3], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_2_6_8 : Box4 [1, 2, 6, 8] 8 0 := smallProof [1, 2, 6, 8] [[17], [16, 1], [14, 2, 15, 4, 13, 3], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_2_6_9 : Box4 [1, 2, 6, 9] 9 0 := smallProof [1, 2, 6, 9] [[18], [17, 1], [15, 2, 16, 4, 14, 3], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_2_6_10 : Box4 [1, 2, 6, 10] 10 0 := smallProof [1, 2, 6, 10] [[19], [18, 1], [16, 2, 17, 4, 15, 3], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_2_6_11 : Box4 [1, 2, 6, 11] 11 0 := smallProof [1, 2, 6, 11] [[20], [19, 1], [17, 2, 18, 4, 16, 3], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_2_6_12 : Box4 [1, 2, 6, 12] 12 0 := smallProof [1, 2, 6, 12] [[21], [20, 1], [18, 2, 19, 4, 17, 3], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_2_6 : Box4 [1, 2, 6] 6 1 := by
 apply pushBox b_1_2_6_6
 apply pushBox b_1_2_6_7
 apply pushBox b_1_2_6_8
 apply pushBox b_1_2_6_9
 apply pushBox b_1_2_6_10
 apply pushBox b_1_2_6_11
 apply pushBox b_1_2_6_12
 exact stopBox
theorem b_1_2_7_7 : Box4 [1, 2, 7, 7] 7 0 := smallProof [1, 2, 7, 7] [[17], [16, 1], [14, 2, 15, 4, 12, 3, 13], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_2_7_8 : Box4 [1, 2, 7, 8] 8 0 := smallProof [1, 2, 7, 8] [[18], [17, 1], [15, 2, 16, 4, 13, 3, 14], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_2_7_9 : Box4 [1, 2, 7, 9] 9 0 := smallProof [1, 2, 7, 9] [[19], [18, 1], [16, 2, 17, 4, 14, 3, 15], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_2_7_10 : Box4 [1, 2, 7, 10] 10 0 := smallProof [1, 2, 7, 10] [[20], [19, 1], [17, 2, 18, 4, 15, 3, 16], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_2_7_11 : Box4 [1, 2, 7, 11] 11 0 := smallProof [1, 2, 7, 11] [[21], [20, 1], [18, 2, 19, 4, 16, 3, 17], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_2_7_12 : Box4 [1, 2, 7, 12] 12 0 := smallProof [1, 2, 7, 12] [[22], [21, 1], [19, 2, 20, 4, 17, 3, 18], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_2_7 : Box4 [1, 2, 7] 7 1 := by
 apply pushBox b_1_2_7_7
 apply pushBox b_1_2_7_8
 apply pushBox b_1_2_7_9
 apply pushBox b_1_2_7_10
 apply pushBox b_1_2_7_11
 apply pushBox b_1_2_7_12
 exact stopBox
theorem b_1_2_8_8 : Box4 [1, 2, 8, 8] 8 0 := smallProof [1, 2, 8, 8] [[19], [18, 1], [16, 3, 17, 2, 14, 5, 15, 4], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_2_8_9 : Box4 [1, 2, 8, 9] 9 0 := smallProof [1, 2, 8, 9] [[20], [19, 1], [17, 3, 18, 2, 15, 5, 16, 4], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_2_8_10 : Box4 [1, 2, 8, 10] 10 0 := smallProof [1, 2, 8, 10] [[21], [20, 1], [18, 3, 19, 2, 16, 5, 17, 4], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_2_8_11 : Box4 [1, 2, 8, 11] 11 0 := smallProof [1, 2, 8, 11] [[22], [21, 1], [19, 3, 20, 2, 17, 5, 18, 4], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_2_8_12 : Box4 [1, 2, 8, 12] 12 0 := smallProof [1, 2, 8, 12] [[23], [22, 1], [20, 3, 21, 2, 18, 5, 19, 4], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_2_8 : Box4 [1, 2, 8] 8 1 := by
 apply pushBox b_1_2_8_8
 apply pushBox b_1_2_8_9
 apply pushBox b_1_2_8_10
 apply pushBox b_1_2_8_11
 apply pushBox b_1_2_8_12
 exact stopBox
theorem b_1_2_9_9 : Box4 [1, 2, 9, 9] 9 0 := smallProof [1, 2, 9, 9] [[21], [20, 1], [18, 2, 19, 4, 17, 3, 15, 5, 16], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_2_9_10 : Box4 [1, 2, 9, 10] 10 0 := smallProof [1, 2, 9, 10] [[22], [21, 1], [19, 2, 20, 4, 18, 3, 16, 5, 17], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_2_9_11 : Box4 [1, 2, 9, 11] 11 0 := smallProof [1, 2, 9, 11] [[23], [22, 1], [20, 2, 21, 4, 19, 3, 17, 5, 18], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_2_9_12 : Box4 [1, 2, 9, 12] 12 0 := smallProof [1, 2, 9, 12] [[24], [23, 1], [21, 2, 22, 4, 20, 3, 18, 5, 19], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_2_9 : Box4 [1, 2, 9] 9 1 := by
 apply pushBox b_1_2_9_9
 apply pushBox b_1_2_9_10
 apply pushBox b_1_2_9_11
 apply pushBox b_1_2_9_12
 exact stopBox
theorem b_1_2_10_10 : Box4 [1, 2, 10, 10] 10 0 := smallProof [1, 2, 10, 10] [[23], [22, 1], [20, 2, 21, 4, 19, 3, 17, 6, 18, 5], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_2_10_11 : Box4 [1, 2, 10, 11] 11 0 := smallProof [1, 2, 10, 11] [[24], [23, 1], [21, 2, 22, 4, 20, 3, 18, 6, 19, 5], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_2_10_12 : Box4 [1, 2, 10, 12] 12 0 := smallProof [1, 2, 10, 12] [[25], [24, 1], [22, 2, 23, 4, 21, 3, 19, 6, 20, 5], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_2_10 : Box4 [1, 2, 10] 10 1 := by
 apply pushBox b_1_2_10_10
 apply pushBox b_1_2_10_11
 apply pushBox b_1_2_10_12
 exact stopBox
theorem b_1_2_11_11 : Box4 [1, 2, 11, 11] 11 0 := smallProof [1, 2, 11, 11] [[25], [24, 1], [22, 2, 23, 4, 20, 3, 21, 6, 18, 5, 19], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_2_11_12 : Box4 [1, 2, 11, 12] 12 0 := smallProof [1, 2, 11, 12] [[26], [25, 1], [23, 2, 24, 4, 21, 3, 22, 6, 19, 5, 20], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_2_11 : Box4 [1, 2, 11] 11 1 := by
 apply pushBox b_1_2_11_11
 apply pushBox b_1_2_11_12
 exact stopBox
theorem b_1_2_12_12 : Box4 [1, 2, 12, 12] 12 0 := smallProof [1, 2, 12, 12] [[27], [26, 1], [24, 2, 25, 4, 23, 3, 21, 5, 22, 7, 20, 6], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_2_12 : Box4 [1, 2, 12] 12 1 := by
 apply pushBox b_1_2_12_12
 exact stopBox
theorem b_1_2 : Box4 [1, 2] 2 2 := by
 apply pushBox b_1_2_2
 apply pushBox b_1_2_3
 apply pushBox b_1_2_4
 apply pushBox b_1_2_5
 apply pushBox b_1_2_6
 apply pushBox b_1_2_7
 apply pushBox b_1_2_8
 apply pushBox b_1_2_9
 apply pushBox b_1_2_10
 apply pushBox b_1_2_11
 apply pushBox b_1_2_12
 exact stopBox
theorem b_4_7_7_7 : Box4 [4, 7, 7, 7] 7 0 := smallProof [4, 7, 7, 7] [[25, 1, 24, 2], [21, 5, 20, 3, 23, 4, 22], [7, 19, 6, 17, 9, 18, 8], [14, 12, 13, 10, 16, 11, 15]] (by decide +kernel)
theorem b_4_7_7_8 : Box4 [4, 7, 7, 8] 8 0 := smallProof [4, 7, 7, 8] [[26, 1, 25, 2], [22, 5, 21, 3, 24, 4, 23], [8, 18, 9, 20, 6, 19, 7], [15, 12, 14, 13, 17, 10, 16, 11]] (by decide +kernel)
theorem b_4_7_7_9 : Box4 [4, 7, 7, 9] 9 0 := smallProof [4, 7, 7, 9] [[26, 1, 23, 4], [27, 3, 20, 7, 22, 2, 25], [21, 5, 19, 8, 18, 6, 24], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_4_7_7_10 : Box4 [4, 7, 7, 10] 10 0 := smallProof [4, 7, 7, 10] [[27, 1, 24, 4], [28, 3, 21, 7, 23, 2, 26], [22, 5, 20, 8, 19, 6, 25], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_4_7_7_11 : Box4 [4, 7, 7, 11] 11 0 := smallProof [4, 7, 7, 11] [[28, 1, 25, 4], [29, 3, 22, 7, 24, 2, 27], [23, 5, 21, 8, 20, 6, 26], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_4_7_7_12 : Box4 [4, 7, 7, 12] 12 0 := smallProof [4, 7, 7, 12] [[29, 1, 26, 4], [30, 3, 23, 7, 25, 2, 28], [24, 5, 22, 8, 21, 6, 27], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_4_7_7 : Box4 [4, 7, 7] 7 1 := by
 apply pushBox b_4_7_7_7
 apply pushBox b_4_7_7_8
 apply pushBox b_4_7_7_9
 apply pushBox b_4_7_7_10
 apply pushBox b_4_7_7_11
 apply pushBox b_4_7_7_12
 exact stopBox
theorem b_4_7_8_8 : Box4 [4, 7, 8, 8] 8 0 := smallProof [4, 7, 8, 8] [[27, 1, 26, 2], [23, 5, 22, 3, 25, 4, 24], [8, 19, 9, 18, 6, 21, 7, 20], [16, 11, 17, 10, 14, 13, 15, 12]] (by decide +kernel)
theorem b_4_7_8_9 : Box4 [4, 7, 8, 9] 9 0 := smallProof [4, 7, 8, 9] [[28, 1, 27, 2], [24, 5, 23, 3, 26, 4, 25], [9, 19, 8, 20, 7, 21, 6, 22], [17, 10, 18, 12, 16, 11, 14, 13, 15]] (by decide +kernel)
theorem b_4_7_8_10 : Box4 [4, 7, 8, 10] 10 0 := smallProof [4, 7, 8, 10] [[29, 2, 25, 1], [28, 3, 24, 4, 23, 5, 27], [26, 9, 20, 8, 21, 7, 22, 6], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_4_7_8_11 : Box4 [4, 7, 8, 11] 11 0 := smallProof [4, 7, 8, 11] [[30, 2, 26, 1], [29, 3, 25, 4, 24, 5, 28], [27, 9, 21, 8, 22, 7, 23, 6], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_7_8_12 : Box4 [4, 7, 8, 12] 12 0 := smallProof [4, 7, 8, 12] [[31, 2, 27, 1], [30, 3, 26, 4, 25, 5, 29], [28, 9, 22, 8, 23, 7, 24, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_7_8 : Box4 [4, 7, 8] 8 1 := by
 apply pushBox b_4_7_8_8
 apply pushBox b_4_7_8_9
 apply pushBox b_4_7_8_10
 apply pushBox b_4_7_8_11
 apply pushBox b_4_7_8_12
 exact stopBox
theorem b_4_7_9_9 : Box4 [4, 7, 9, 9] 9 0 := smallProof [4, 7, 9, 9] [[29, 1, 28, 2], [25, 5, 24, 3, 27, 4, 26], [9, 20, 10, 22, 8, 21, 6, 23, 7], [18, 11, 19, 13, 17, 12, 15, 14, 16]] (by decide +kernel)
theorem b_4_7_9_10 : Box4 [4, 7, 9, 10] 10 0 := smallProof [4, 7, 9, 10] [[29, 3, 26, 1], [27, 6, 25, 5, 22, 4, 28], [30, 2, 24, 9, 20, 8, 21, 7, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_4_7_9_11 : Box4 [4, 7, 9, 11] 11 0 := smallProof [4, 7, 9, 11] [[30, 3, 27, 1], [28, 6, 26, 5, 23, 4, 29], [31, 2, 25, 9, 21, 8, 22, 7, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_7_9_12 : Box4 [4, 7, 9, 12] 12 0 := smallProof [4, 7, 9, 12] [[31, 3, 28, 1], [29, 6, 27, 5, 24, 4, 30], [32, 2, 26, 9, 22, 8, 23, 7, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_7_9 : Box4 [4, 7, 9] 9 1 := by
 apply pushBox b_4_7_9_9
 apply pushBox b_4_7_9_10
 apply pushBox b_4_7_9_11
 apply pushBox b_4_7_9_12
 exact stopBox
theorem b_4_7_10_10 : Box4 [4, 7, 10, 10] 10 0 := smallProof [4, 7, 10, 10] [[31, 1, 30, 2], [27, 5, 26, 3, 29, 4, 28], [10, 21, 9, 22, 8, 23, 7, 24, 6, 25], [20, 11, 19, 12, 18, 13, 17, 14, 16, 15]] (by decide +kernel)
theorem b_4_7_10_11 : Box4 [4, 7, 10, 11] 11 0 := smallProof [4, 7, 10, 11] [[31, 3, 28, 1], [29, 6, 27, 5, 24, 4, 30], [32, 2, 26, 8, 25, 9, 23, 10, 22, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_4_7_10_12 : Box4 [4, 7, 10, 12] 12 0 := smallProof [4, 7, 10, 12] [[32, 3, 29, 1], [30, 6, 28, 5, 25, 4, 31], [33, 2, 27, 8, 26, 9, 24, 10, 23, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_7_10 : Box4 [4, 7, 10] 10 1 := by
 apply pushBox b_4_7_10_10
 apply pushBox b_4_7_10_11
 apply pushBox b_4_7_10_12
 exact stopBox
theorem b_4_7_11_11 : Box4 [4, 7, 11, 11] 11 0 := smallProof [4, 7, 11, 11] [[32, 3, 31, 1], [27, 6, 28, 5, 29, 4, 30], [33, 2, 22, 10, 23, 9, 24, 8, 25, 7, 26], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_4_7_11_12 : Box4 [4, 7, 11, 12] 12 0 := smallProof [4, 7, 11, 12] [[33, 3, 32, 1], [28, 6, 29, 5, 30, 4, 31], [34, 2, 23, 10, 24, 9, 25, 8, 26, 7, 27], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_7_11 : Box4 [4, 7, 11] 11 1 := by
 apply pushBox b_4_7_11_11
 apply pushBox b_4_7_11_12
 exact stopBox
theorem b_4_7_12_12 : Box4 [4, 7, 12, 12] 12 0 := smallProof [4, 7, 12, 12] [[35, 2, 33, 1], [30, 5, 29, 3, 32, 4, 31], [34, 11, 24, 10, 25, 9, 26, 8, 27, 7, 28, 6], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_4_7_12 : Box4 [4, 7, 12] 12 1 := by
 apply pushBox b_4_7_12_12
 exact stopBox
theorem b_4_7 : Box4 [4, 7] 7 2 := by
 apply pushBox b_4_7_7
 apply pushBox b_4_7_8
 apply pushBox b_4_7_9
 apply pushBox b_4_7_10
 apply pushBox b_4_7_11
 apply pushBox b_4_7_12
 exact stopBox
theorem b_8_10_10_10 : Box4 [8, 10, 10, 10] 10 0 := smallProof [8, 10, 10, 10] [[38, 1, 37, 2, 36, 3, 35, 4], [30, 9, 31, 8, 32, 7, 33, 6, 34, 5], [10, 29, 11, 28, 12, 27, 13, 26, 14, 25], [20, 19, 21, 18, 22, 17, 23, 16, 24, 15]] (by decide +kernel)
theorem b_8_10_10_11 : Box4 [8, 10, 10, 11] 11 0 := smallProof [8, 10, 10, 11] [[39, 1, 38, 2, 37, 3, 36, 4], [31, 9, 32, 8, 33, 7, 34, 6, 35, 5], [11, 30, 10, 28, 12, 29, 14, 26, 13, 27], [21, 19, 20, 17, 23, 18, 22, 15, 25, 16, 24]] (by decide +kernel)
theorem b_8_10_10_12 : Box4 [8, 10, 10, 12] 12 0 := smallProof [8, 10, 10, 12] [[40, 1, 39, 2, 38, 3, 37, 4], [32, 9, 33, 8, 34, 7, 35, 6, 36, 5], [12, 30, 11, 31, 10, 27, 14, 28, 13, 29], [22, 20, 21, 18, 23, 19, 25, 17, 24, 15, 26, 16]] (by decide +kernel)
theorem b_8_10_10 : Box4 [8, 10, 10] 10 1 := by
 apply pushBox b_8_10_10_10
 apply pushBox b_8_10_10_11
 apply pushBox b_8_10_10_12
 exact stopBox
theorem b_8_10_11_11 : Box4 [8, 10, 11, 11] 11 0 := smallProof [8, 10, 11, 11] [[40, 1, 39, 2, 38, 3, 37, 4], [32, 9, 33, 8, 34, 7, 35, 6, 36, 5], [11, 31, 10, 29, 13, 30, 12, 27, 15, 28, 14], [22, 20, 21, 18, 24, 19, 23, 16, 26, 17, 25]] (by decide +kernel)
theorem b_8_10_11_12 : Box4 [8, 10, 11, 12] 12 0 := smallProof [8, 10, 11, 12] [[41, 1, 40, 2, 39, 3, 38, 4], [33, 9, 34, 8, 35, 7, 36, 6, 37, 5], [12, 31, 11, 32, 10, 28, 15, 29, 14, 30, 13], [23, 21, 22, 19, 24, 20, 26, 18, 25, 16, 27, 17]] (by decide +kernel)
theorem b_8_10_11 : Box4 [8, 10, 11] 11 1 := by
 apply pushBox b_8_10_11_11
 apply pushBox b_8_10_11_12
 exact stopBox
theorem b_8_10_12_12 : Box4 [8, 10, 12, 12] 12 0 := smallProof [8, 10, 12, 12] [[42, 1, 41, 2, 40, 3, 39, 4], [34, 9, 35, 8, 36, 7, 37, 6, 38, 5], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_8_10_12 : Box4 [8, 10, 12] 12 1 := by
 apply pushBox b_8_10_12_12
 exact stopBox
theorem b_8_10 : Box4 [8, 10] 10 2 := by
 apply pushBox b_8_10_10
 apply pushBox b_8_10_11
 apply pushBox b_8_10_12
 exact stopBox
end Spider.Pack
