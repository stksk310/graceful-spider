import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_2_2_2_2 : Box4 [2, 2, 2, 2] 2 0 := smallProof [2, 2, 2, 2] [[2, 7], [4, 5], [6, 3], [8, 1]] (by decide +kernel)
theorem b_2_2_2_3 : Box4 [2, 2, 2, 3] 3 0 := smallProof [2, 2, 2, 3] [[2, 7], [4, 5], [6, 3], [9, 1, 8]] (by decide +kernel)
theorem b_2_2_2_4 : Box4 [2, 2, 2, 4] 4 0 := smallProof [2, 2, 2, 4] [[8, 3], [6, 5], [10, 1], [4, 7, 9, 2]] (by decide +kernel)
theorem b_2_2_2_5 : Box4 [2, 2, 2, 5] 5 0 := smallProof [2, 2, 2, 5] [[8, 3], [6, 5], [10, 1], [11, 7, 4, 2, 9]] (by decide +kernel)
theorem b_2_2_2_6 : Box4 [2, 2, 2, 6] 6 0 := smallProof [2, 2, 2, 6] [[10, 3], [8, 5], [12, 1], [6, 7, 11, 2, 4, 9]] (by decide +kernel)
theorem b_2_2_2_7 : Box4 [2, 2, 2, 7] 7 0 := smallProof [2, 2, 2, 7] [[10, 3], [8, 5], [12, 1], [13, 7, 6, 2, 11, 9, 4]] (by decide +kernel)
theorem b_2_2_2_8 : Box4 [2, 2, 2, 8] 8 0 := smallProof [2, 2, 2, 8] [[12, 3], [10, 5], [14, 1], [8, 7, 13, 2, 6, 9, 11, 4]] (by decide +kernel)
theorem b_2_2_2_9 : Box4 [2, 2, 2, 9] 9 0 := smallProof [2, 2, 2, 9] [[12, 3], [10, 5], [14, 1], [15, 7, 8, 2, 13, 9, 6, 4, 11]] (by decide +kernel)
theorem b_2_2_2_10 : Box4 [2, 2, 2, 10] 10 0 := smallProof [2, 2, 2, 10] [[14, 3], [12, 5], [16, 1], [10, 7, 15, 2, 8, 9, 13, 4, 6, 11]] (by decide +kernel)
theorem b_2_2_2_11 : Box4 [2, 2, 2, 11] 11 0 := smallProof [2, 2, 2, 11] [[14, 3], [12, 5], [16, 1], [17, 7, 10, 2, 15, 9, 8, 4, 13, 11, 6]] (by decide +kernel)
theorem b_2_2_2_12 : Box4 [2, 2, 2, 12] 12 0 := smallProof [2, 2, 2, 12] [[16, 3], [14, 5], [18, 1], [12, 7, 17, 2, 10, 9, 15, 4, 8, 11, 13, 6]] (by decide +kernel)
theorem b_2_2_2 : Box4 [2, 2, 2] 2 1 := by
 apply pushBox b_2_2_2_2
 apply pushBox b_2_2_2_3
 apply pushBox b_2_2_2_4
 apply pushBox b_2_2_2_5
 apply pushBox b_2_2_2_6
 apply pushBox b_2_2_2_7
 apply pushBox b_2_2_2_8
 apply pushBox b_2_2_2_9
 apply pushBox b_2_2_2_10
 apply pushBox b_2_2_2_11
 apply pushBox b_2_2_2_12
 exact stopBox
