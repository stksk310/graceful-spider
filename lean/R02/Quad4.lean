import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_2_3_3_3 : Box4 [2, 3, 3, 3] 3 0 := smallProof [2, 3, 3, 3] [[5, 9], [11, 1, 10], [7, 6, 3], [8, 2, 4]] (by decide +kernel)
theorem b_2_3_3_4 : Box4 [2, 3, 3, 4] 4 0 := smallProof [2, 3, 3, 4] [[6, 5], [4, 7, 9], [8, 3, 10], [12, 1, 11, 2]] (by decide +kernel)
theorem b_2_3_3_5 : Box4 [2, 3, 3, 5] 5 0 := smallProof [2, 3, 3, 5] [[10, 1], [13, 2, 6], [12, 5, 11], [8, 3, 4, 7, 9]] (by decide +kernel)
theorem b_2_3_3_6 : Box4 [2, 3, 3, 6] 6 0 := smallProof [2, 3, 3, 6] [[8, 5], [6, 7, 11], [10, 3, 12], [14, 1, 13, 2, 4, 9]] (by decide +kernel)
theorem b_2_3_3_7 : Box4 [2, 3, 3, 7] 7 0 := smallProof [2, 3, 3, 7] [[12, 1], [15, 2, 8], [14, 5, 13], [10, 3, 6, 7, 11, 9, 4]] (by decide +kernel)
theorem b_2_3_3_8 : Box4 [2, 3, 3, 8] 8 0 := smallProof [2, 3, 3, 8] [[10, 5], [8, 7, 13], [12, 3, 14], [16, 1, 15, 2, 6, 9, 11, 4]] (by decide +kernel)
theorem b_2_3_3_9 : Box4 [2, 3, 3, 9] 9 0 := smallProof [2, 3, 3, 9] [[14, 1], [17, 2, 10], [16, 5, 15], [12, 3, 8, 7, 13, 9, 6, 4, 11]] (by decide +kernel)
theorem b_2_3_3_10 : Box4 [2, 3, 3, 10] 10 0 := smallProof [2, 3, 3, 10] [[12, 5], [10, 7, 15], [14, 3, 16], [18, 1, 17, 2, 8, 9, 13, 4, 6, 11]] (by decide +kernel)
theorem b_2_3_3_11 : Box4 [2, 3, 3, 11] 11 0 := smallProof [2, 3, 3, 11] [[16, 1], [19, 2, 12], [18, 5, 17], [14, 3, 10, 7, 15, 9, 8, 4, 13, 11, 6]] (by decide +kernel)
theorem b_2_3_3_12 : Box4 [2, 3, 3, 12] 12 0 := smallProof [2, 3, 3, 12] [[14, 5], [12, 7, 17], [16, 3, 18], [20, 1, 19, 2, 10, 9, 15, 4, 8, 11, 13, 6]] (by decide +kernel)
theorem b_2_3_3 : Box4 [2, 3, 3] 3 1 := by
 apply pushBox b_2_3_3_3
 apply pushBox b_2_3_3_4
 apply pushBox b_2_3_3_5
 apply pushBox b_2_3_3_6
 apply pushBox b_2_3_3_7
 apply pushBox b_2_3_3_8
 apply pushBox b_2_3_3_9
 apply pushBox b_2_3_3_10
 apply pushBox b_2_3_3_11
 apply pushBox b_2_3_3_12
 exact stopBox