theorem b_2_2_3_3 : Box4 [2, 2, 3, 3] 3 0 := smallProof [2, 2, 3, 3] [[3, 8], [6, 2], [10, 1, 9], [7, 5, 4]] (by decide +kernel)
theorem b_2_2_3_4 : Box4 [2, 2, 3, 4] 4 0 := smallProof [2, 2, 3, 4] [[8, 3], [6, 5], [11, 1, 10], [4, 7, 9, 2]] (by decide +kernel)
theorem b_2_2_3_5 : Box4 [2, 2, 3, 5] 5 0 := smallProof [2, 2, 3, 5] [[12, 5], [6, 2], [11, 1, 10], [8, 3, 4, 7, 9]] (by decide +kernel)
theorem b_2_2_3_6 : Box4 [2, 2, 3, 6] 6 0 := smallProof [2, 2, 3, 6] [[10, 3], [8, 5], [13, 1, 12], [6, 7, 11, 2, 4, 9]] (by decide +kernel)
theorem b_2_2_3_7 : Box4 [2, 2, 3, 7] 7 0 := smallProof [2, 2, 3, 7] [[14, 5], [8, 2], [13, 1, 12], [10, 3, 6, 7, 11, 9, 4]] (by decide +kernel)
theorem b_2_2_3_8 : Box4 [2, 2, 3, 8] 8 0 := smallProof [2, 2, 3, 8] [[12, 3], [10, 5], [15, 1, 14], [8, 7, 13, 2, 6, 9, 11, 4]] (by decide +kernel)
theorem b_2_2_3_9 : Box4 [2, 2, 3, 9] 9 0 := smallProof [2, 2, 3, 9] [[16, 5], [10, 2], [15, 1, 14], [12, 3, 8, 7, 13, 9, 6, 4, 11]] (by decide +kernel)
theorem b_2_2_3_10 : Box4 [2, 2, 3, 10] 10 0 := smallProof [2, 2, 3, 10] [[14, 3], [12, 5], [17, 1, 16], [10, 7, 15, 2, 8, 9, 13, 4, 6, 11]] (by decide +kernel)
theorem b_2_2_3_11 : Box4 [2, 2, 3, 11] 11 0 := smallProof [2, 2, 3, 11] [[18, 5], [12, 2], [17, 1, 16], [14, 3, 10, 7, 15, 9, 8, 4, 13, 11, 6]] (by decide +kernel)
theorem b_2_2_3_12 : Box4 [2, 2, 3, 12] 12 0 := smallProof [2, 2, 3, 12] [[16, 3], [14, 5], [19, 1, 18], [12, 7, 17, 2, 10, 9, 15, 4, 8, 11, 13, 6]] (by decide +kernel)
theorem b_2_2_3 : Box4 [2, 2, 3] 3 1 := by
 apply pushBox b_2_2_3_3
 apply pushBox b_2_2_3_4
 apply pushBox b_2_2_3_5
 apply pushBox b_2_2_3_6
 apply pushBox b_2_2_3_7
 apply pushBox b_2_2_3_8
 apply pushBox b_2_2_3_9
 apply pushBox b_2_2_3_10
 apply pushBox b_2_2_3_11
 apply pushBox b_2_2_3_12
 exact stopBox
theorem b_2_2_4_4 : Box4 [2, 2, 4, 4] 4 0 := smallProof [2, 2, 4, 4] [[10, 3], [12, 1], [8, 5, 11, 2], [4, 9, 7, 6]] (by decide +kernel)
theorem b_2_2_4_5 : Box4 [2, 2, 4, 5] 5 0 := smallProof [2, 2, 4, 5] [[10, 3], [12, 1], [8, 5, 11, 2], [13, 9, 4, 6, 7]] (by decide +kernel)
theorem b_2_2_4_6 : Box4 [2, 2, 4, 6] 6 0 := smallProof [2, 2, 4, 6] [[12, 3], [14, 1], [10, 5, 13, 2], [6, 9, 11, 4, 8, 7]] (by decide +kernel)
theorem b_2_2_4_7 : Box4 [2, 2, 4, 7] 7 0 := smallProof [2, 2, 4, 7] [[12, 3], [14, 1], [10, 5, 13, 2], [15, 9, 6, 4, 11, 7, 8]] (by decide +kernel)
theorem b_2_2_4_8 : Box4 [2, 2, 4, 8] 8 0 := smallProof [2, 2, 4, 8] [[14, 3], [16, 1], [12, 5, 15, 2], [8, 9, 11, 6, 10, 7, 13, 4]] (by decide +kernel)
theorem b_2_2_4_9 : Box4 [2, 2, 4, 9] 9 0 := smallProof [2, 2, 4, 9] [[14, 3], [16, 1], [12, 5, 15, 2], [17, 9, 8, 6, 11, 7, 10, 4, 13]] (by decide +kernel)
theorem b_2_2_4_10 : Box4 [2, 2, 4, 10] 10 0 := smallProof [2, 2, 4, 10] [[16, 3], [18, 1], [14, 5, 17, 2], [10, 9, 15, 4, 12, 7, 11, 8, 6, 13]] (by decide +kernel)
theorem b_2_2_4_11 : Box4 [2, 2, 4, 11] 11 0 := smallProof [2, 2, 4, 11] [[16, 3], [18, 1], [14, 5, 17, 2], [19, 9, 10, 4, 15, 7, 12, 8, 11, 13, 6]] (by decide +kernel)
theorem b_2_2_4_12 : Box4 [2, 2, 4, 12] 12 0 := smallProof [2, 2, 4, 12] [[18, 3], [20, 1], [16, 5, 19, 2], [12, 9, 17, 4, 14, 7, 13, 8, 10, 11, 15, 6]] (by decide +kernel)
theorem b_2_2_4 : Box4 [2, 2, 4] 4 1 := by
 apply pushBox b_2_2_4_4
 apply pushBox b_2_2_4_5
 apply pushBox b_2_2_4_6
 apply pushBox b_2_2_4_7
 apply pushBox b_2_2_4_8
 apply pushBox b_2_2_4_9
 apply pushBox b_2_2_4_10
 apply pushBox b_2_2_4_11
 apply pushBox b_2_2_4_12
 exact stopBox