theorem b_2_3_4_4 : Box4 [2, 3, 4, 4] 4 0 := smallProof [2, 3, 4, 4] [[13, 1], [11, 2, 12], [4, 9, 3, 10], [8, 5, 7, 6]] (by decide +kernel)
theorem b_2_3_4_5 : Box4 [2, 3, 4, 5] 5 0 := smallProof [2, 3, 4, 5] [[14, 1], [12, 3, 13], [11, 4, 10, 2], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_2_3_4_6 : Box4 [2, 3, 4, 6] 6 0 := smallProof [2, 3, 4, 6] [[15, 1], [13, 3, 14], [12, 4, 11, 2], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_2_3_4_7 : Box4 [2, 3, 4, 7] 7 0 := smallProof [2, 3, 4, 7] [[16, 1], [14, 3, 15], [13, 4, 12, 2], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_2_3_4_8 : Box4 [2, 3, 4, 8] 8 0 := smallProof [2, 3, 4, 8] [[17, 1], [15, 3, 16], [14, 4, 13, 2], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_2_3_4_9 : Box4 [2, 3, 4, 9] 9 0 := smallProof [2, 3, 4, 9] [[18, 1], [16, 3, 17], [15, 4, 14, 2], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_2_3_4_10 : Box4 [2, 3, 4, 10] 10 0 := smallProof [2, 3, 4, 10] [[19, 1], [17, 3, 18], [16, 4, 15, 2], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_2_3_4_11 : Box4 [2, 3, 4, 11] 11 0 := smallProof [2, 3, 4, 11] [[20, 1], [18, 3, 19], [17, 4, 16, 2], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_2_3_4_12 : Box4 [2, 3, 4, 12] 12 0 := smallProof [2, 3, 4, 12] [[21, 1], [19, 3, 20], [18, 4, 17, 2], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_2_3_4 : Box4 [2, 3, 4] 4 1 := by
 apply pushBox b_2_3_4_4
 apply pushBox b_2_3_4_5
 apply pushBox b_2_3_4_6
 apply pushBox b_2_3_4_7
 apply pushBox b_2_3_4_8
 apply pushBox b_2_3_4_9
 apply pushBox b_2_3_4_10
 apply pushBox b_2_3_4_11
 apply pushBox b_2_3_4_12
 exact stopBox
theorem b_2_3_5_5 : Box4 [2, 3, 5, 5] 5 0 := smallProof [2, 3, 5, 5] [[15, 1], [11, 2, 14], [13, 3, 10, 4, 12], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_2_3_5_6 : Box4 [2, 3, 5, 6] 6 0 := smallProof [2, 3, 5, 6] [[16, 1], [12, 2, 15], [14, 3, 11, 4, 13], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_2_3_5_7 : Box4 [2, 3, 5, 7] 7 0 := smallProof [2, 3, 5, 7] [[17, 1], [13, 2, 16], [15, 3, 12, 4, 14], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_2_3_5_8 : Box4 [2, 3, 5, 8] 8 0 := smallProof [2, 3, 5, 8] [[18, 1], [14, 2, 17], [16, 3, 13, 4, 15], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_2_3_5_9 : Box4 [2, 3, 5, 9] 9 0 := smallProof [2, 3, 5, 9] [[19, 1], [15, 2, 18], [17, 3, 14, 4, 16], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_2_3_5_10 : Box4 [2, 3, 5, 10] 10 0 := smallProof [2, 3, 5, 10] [[20, 1], [16, 2, 19], [18, 3, 15, 4, 17], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_2_3_5_11 : Box4 [2, 3, 5, 11] 11 0 := smallProof [2, 3, 5, 11] [[21, 1], [17, 2, 20], [19, 3, 16, 4, 18], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_2_3_5_12 : Box4 [2, 3, 5, 12] 12 0 := smallProof [2, 3, 5, 12] [[22, 1], [18, 2, 21], [20, 3, 17, 4, 19], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_2_3_5 : Box4 [2, 3, 5] 5 1 := by
 apply pushBox b_2_3_5_5
 apply pushBox b_2_3_5_6
 apply pushBox b_2_3_5_7
 apply pushBox b_2_3_5_8
 apply pushBox b_2_3_5_9
 apply pushBox b_2_3_5_10
 apply pushBox b_2_3_5_11
 apply pushBox b_2_3_5_12
 exact stopBox
theorem b_2_3_6_6 : Box4 [2, 3, 6, 6] 6 0 := smallProof [2, 3, 6, 6] [[17, 2], [16, 3, 15], [14, 4, 13, 5, 12, 1], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_2_3_6_7 : Box4 [2, 3, 6, 7] 7 0 := smallProof [2, 3, 6, 7] [[18, 2], [17, 3, 16], [15, 4, 14, 5, 13, 1], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_2_3_6_8 : Box4 [2, 3, 6, 8] 8 0 := smallProof [2, 3, 6, 8] [[19, 2], [18, 3, 17], [16, 4, 15, 5, 14, 1], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_2_3_6_9 : Box4 [2, 3, 6, 9] 9 0 := smallProof [2, 3, 6, 9] [[20, 2], [19, 3, 18], [17, 4, 16, 5, 15, 1], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_2_3_6_10 : Box4 [2, 3, 6, 10] 10 0 := smallProof [2, 3, 6, 10] [[21, 2], [20, 3, 19], [18, 4, 17, 5, 16, 1], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_2_3_6_11 : Box4 [2, 3, 6, 11] 11 0 := smallProof [2, 3, 6, 11] [[22, 2], [21, 3, 20], [19, 4, 18, 5, 17, 1], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_2_3_6_12 : Box4 [2, 3, 6, 12] 12 0 := smallProof [2, 3, 6, 12] [[23, 2], [22, 3, 21], [20, 4, 19, 5, 18, 1], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_2_3_6 : Box4 [2, 3, 6] 6 1 := by
 apply pushBox b_2_3_6_6
 apply pushBox b_2_3_6_7
 apply pushBox b_2_3_6_8
 apply pushBox b_2_3_6_9
 apply pushBox b_2_3_6_10
 apply pushBox b_2_3_6_11
 apply pushBox b_2_3_6_12
 exact stopBox
theorem b_2_3_7_7 : Box4 [2, 3, 7, 7] 7 0 := smallProof [2, 3, 7, 7] [[19, 1], [17, 2, 18], [14, 5, 13, 3, 16, 4, 15], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_2_3_7_8 : Box4 [2, 3, 7, 8] 8 0 := smallProof [2, 3, 7, 8] [[20, 1], [18, 2, 19], [15, 5, 14, 3, 17, 4, 16], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_2_3_7_9 : Box4 [2, 3, 7, 9] 9 0 := smallProof [2, 3, 7, 9] [[21, 1], [19, 2, 20], [16, 5, 15, 3, 18, 4, 17], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_2_3_7_10 : Box4 [2, 3, 7, 10] 10 0 := smallProof [2, 3, 7, 10] [[22, 1], [20, 2, 21], [17, 5, 16, 3, 19, 4, 18], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_2_3_7_11 : Box4 [2, 3, 7, 11] 11 0 := smallProof [2, 3, 7, 11] [[23, 1], [21, 2, 22], [18, 5, 17, 3, 20, 4, 19], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_2_3_7_12 : Box4 [2, 3, 7, 12] 12 0 := smallProof [2, 3, 7, 12] [[24, 1], [22, 2, 23], [19, 5, 18, 3, 21, 4, 20], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_2_3_7 : Box4 [2, 3, 7] 7 1 := by
 apply pushBox b_2_3_7_7
 apply pushBox b_2_3_7_8
 apply pushBox b_2_3_7_9
 apply pushBox b_2_3_7_10
 apply pushBox b_2_3_7_11
 apply pushBox b_2_3_7_12
 exact stopBox
theorem b_2_3_8_8 : Box4 [2, 3, 8, 8] 8 0 := smallProof [2, 3, 8, 8] [[21, 1], [19, 2, 20], [16, 5, 15, 6, 18, 3, 17, 4], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_3_8_9 : Box4 [2, 3, 8, 9] 9 0 := smallProof [2, 3, 8, 9] [[22, 1], [20, 2, 21], [17, 5, 16, 6, 19, 3, 18, 4], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_3_8_10 : Box4 [2, 3, 8, 10] 10 0 := smallProof [2, 3, 8, 10] [[23, 1], [21, 2, 22], [18, 5, 17, 6, 20, 3, 19, 4], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_3_8_11 : Box4 [2, 3, 8, 11] 11 0 := smallProof [2, 3, 8, 11] [[24, 1], [22, 2, 23], [19, 5, 18, 6, 21, 3, 20, 4], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_3_8_12 : Box4 [2, 3, 8, 12] 12 0 := smallProof [2, 3, 8, 12] [[25, 1], [23, 2, 24], [20, 5, 19, 6, 22, 3, 21, 4], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_3_8 : Box4 [2, 3, 8] 8 1 := by
 apply pushBox b_2_3_8_8
 apply pushBox b_2_3_8_9
 apply pushBox b_2_3_8_10
 apply pushBox b_2_3_8_11
 apply pushBox b_2_3_8_12
 exact stopBox
theorem b_2_3_9_9 : Box4 [2, 3, 9, 9] 9 0 := smallProof [2, 3, 9, 9] [[23, 1], [21, 3, 22], [20, 4, 19, 2, 16, 6, 17, 5, 18], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_3_9_10 : Box4 [2, 3, 9, 10] 10 0 := smallProof [2, 3, 9, 10] [[24, 1], [22, 3, 23], [21, 4, 20, 2, 17, 6, 18, 5, 19], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_3_9_11 : Box4 [2, 3, 9, 11] 11 0 := smallProof [2, 3, 9, 11] [[25, 1], [23, 3, 24], [22, 4, 21, 2, 18, 6, 19, 5, 20], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_3_9_12 : Box4 [2, 3, 9, 12] 12 0 := smallProof [2, 3, 9, 12] [[26, 1], [24, 3, 25], [23, 4, 22, 2, 19, 6, 20, 5, 21], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_3_9 : Box4 [2, 3, 9] 9 1 := by
 apply pushBox b_2_3_9_9
 apply pushBox b_2_3_9_10
 apply pushBox b_2_3_9_11
 apply pushBox b_2_3_9_12
 exact stopBox
theorem b_2_3_10_10 : Box4 [2, 3, 10, 10] 10 0 := smallProof [2, 3, 10, 10] [[25, 1], [23, 2, 24], [20, 4, 21, 3, 22, 7, 18, 6, 19, 5], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_3_10_11 : Box4 [2, 3, 10, 11] 11 0 := smallProof [2, 3, 10, 11] [[26, 1], [24, 2, 25], [21, 4, 22, 3, 23, 7, 19, 6, 20, 5], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_3_10_12 : Box4 [2, 3, 10, 12] 12 0 := smallProof [2, 3, 10, 12] [[27, 1], [25, 2, 26], [22, 4, 23, 3, 24, 7, 20, 6, 21, 5], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_3_10 : Box4 [2, 3, 10] 10 1 := by
 apply pushBox b_2_3_10_10
 apply pushBox b_2_3_10_11
 apply pushBox b_2_3_10_12
 exact stopBox
theorem b_2_3_11_11 : Box4 [2, 3, 11, 11] 11 0 := smallProof [2, 3, 11, 11] [[27, 1], [25, 2, 26], [22, 4, 23, 3, 24, 7, 19, 6, 20, 5, 21], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_3_11_12 : Box4 [2, 3, 11, 12] 12 0 := smallProof [2, 3, 11, 12] [[28, 1], [26, 2, 27], [23, 4, 24, 3, 25, 7, 20, 6, 21, 5, 22], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_3_11 : Box4 [2, 3, 11] 11 1 := by
 apply pushBox b_2_3_11_11
 apply pushBox b_2_3_11_12
 exact stopBox
theorem b_2_3_12_12 : Box4 [2, 3, 12, 12] 12 0 := smallProof [2, 3, 12, 12] [[29, 1], [27, 2, 28], [24, 4, 25, 3, 26, 7, 21, 8, 23, 5, 22, 6], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_3_12 : Box4 [2, 3, 12] 12 1 := by
 apply pushBox b_2_3_12_12
 exact stopBox
theorem b_2_3 : Box4 [2, 3] 3 2 := by
 apply pushBox b_2_3_3
 apply pushBox b_2_3_4
 apply pushBox b_2_3_5
 apply pushBox b_2_3_6
 apply pushBox b_2_3_7
 apply pushBox b_2_3_8
 apply pushBox b_2_3_9
 apply pushBox b_2_3_10
 apply pushBox b_2_3_11
 apply pushBox b_2_3_12
 exact stopBox
theorem b_6_8_8_8 : Box4 [6, 8, 8, 8] 8 0 := smallProof [6, 8, 8, 8] [[30, 1, 29, 2, 28, 3], [24, 7, 25, 6, 26, 5, 27, 4], [8, 23, 9, 22, 10, 21, 11, 20], [16, 15, 17, 14, 18, 13, 19, 12]] (by decide +kernel)
theorem b_6_8_8_9 : Box4 [6, 8, 8, 9] 9 0 := smallProof [6, 8, 8, 9] [[31, 1, 30, 2, 29, 3], [25, 7, 26, 6, 27, 5, 28, 4], [9, 23, 8, 24, 11, 21, 10, 22], [17, 15, 16, 13, 18, 14, 20, 12, 19]] (by decide +kernel)
theorem b_6_8_8_10 : Box4 [6, 8, 8, 10] 10 0 := smallProof [6, 8, 8, 10] [[32, 1, 31, 2, 30, 3], [26, 7, 27, 6, 28, 5, 29, 4], [10, 23, 11, 22, 8, 25, 9, 24], [18, 16, 17, 14, 19, 15, 21, 12, 20, 13]] (by decide +kernel)
theorem b_6_8_8_11 : Box4 [6, 8, 8, 11] 11 0 := smallProof [6, 8, 8, 11] [[33, 1, 32, 2, 31, 3], [27, 7, 28, 6, 29, 5, 30, 4], [11, 23, 10, 24, 9, 25, 8, 26], [19, 15, 18, 16, 17, 12, 22, 13, 21, 14, 20]] (by decide +kernel)
theorem b_6_8_8_12 : Box4 [6, 8, 8, 12] 12 0 := smallProof [6, 8, 8, 12] [[33, 4, 28, 6, 31, 1], [34, 3, 29, 10, 25, 11, 24, 8], [32, 5, 26, 9, 27, 7, 30, 2], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_8_8 : Box4 [6, 8, 8] 8 1 := by
 apply pushBox b_6_8_8_8
 apply pushBox b_6_8_8_9
 apply pushBox b_6_8_8_10
 apply pushBox b_6_8_8_11
 apply pushBox b_6_8_8_12
 exact stopBox
theorem b_6_8_9_9 : Box4 [6, 8, 9, 9] 9 0 := smallProof [6, 8, 9, 9] [[32, 1, 31, 2, 30, 3], [26, 7, 27, 6, 28, 5, 29, 4], [9, 25, 8, 23, 10, 24, 12, 22, 11], [18, 16, 17, 14, 19, 15, 21, 13, 20]] (by decide +kernel)
theorem b_6_8_9_10 : Box4 [6, 8, 9, 10] 10 0 := smallProof [6, 8, 9, 10] [[33, 1, 32, 2, 31, 3], [27, 7, 28, 6, 29, 5, 30, 4], [19, 14, 20, 13, 21, 17, 16, 18, 15], [9, 26, 8, 24, 10, 25, 12, 22, 11, 23]] (by decide +kernel)
theorem b_6_8_9_11 : Box4 [6, 8, 9, 11] 11 0 := smallProof [6, 8, 9, 11] [[34, 1, 33, 2, 32, 3], [28, 7, 29, 6, 30, 5, 31, 4], [11, 24, 12, 26, 10, 25, 8, 27, 9], [20, 16, 19, 17, 18, 13, 23, 14, 22, 15, 21]] (by decide +kernel)
theorem b_6_8_9_12 : Box4 [6, 8, 9, 12] 12 0 := smallProof [6, 8, 9, 12] [[34, 4, 29, 6, 32, 1], [35, 3, 30, 8, 28, 7, 31, 2], [33, 5, 24, 11, 25, 10, 26, 9, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_8_9 : Box4 [6, 8, 9] 9 1 := by
 apply pushBox b_6_8_9_9
 apply pushBox b_6_8_9_10
 apply pushBox b_6_8_9_11
 apply pushBox b_6_8_9_12
 exact stopBox
theorem b_6_8_10_10 : Box4 [6, 8, 10, 10] 10 0 := smallProof [6, 8, 10, 10] [[34, 1, 33, 2, 32, 3], [28, 7, 29, 6, 30, 5, 31, 4], [10, 26, 9, 27, 8, 23, 12, 24, 11, 25], [20, 14, 21, 13, 22, 17, 18, 16, 19, 15]] (by decide +kernel)
theorem b_6_8_10_11 : Box4 [6, 8, 10, 11] 11 0 := smallProof [6, 8, 10, 11] [[35, 1, 34, 2, 33, 3], [29, 7, 30, 6, 31, 5, 32, 4], [11, 24, 12, 26, 10, 25, 8, 28, 9, 27], [21, 14, 22, 13, 23, 17, 18, 16, 19, 15, 20]] (by decide +kernel)
theorem b_6_8_10_12 : Box4 [6, 8, 10, 12] 12 0 := smallProof [6, 8, 10, 12] [[36, 1, 35, 2, 34, 3], [30, 7, 31, 6, 32, 5, 33, 4], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29], [22, 14, 23, 13, 24, 17, 19, 18, 21, 15, 20, 16]] (by decide +kernel)
theorem b_6_8_10 : Box4 [6, 8, 10] 10 1 := by
 apply pushBox b_6_8_10_10
 apply pushBox b_6_8_10_11
 apply pushBox b_6_8_10_12
 exact stopBox
theorem b_6_8_11_11 : Box4 [6, 8, 11, 11] 11 0 := smallProof [6, 8, 11, 11] [[36, 1, 35, 2, 34, 3], [30, 7, 31, 6, 32, 5, 33, 4], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_6_8_11_12 : Box4 [6, 8, 11, 12] 12 0 := smallProof [6, 8, 11, 12] [[37, 1, 36, 2, 35, 3], [31, 7, 32, 6, 33, 5, 34, 4], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_6_8_11 : Box4 [6, 8, 11] 11 1 := by
 apply pushBox b_6_8_11_11
 apply pushBox b_6_8_11_12
 exact stopBox
theorem b_6_8_12_12 : Box4 [6, 8, 12, 12] 12 0 := smallProof [6, 8, 12, 12] [[38, 1, 37, 2, 36, 3], [32, 7, 33, 6, 34, 5, 35, 4], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_6_8_12 : Box4 [6, 8, 12] 12 1 := by
 apply pushBox b_6_8_12_12
 exact stopBox
theorem b_6_8 : Box4 [6, 8] 8 2 := by
 apply pushBox b_6_8_8
 apply pushBox b_6_8_9
 apply pushBox b_6_8_10
 apply pushBox b_6_8_11
 apply pushBox b_6_8_12
 exact stopBox
theorem b_9_10_10_10 : Box4 [9, 10, 10, 10] 10 0 := smallProof [9, 10, 10, 10] [[39, 1, 38, 2, 37, 3, 36, 4, 35], [30, 9, 31, 8, 32, 7, 33, 6, 34, 5], [10, 29, 11, 28, 12, 27, 13, 26, 14, 25], [20, 19, 21, 18, 22, 17, 23, 16, 24, 15]] (by decide +kernel)
theorem b_9_10_10_11 : Box4 [9, 10, 10, 11] 11 0 := smallProof [9, 10, 10, 11] [[40, 1, 39, 2, 38, 3, 37, 4, 36], [31, 9, 32, 8, 33, 7, 34, 6, 35, 5], [11, 30, 10, 28, 12, 29, 14, 26, 13, 27], [21, 19, 20, 17, 23, 18, 22, 15, 25, 16, 24]] (by decide +kernel)
theorem b_9_10_10_12 : Box4 [9, 10, 10, 12] 12 0 := smallProof [9, 10, 10, 12] [[41, 1, 40, 2, 39, 3, 38, 4, 37], [32, 9, 33, 8, 34, 7, 35, 6, 36, 5], [12, 30, 11, 31, 10, 27, 14, 28, 13, 29], [22, 20, 21, 18, 23, 19, 25, 17, 24, 15, 26, 16]] (by decide +kernel)
theorem b_9_10_10 : Box4 [9, 10, 10] 10 1 := by
 apply pushBox b_9_10_10_10
 apply pushBox b_9_10_10_11
 apply pushBox b_9_10_10_12
 exact stopBox
theorem b_9_10_11_11 : Box4 [9, 10, 11, 11] 11 0 := smallProof [9, 10, 11, 11] [[41, 1, 40, 2, 39, 3, 38, 4, 37], [32, 9, 33, 8, 34, 7, 35, 6, 36, 5], [11, 31, 10, 29, 13, 30, 12, 27, 15, 28, 14], [22, 20, 21, 18, 24, 19, 23, 16, 26, 17, 25]] (by decide +kernel)
theorem b_9_10_11_12 : Box4 [9, 10, 11, 12] 12 0 := smallProof [9, 10, 11, 12] [[42, 1, 41, 2, 40, 3, 39, 4, 38], [33, 9, 34, 8, 35, 7, 36, 6, 37, 5], [12, 31, 11, 32, 10, 28, 15, 29, 14, 30, 13], [23, 21, 22, 19, 24, 20, 26, 18, 25, 16, 27, 17]] (by decide +kernel)
theorem b_9_10_11 : Box4 [9, 10, 11] 11 1 := by
 apply pushBox b_9_10_11_11
 apply pushBox b_9_10_11_12
 exact stopBox
theorem b_9_10_12_12 : Box4 [9, 10, 12, 12] 12 0 := smallProof [9, 10, 12, 12] [[43, 1, 42, 2, 41, 3, 40, 4, 39], [34, 9, 35, 8, 36, 7, 37, 6, 38, 5], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_9_10_12 : Box4 [9, 10, 12] 12 1 := by
 apply pushBox b_9_10_12_12
 exact stopBox
theorem b_9_10 : Box4 [9, 10] 10 2 := by
 apply pushBox b_9_10_10
 apply pushBox b_9_10_11
 apply pushBox b_9_10_12
 exact stopBox
end Spider.Pack