theorem b_2_2_5_5 : Box4 [2, 2, 5, 5] 5 0 := smallProof [2, 2, 5, 5] [[11, 2], [14, 1], [12, 4, 10, 3, 13], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_2_2_5_6 : Box4 [2, 2, 5, 6] 6 0 := smallProof [2, 2, 5, 6] [[12, 2], [15, 1], [13, 4, 11, 3, 14], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_2_2_5_7 : Box4 [2, 2, 5, 7] 7 0 := smallProof [2, 2, 5, 7] [[13, 2], [16, 1], [14, 4, 12, 3, 15], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_2_2_5_8 : Box4 [2, 2, 5, 8] 8 0 := smallProof [2, 2, 5, 8] [[14, 2], [17, 1], [15, 4, 13, 3, 16], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_2_2_5_9 : Box4 [2, 2, 5, 9] 9 0 := smallProof [2, 2, 5, 9] [[15, 2], [18, 1], [16, 4, 14, 3, 17], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_2_2_5_10 : Box4 [2, 2, 5, 10] 10 0 := smallProof [2, 2, 5, 10] [[16, 2], [19, 1], [17, 4, 15, 3, 18], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_2_2_5_11 : Box4 [2, 2, 5, 11] 11 0 := smallProof [2, 2, 5, 11] [[17, 2], [20, 1], [18, 4, 16, 3, 19], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_2_2_5_12 : Box4 [2, 2, 5, 12] 12 0 := smallProof [2, 2, 5, 12] [[18, 2], [21, 1], [19, 4, 17, 3, 20], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_2_2_5 : Box4 [2, 2, 5] 5 1 := by
 apply pushBox b_2_2_5_5
 apply pushBox b_2_2_5_6
 apply pushBox b_2_2_5_7
 apply pushBox b_2_2_5_8
 apply pushBox b_2_2_5_9
 apply pushBox b_2_2_5_10
 apply pushBox b_2_2_5_11
 apply pushBox b_2_2_5_12
 exact stopBox
theorem b_2_2_6_6 : Box4 [2, 2, 6, 6] 6 0 := smallProof [2, 2, 6, 6] [[14, 3], [16, 1], [12, 5, 15, 2, 10, 7], [6, 11, 13, 4, 8, 9]] (by decide +kernel)
theorem b_2_2_6_7 : Box4 [2, 2, 6, 7] 7 0 := smallProof [2, 2, 6, 7] [[14, 3], [16, 1], [12, 5, 15, 2, 10, 7], [17, 11, 6, 4, 13, 9, 8]] (by decide +kernel)
theorem b_2_2_6_8 : Box4 [2, 2, 6, 8] 8 0 := smallProof [2, 2, 6, 8] [[16, 3], [18, 1], [14, 5, 17, 2, 12, 7], [8, 11, 13, 6, 10, 9, 15, 4]] (by decide +kernel)
theorem b_2_2_6_9 : Box4 [2, 2, 6, 9] 9 0 := smallProof [2, 2, 6, 9] [[16, 3], [18, 1], [14, 5, 17, 2, 12, 7], [19, 11, 8, 6, 13, 9, 10, 4, 15]] (by decide +kernel)
theorem b_2_2_6_10 : Box4 [2, 2, 6, 10] 10 0 := smallProof [2, 2, 6, 10] [[18, 3], [20, 1], [16, 5, 19, 2, 14, 7], [10, 11, 17, 4, 12, 9, 13, 8, 6, 15]] (by decide +kernel)
theorem b_2_2_6_11 : Box4 [2, 2, 6, 11] 11 0 := smallProof [2, 2, 6, 11] [[18, 3], [20, 1], [16, 5, 19, 2, 14, 7], [21, 11, 10, 4, 17, 9, 12, 8, 13, 15, 6]] (by decide +kernel)
theorem b_2_2_6_12 : Box4 [2, 2, 6, 12] 12 0 := smallProof [2, 2, 6, 12] [[20, 3], [22, 1], [18, 5, 21, 2, 16, 7], [12, 11, 19, 4, 14, 9, 15, 8, 10, 13, 17, 6]] (by decide +kernel)
theorem b_2_2_6 : Box4 [2, 2, 6] 6 1 := by
 apply pushBox b_2_2_6_6
 apply pushBox b_2_2_6_7
 apply pushBox b_2_2_6_8
 apply pushBox b_2_2_6_9
 apply pushBox b_2_2_6_10
 apply pushBox b_2_2_6_11
 apply pushBox b_2_2_6_12
 exact stopBox
theorem b_2_2_7_7 : Box4 [2, 2, 7, 7] 7 0 := smallProof [2, 2, 7, 7] [[15, 1], [18, 2], [17, 5, 13, 4, 14, 3, 16], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_2_2_7_8 : Box4 [2, 2, 7, 8] 8 0 := smallProof [2, 2, 7, 8] [[16, 1], [19, 2], [18, 5, 14, 4, 15, 3, 17], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_2_2_7_9 : Box4 [2, 2, 7, 9] 9 0 := smallProof [2, 2, 7, 9] [[17, 1], [20, 2], [19, 5, 15, 4, 16, 3, 18], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_2_2_7_10 : Box4 [2, 2, 7, 10] 10 0 := smallProof [2, 2, 7, 10] [[18, 1], [21, 2], [20, 5, 16, 4, 17, 3, 19], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_2_2_7_11 : Box4 [2, 2, 7, 11] 11 0 := smallProof [2, 2, 7, 11] [[19, 1], [22, 2], [21, 5, 17, 4, 18, 3, 20], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_2_2_7_12 : Box4 [2, 2, 7, 12] 12 0 := smallProof [2, 2, 7, 12] [[20, 1], [23, 2], [22, 5, 18, 4, 19, 3, 21], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_2_2_7 : Box4 [2, 2, 7] 7 1 := by
 apply pushBox b_2_2_7_7
 apply pushBox b_2_2_7_8
 apply pushBox b_2_2_7_9
 apply pushBox b_2_2_7_10
 apply pushBox b_2_2_7_11
 apply pushBox b_2_2_7_12
 exact stopBox
theorem b_2_2_8_8 : Box4 [2, 2, 8, 8] 8 0 := smallProof [2, 2, 8, 8] [[17, 1], [20, 2], [19, 4, 18, 5, 16, 6, 15, 3], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_2_8_9 : Box4 [2, 2, 8, 9] 9 0 := smallProof [2, 2, 8, 9] [[18, 1], [21, 2], [20, 4, 19, 5, 17, 6, 16, 3], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_2_8_10 : Box4 [2, 2, 8, 10] 10 0 := smallProof [2, 2, 8, 10] [[19, 1], [22, 2], [21, 4, 20, 5, 18, 6, 17, 3], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_2_8_11 : Box4 [2, 2, 8, 11] 11 0 := smallProof [2, 2, 8, 11] [[20, 1], [23, 2], [22, 4, 21, 5, 19, 6, 18, 3], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_2_8_12 : Box4 [2, 2, 8, 12] 12 0 := smallProof [2, 2, 8, 12] [[21, 1], [24, 2], [23, 4, 22, 5, 20, 6, 19, 3], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_2_8 : Box4 [2, 2, 8] 8 1 := by
 apply pushBox b_2_2_8_8
 apply pushBox b_2_2_8_9
 apply pushBox b_2_2_8_10
 apply pushBox b_2_2_8_11
 apply pushBox b_2_2_8_12
 exact stopBox
theorem b_2_2_9_9 : Box4 [2, 2, 9, 9] 9 0 := smallProof [2, 2, 9, 9] [[22, 1], [18, 4], [20, 3, 19, 6, 16, 5, 17, 2, 21], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_2_9_10 : Box4 [2, 2, 9, 10] 10 0 := smallProof [2, 2, 9, 10] [[23, 1], [19, 4], [21, 3, 20, 6, 17, 5, 18, 2, 22], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_2_9_11 : Box4 [2, 2, 9, 11] 11 0 := smallProof [2, 2, 9, 11] [[24, 1], [20, 4], [22, 3, 21, 6, 18, 5, 19, 2, 23], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_2_9_12 : Box4 [2, 2, 9, 12] 12 0 := smallProof [2, 2, 9, 12] [[25, 1], [21, 4], [23, 3, 22, 6, 19, 5, 20, 2, 24], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_2_9 : Box4 [2, 2, 9] 9 1 := by
 apply pushBox b_2_2_9_9
 apply pushBox b_2_2_9_10
 apply pushBox b_2_2_9_11
 apply pushBox b_2_2_9_12
 exact stopBox
theorem b_2_2_10_10 : Box4 [2, 2, 10, 10] 10 0 := smallProof [2, 2, 10, 10] [[24, 1], [21, 4], [22, 3, 23, 5, 20, 6, 19, 7, 18, 2], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_2_10_11 : Box4 [2, 2, 10, 11] 11 0 := smallProof [2, 2, 10, 11] [[25, 1], [22, 4], [23, 3, 24, 5, 21, 6, 20, 7, 19, 2], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_2_10_12 : Box4 [2, 2, 10, 12] 12 0 := smallProof [2, 2, 10, 12] [[26, 1], [23, 4], [24, 3, 25, 5, 22, 6, 21, 7, 20, 2], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_2_10 : Box4 [2, 2, 10] 10 1 := by
 apply pushBox b_2_2_10_10
 apply pushBox b_2_2_10_11
 apply pushBox b_2_2_10_12
 exact stopBox
theorem b_2_2_11_11 : Box4 [2, 2, 11, 11] 11 0 := smallProof [2, 2, 11, 11] [[26, 1], [24, 5], [22, 7, 19, 6, 20, 4, 21, 3, 23, 2, 25], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_2_11_12 : Box4 [2, 2, 11, 12] 12 0 := smallProof [2, 2, 11, 12] [[27, 1], [25, 5], [23, 7, 20, 6, 21, 4, 22, 3, 24, 2, 26], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_2_11 : Box4 [2, 2, 11] 11 1 := by
 apply pushBox b_2_2_11_11
 apply pushBox b_2_2_11_12
 exact stopBox
theorem b_2_2_12_12 : Box4 [2, 2, 12, 12] 12 0 := smallProof [2, 2, 12, 12] [[27, 1], [24, 5], [28, 3, 26, 4, 25, 7, 23, 6, 21, 8, 22, 2], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_2_12 : Box4 [2, 2, 12] 12 1 := by
 apply pushBox b_2_2_12_12
 exact stopBox
theorem b_2_2 : Box4 [2, 2] 2 2 := by
 apply pushBox b_2_2_2
 apply pushBox b_2_2_3
 apply pushBox b_2_2_4
 apply pushBox b_2_2_5
 apply pushBox b_2_2_6
 apply pushBox b_2_2_7
 apply pushBox b_2_2_8
 apply pushBox b_2_2_9
 apply pushBox b_2_2_10
 apply pushBox b_2_2_11
 apply pushBox b_2_2_12
 exact stopBox
theorem b_4_8_8_8 : Box4 [4, 8, 8, 8] 8 0 := smallProof [4, 8, 8, 8] [[28, 1, 27, 2], [24, 5, 23, 6, 26, 3, 25, 4], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12]] (by decide +kernel)
theorem b_4_8_8_9 : Box4 [4, 8, 8, 9] 9 0 := smallProof [4, 8, 8, 9] [[29, 1, 28, 2], [25, 5, 24, 6, 27, 3, 26, 4], [9, 21, 10, 20, 7, 23, 8, 22], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_4_8_8_10 : Box4 [4, 8, 8, 10] 10 0 := smallProof [4, 8, 8, 10] [[30, 1, 29, 2], [26, 5, 25, 6, 28, 3, 27, 4], [10, 21, 9, 22, 8, 23, 7, 24], [18, 12, 19, 11, 20, 15, 16, 14, 17, 13]] (by decide +kernel)
theorem b_4_8_8_11 : Box4 [4, 8, 8, 11] 11 0 := smallProof [4, 8, 8, 11] [[30, 4, 28, 1], [31, 3, 25, 5, 26, 8, 27, 2], [29, 6, 22, 10, 23, 9, 24, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_4_8_8_12 : Box4 [4, 8, 8, 12] 12 0 := smallProof [4, 8, 8, 12] [[31, 4, 29, 1], [32, 3, 26, 5, 27, 8, 28, 2], [30, 6, 23, 10, 24, 9, 25, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_8_8 : Box4 [4, 8, 8] 8 1 := by
 apply pushBox b_4_8_8_8
 apply pushBox b_4_8_8_9
 apply pushBox b_4_8_8_10
 apply pushBox b_4_8_8_11
 apply pushBox b_4_8_8_12
 exact stopBox
theorem b_4_8_9_9 : Box4 [4, 8, 9, 9] 9 0 := smallProof [4, 8, 9, 9] [[29, 1, 28, 2], [9, 21, 10, 20, 7, 23, 8, 22], [30, 5, 25, 6, 24, 3, 27, 4, 26], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_4_8_9_10 : Box4 [4, 8, 9, 10] 10 0 := smallProof [4, 8, 9, 10] [[31, 1, 30, 2], [27, 5, 26, 6, 29, 3, 28, 4], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_4_8_9_11 : Box4 [4, 8, 9, 11] 11 0 := smallProof [4, 8, 9, 11] [[31, 4, 29, 1], [32, 3, 26, 5, 27, 8, 28, 2], [30, 6, 24, 7, 23, 9, 22, 10, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_4_8_9_12 : Box4 [4, 8, 9, 12] 12 0 := smallProof [4, 8, 9, 12] [[32, 4, 30, 1], [33, 3, 27, 5, 28, 8, 29, 2], [31, 6, 25, 7, 24, 9, 23, 10, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_8_9 : Box4 [4, 8, 9] 9 1 := by
 apply pushBox b_4_8_9_9
 apply pushBox b_4_8_9_10
 apply pushBox b_4_8_9_11
 apply pushBox b_4_8_9_12
 exact stopBox
theorem b_4_8_10_10 : Box4 [4, 8, 10, 10] 10 0 := smallProof [4, 8, 10, 10] [[32, 1, 31, 2], [28, 5, 27, 6, 30, 3, 29, 4], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_4_8_10_11 : Box4 [4, 8, 10, 11] 11 0 := smallProof [4, 8, 10, 11] [[33, 1, 32, 2], [29, 5, 28, 6, 31, 3, 30, 4], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_4_8_10_12 : Box4 [4, 8, 10, 12] 12 0 := smallProof [4, 8, 10, 12] [[34, 3, 31, 1], [32, 5, 30, 6, 29, 7, 28, 2], [33, 4, 24, 11, 25, 10, 26, 9, 27, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_4_8_10 : Box4 [4, 8, 10] 10 1 := by
 apply pushBox b_4_8_10_10
 apply pushBox b_4_8_10_11
 apply pushBox b_4_8_10_12
 exact stopBox
theorem b_4_8_11_11 : Box4 [4, 8, 11, 11] 11 0 := smallProof [4, 8, 11, 11] [[34, 1, 33, 2], [30, 5, 29, 6, 32, 3, 31, 4], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_4_8_11_12 : Box4 [4, 8, 11, 12] 12 0 := smallProof [4, 8, 11, 12] [[35, 3, 32, 1], [33, 5, 31, 6, 30, 7, 29, 2], [34, 4, 25, 11, 24, 9, 26, 10, 28, 8, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_4_8_11 : Box4 [4, 8, 11] 11 1 := by
 apply pushBox b_4_8_11_11
 apply pushBox b_4_8_11_12
 exact stopBox
theorem b_4_8_12_12 : Box4 [4, 8, 12, 12] 12 0 := smallProof [4, 8, 12, 12] [[36, 1, 35, 2], [32, 5, 31, 6, 34, 3, 33, 4], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_4_8_12 : Box4 [4, 8, 12] 12 1 := by
 apply pushBox b_4_8_12_12
 exact stopBox
theorem b_4_8 : Box4 [4, 8] 8 2 := by
 apply pushBox b_4_8_8
 apply pushBox b_4_8_9
 apply pushBox b_4_8_10
 apply pushBox b_4_8_11
 apply pushBox b_4_8_12
 exact stopBox
theorem b_5_10_10_10 : Box4 [5, 10, 10, 10] 10 0 := smallProof [5, 10, 10, 10] [[35, 1, 34, 2, 33], [30, 4, 31, 3, 32, 7, 28, 6, 29, 5], [10, 26, 9, 27, 8, 23, 12, 24, 11, 25], [20, 14, 21, 13, 22, 17, 18, 16, 19, 15]] (by decide +kernel)
theorem b_5_10_10_11 : Box4 [5, 10, 10, 11] 11 0 := smallProof [5, 10, 10, 11] [[36, 1, 35, 2, 34], [31, 4, 32, 3, 33, 7, 29, 6, 30, 5], [11, 24, 12, 26, 10, 25, 8, 28, 9, 27], [21, 14, 22, 13, 23, 17, 18, 16, 19, 15, 20]] (by decide +kernel)
theorem b_5_10_10_12 : Box4 [5, 10, 10, 12] 12 0 := smallProof [5, 10, 10, 12] [[37, 1, 36, 2, 35], [32, 4, 33, 3, 34, 7, 30, 6, 31, 5], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29], [22, 14, 23, 13, 24, 17, 19, 18, 21, 15, 20, 16]] (by decide +kernel)
theorem b_5_10_10 : Box4 [5, 10, 10] 10 1 := by
 apply pushBox b_5_10_10_10
 apply pushBox b_5_10_10_11
 apply pushBox b_5_10_10_12
 exact stopBox
theorem b_5_10_11_11 : Box4 [5, 10, 11, 11] 11 0 := smallProof [5, 10, 11, 11] [[37, 1, 36, 2, 35], [32, 4, 33, 3, 34, 7, 30, 6, 31, 5], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_5_10_11_12 : Box4 [5, 10, 11, 12] 12 0 := smallProof [5, 10, 11, 12] [[38, 1, 37, 2, 36], [33, 4, 34, 3, 35, 7, 31, 6, 32, 5], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_5_10_11 : Box4 [5, 10, 11] 11 1 := by
 apply pushBox b_5_10_11_11
 apply pushBox b_5_10_11_12
 exact stopBox
theorem b_5_10_12_12 : Box4 [5, 10, 12, 12] 12 0 := smallProof [5, 10, 12, 12] [[39, 1, 38, 2, 37], [34, 4, 35, 3, 36, 7, 32, 6, 33, 5], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_5_10_12 : Box4 [5, 10, 12] 12 1 := by
 apply pushBox b_5_10_12_12
 exact stopBox
theorem b_5_10 : Box4 [5, 10] 10 2 := by
 apply pushBox b_5_10_10
 apply pushBox b_5_10_11
 apply pushBox b_5_10_12
 exact stopBox
theorem b_2_12_12_12 : Box4 [2, 12, 12, 12] 12 0 := smallProof [2, 12, 12, 12] [[38, 1], [36, 2, 37, 4, 35, 3, 33, 5, 34, 7, 32, 6], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_2_12_12 : Box4 [2, 12, 12] 12 1 := by
 apply pushBox b_2_12_12_12
 exact stopBox
theorem b_2_12 : Box4 [2, 12] 12 2 := by
 apply pushBox b_2_12_12
 exact stopBox
theorem b_8_12_12_12 : Box4 [8, 12, 12, 12] 12 0 := smallProof [8, 12, 12, 12] [[44, 1, 43, 2, 42, 3, 41, 4], [36, 10, 35, 8, 37, 9, 39, 7, 38, 5, 40, 6], [12, 34, 11, 32, 13, 33, 15, 31, 14, 29, 16, 30], [24, 22, 23, 20, 25, 21, 27, 19, 26, 17, 28, 18]] (by decide +kernel)
theorem b_8_12_12 : Box4 [8, 12, 12] 12 1 := by
 apply pushBox b_8_12_12_12
 exact stopBox
theorem b_8_12 : Box4 [8, 12] 12 2 := by
 apply pushBox b_8_12_12
 exact stopBox
end Spider.Pack
