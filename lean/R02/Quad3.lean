import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_3_3_3 : Box4 [1, 3, 3, 3] 3 0 := smallProof [1, 3, 3, 3] [[10], [9, 1, 8], [6, 2, 7], [3, 5, 4]] (by decide +kernel)
theorem b_1_3_3_4 : Box4 [1, 3, 3, 4] 4 0 := smallProof [1, 3, 3, 4] [[11], [10, 1, 9], [7, 2, 8], [4, 5, 3, 6]] (by decide +kernel)
theorem b_1_3_3_5 : Box4 [1, 3, 3, 5] 5 0 := smallProof [1, 3, 3, 5] [[12], [11, 1, 10], [8, 2, 9], [5, 4, 6, 3, 7]] (by decide +kernel)
theorem b_1_3_3_6 : Box4 [1, 3, 3, 6] 6 0 := smallProof [1, 3, 3, 6] [[13], [12, 1, 11], [9, 2, 10], [6, 5, 7, 4, 8, 3]] (by decide +kernel)
theorem b_1_3_3_7 : Box4 [1, 3, 3, 7] 7 0 := smallProof [1, 3, 3, 7] [[14], [13, 1, 12], [10, 2, 11], [7, 5, 6, 3, 9, 4, 8]] (by decide +kernel)
theorem b_1_3_3_8 : Box4 [1, 3, 3, 8] 8 0 := smallProof [1, 3, 3, 8] [[15], [14, 1, 13], [11, 2, 12], [8, 5, 7, 6, 10, 3, 9, 4]] (by decide +kernel)
theorem b_1_3_3_9 : Box4 [1, 3, 3, 9] 9 0 := smallProof [1, 3, 3, 9] [[16], [15, 1, 14], [12, 2, 13], [9, 4, 10, 3, 11, 7, 6, 8, 5]] (by decide +kernel)
theorem b_1_3_3_10 : Box4 [1, 3, 3, 10] 10 0 := smallProof [1, 3, 3, 10] [[17], [16, 1, 15], [13, 2, 14], [10, 4, 11, 3, 12, 7, 8, 6, 9, 5]] (by decide +kernel)
theorem b_1_3_3_11 : Box4 [1, 3, 3, 11] 11 0 := smallProof [1, 3, 3, 11] [[18], [17, 1, 16], [14, 2, 15], [11, 4, 12, 3, 13, 7, 8, 6, 9, 5, 10]] (by decide +kernel)
theorem b_1_3_3_12 : Box4 [1, 3, 3, 12] 12 0 := smallProof [1, 3, 3, 12] [[19], [18, 1, 17], [15, 2, 16], [12, 4, 13, 3, 14, 7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_3_3 : Box4 [1, 3, 3] 3 1 := by
 apply pushBox b_1_3_3_3
 apply pushBox b_1_3_3_4
 apply pushBox b_1_3_3_5
 apply pushBox b_1_3_3_6
 apply pushBox b_1_3_3_7
 apply pushBox b_1_3_3_8
 apply pushBox b_1_3_3_9
 apply pushBox b_1_3_3_10
 apply pushBox b_1_3_3_11
 apply pushBox b_1_3_3_12
 exact stopBox
theorem b_1_3_4_4 : Box4 [1, 3, 4, 4] 4 0 := smallProof [1, 3, 4, 4] [[12], [11, 1, 10], [8, 3, 9, 2], [4, 7, 5, 6]] (by decide +kernel)
theorem b_1_3_4_5 : Box4 [1, 3, 4, 5] 5 0 := smallProof [1, 3, 4, 5] [[13], [12, 1, 11], [9, 3, 10, 2], [5, 8, 4, 6, 7]] (by decide +kernel)
theorem b_1_3_4_6 : Box4 [1, 3, 4, 6] 6 0 := smallProof [1, 3, 4, 6] [[14], [13, 1, 12], [10, 3, 11, 2], [6, 7, 5, 8, 4, 9]] (by decide +kernel)
theorem b_1_3_4_7 : Box4 [1, 3, 4, 7] 7 0 := smallProof [1, 3, 4, 7] [[15], [14, 1, 13], [11, 3, 12, 2], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_3_4_8 : Box4 [1, 3, 4, 8] 8 0 := smallProof [1, 3, 4, 8] [[16], [15, 1, 14], [12, 3, 13, 2], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_3_4_9 : Box4 [1, 3, 4, 9] 9 0 := smallProof [1, 3, 4, 9] [[17], [16, 1, 15], [13, 3, 14, 2], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_3_4_10 : Box4 [1, 3, 4, 10] 10 0 := smallProof [1, 3, 4, 10] [[18], [17, 1, 16], [14, 3, 15, 2], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_3_4_11 : Box4 [1, 3, 4, 11] 11 0 := smallProof [1, 3, 4, 11] [[19], [18, 1, 17], [15, 3, 16, 2], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_3_4_12 : Box4 [1, 3, 4, 12] 12 0 := smallProof [1, 3, 4, 12] [[20], [19, 1, 18], [16, 3, 17, 2], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_3_4 : Box4 [1, 3, 4] 4 1 := by
 apply pushBox b_1_3_4_4
 apply pushBox b_1_3_4_5
 apply pushBox b_1_3_4_6
 apply pushBox b_1_3_4_7
 apply pushBox b_1_3_4_8
 apply pushBox b_1_3_4_9
 apply pushBox b_1_3_4_10
 apply pushBox b_1_3_4_11
 apply pushBox b_1_3_4_12
 exact stopBox
theorem b_1_3_5_5 : Box4 [1, 3, 5, 5] 5 0 := smallProof [1, 3, 5, 5] [[14], [13, 1, 10], [11, 3, 9, 2, 12], [5, 8, 4, 6, 7]] (by decide +kernel)
theorem b_1_3_5_6 : Box4 [1, 3, 5, 6] 6 0 := smallProof [1, 3, 5, 6] [[15], [14, 1, 11], [12, 3, 10, 2, 13], [6, 7, 5, 8, 4, 9]] (by decide +kernel)
theorem b_1_3_5_7 : Box4 [1, 3, 5, 7] 7 0 := smallProof [1, 3, 5, 7] [[16], [15, 1, 12], [13, 3, 11, 2, 14], [7, 6, 8, 5, 9, 4, 10]] (by decide +kernel)
theorem b_1_3_5_8 : Box4 [1, 3, 5, 8] 8 0 := smallProof [1, 3, 5, 8] [[17], [16, 1, 13], [14, 3, 12, 2, 15], [8, 7, 9, 6, 10, 5, 11, 4]] (by decide +kernel)
theorem b_1_3_5_9 : Box4 [1, 3, 5, 9] 9 0 := smallProof [1, 3, 5, 9] [[18], [17, 1, 14], [15, 3, 13, 2, 16], [9, 7, 8, 5, 10, 6, 12, 4, 11]] (by decide +kernel)
theorem b_1_3_5_10 : Box4 [1, 3, 5, 10] 10 0 := smallProof [1, 3, 5, 10] [[19], [18, 1, 15], [16, 3, 14, 2, 17], [10, 8, 9, 6, 11, 7, 13, 4, 12, 5]] (by decide +kernel)
theorem b_1_3_5_11 : Box4 [1, 3, 5, 11] 11 0 := smallProof [1, 3, 5, 11] [[20], [19, 1, 16], [17, 3, 15, 2, 18], [11, 7, 10, 8, 9, 4, 14, 5, 13, 6, 12]] (by decide +kernel)
theorem b_1_3_5_12 : Box4 [1, 3, 5, 12] 12 0 := smallProof [1, 3, 5, 12] [[21], [20, 1, 17], [18, 3, 16, 2, 19], [12, 8, 11, 9, 10, 5, 15, 4, 13, 7, 14, 6]] (by decide +kernel)
theorem b_1_3_5 : Box4 [1, 3, 5] 5 1 := by
 apply pushBox b_1_3_5_5
 apply pushBox b_1_3_5_6
 apply pushBox b_1_3_5_7
 apply pushBox b_1_3_5_8
 apply pushBox b_1_3_5_9
 apply pushBox b_1_3_5_10
 apply pushBox b_1_3_5_11
 apply pushBox b_1_3_5_12
 exact stopBox
theorem b_1_3_6_6 : Box4 [1, 3, 6, 6] 6 0 := smallProof [1, 3, 6, 6] [[16], [15, 1, 14], [12, 2, 13, 4, 11, 3], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_1_3_6_7 : Box4 [1, 3, 6, 7] 7 0 := smallProof [1, 3, 6, 7] [[17], [16, 1, 15], [13, 2, 14, 4, 12, 3], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_3_6_8 : Box4 [1, 3, 6, 8] 8 0 := smallProof [1, 3, 6, 8] [[18], [17, 1, 16], [14, 2, 15, 4, 13, 3], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_3_6_9 : Box4 [1, 3, 6, 9] 9 0 := smallProof [1, 3, 6, 9] [[19], [18, 1, 17], [15, 2, 16, 4, 14, 3], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_3_6_10 : Box4 [1, 3, 6, 10] 10 0 := smallProof [1, 3, 6, 10] [[20], [19, 1, 18], [16, 2, 17, 4, 15, 3], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_3_6_11 : Box4 [1, 3, 6, 11] 11 0 := smallProof [1, 3, 6, 11] [[21], [20, 1, 19], [17, 2, 18, 4, 16, 3], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_3_6_12 : Box4 [1, 3, 6, 12] 12 0 := smallProof [1, 3, 6, 12] [[22], [21, 1, 20], [18, 2, 19, 4, 17, 3], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_3_6 : Box4 [1, 3, 6] 6 1 := by
 apply pushBox b_1_3_6_6
 apply pushBox b_1_3_6_7
 apply pushBox b_1_3_6_8
 apply pushBox b_1_3_6_9
 apply pushBox b_1_3_6_10
 apply pushBox b_1_3_6_11
 apply pushBox b_1_3_6_12
 exact stopBox
theorem b_1_3_7_7 : Box4 [1, 3, 7, 7] 7 0 := smallProof [1, 3, 7, 7] [[18], [17, 1, 16], [14, 2, 15, 4, 12, 3, 13], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_3_7_8 : Box4 [1, 3, 7, 8] 8 0 := smallProof [1, 3, 7, 8] [[19], [18, 1, 17], [15, 2, 16, 4, 13, 3, 14], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_3_7_9 : Box4 [1, 3, 7, 9] 9 0 := smallProof [1, 3, 7, 9] [[20], [19, 1, 18], [16, 2, 17, 4, 14, 3, 15], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_3_7_10 : Box4 [1, 3, 7, 10] 10 0 := smallProof [1, 3, 7, 10] [[21], [20, 1, 19], [17, 2, 18, 4, 15, 3, 16], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_3_7_11 : Box4 [1, 3, 7, 11] 11 0 := smallProof [1, 3, 7, 11] [[22], [21, 1, 20], [18, 2, 19, 4, 16, 3, 17], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_3_7_12 : Box4 [1, 3, 7, 12] 12 0 := smallProof [1, 3, 7, 12] [[23], [22, 1, 21], [19, 2, 20, 4, 17, 3, 18], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_3_7 : Box4 [1, 3, 7] 7 1 := by
 apply pushBox b_1_3_7_7
 apply pushBox b_1_3_7_8
 apply pushBox b_1_3_7_9
 apply pushBox b_1_3_7_10
 apply pushBox b_1_3_7_11
 apply pushBox b_1_3_7_12
 exact stopBox
theorem b_1_3_8_8 : Box4 [1, 3, 8, 8] 8 0 := smallProof [1, 3, 8, 8] [[20], [19, 1, 18], [16, 3, 17, 2, 14, 5, 15, 4], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_3_8_9 : Box4 [1, 3, 8, 9] 9 0 := smallProof [1, 3, 8, 9] [[21], [20, 1, 19], [17, 3, 18, 2, 15, 5, 16, 4], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_3_8_10 : Box4 [1, 3, 8, 10] 10 0 := smallProof [1, 3, 8, 10] [[22], [21, 1, 20], [18, 3, 19, 2, 16, 5, 17, 4], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_3_8_11 : Box4 [1, 3, 8, 11] 11 0 := smallProof [1, 3, 8, 11] [[23], [22, 1, 21], [19, 3, 20, 2, 17, 5, 18, 4], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_3_8_12 : Box4 [1, 3, 8, 12] 12 0 := smallProof [1, 3, 8, 12] [[24], [23, 1, 22], [20, 3, 21, 2, 18, 5, 19, 4], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_3_8 : Box4 [1, 3, 8] 8 1 := by
 apply pushBox b_1_3_8_8
 apply pushBox b_1_3_8_9
 apply pushBox b_1_3_8_10
 apply pushBox b_1_3_8_11
 apply pushBox b_1_3_8_12
 exact stopBox
theorem b_1_3_9_9 : Box4 [1, 3, 9, 9] 9 0 := smallProof [1, 3, 9, 9] [[22], [21, 1, 20], [18, 2, 19, 4, 17, 3, 15, 5, 16], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_3_9_10 : Box4 [1, 3, 9, 10] 10 0 := smallProof [1, 3, 9, 10] [[23], [22, 1, 21], [19, 2, 20, 4, 18, 3, 16, 5, 17], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_3_9_11 : Box4 [1, 3, 9, 11] 11 0 := smallProof [1, 3, 9, 11] [[24], [23, 1, 22], [20, 2, 21, 4, 19, 3, 17, 5, 18], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_3_9_12 : Box4 [1, 3, 9, 12] 12 0 := smallProof [1, 3, 9, 12] [[25], [24, 1, 23], [21, 2, 22, 4, 20, 3, 18, 5, 19], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_3_9 : Box4 [1, 3, 9] 9 1 := by
 apply pushBox b_1_3_9_9
 apply pushBox b_1_3_9_10
 apply pushBox b_1_3_9_11
 apply pushBox b_1_3_9_12
 exact stopBox
theorem b_1_3_10_10 : Box4 [1, 3, 10, 10] 10 0 := smallProof [1, 3, 10, 10] [[24], [23, 1, 22], [20, 2, 21, 4, 19, 3, 17, 6, 18, 5], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_3_10_11 : Box4 [1, 3, 10, 11] 11 0 := smallProof [1, 3, 10, 11] [[25], [24, 1, 23], [21, 2, 22, 4, 20, 3, 18, 6, 19, 5], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_3_10_12 : Box4 [1, 3, 10, 12] 12 0 := smallProof [1, 3, 10, 12] [[26], [25, 1, 24], [22, 2, 23, 4, 21, 3, 19, 6, 20, 5], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_3_10 : Box4 [1, 3, 10] 10 1 := by
 apply pushBox b_1_3_10_10
 apply pushBox b_1_3_10_11
 apply pushBox b_1_3_10_12
 exact stopBox
theorem b_1_3_11_11 : Box4 [1, 3, 11, 11] 11 0 := smallProof [1, 3, 11, 11] [[26], [25, 1, 24], [22, 2, 23, 4, 20, 3, 21, 6, 18, 5, 19], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_3_11_12 : Box4 [1, 3, 11, 12] 12 0 := smallProof [1, 3, 11, 12] [[27], [26, 1, 25], [23, 2, 24, 4, 21, 3, 22, 6, 19, 5, 20], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_3_11 : Box4 [1, 3, 11] 11 1 := by
 apply pushBox b_1_3_11_11
 apply pushBox b_1_3_11_12
 exact stopBox
theorem b_1_3_12_12 : Box4 [1, 3, 12, 12] 12 0 := smallProof [1, 3, 12, 12] [[28], [27, 1, 26], [24, 2, 25, 4, 23, 3, 21, 5, 22, 7, 20, 6], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_3_12 : Box4 [1, 3, 12] 12 1 := by
 apply pushBox b_1_3_12_12
 exact stopBox
theorem b_1_3 : Box4 [1, 3] 3 2 := by
 apply pushBox b_1_3_3
 apply pushBox b_1_3_4
 apply pushBox b_1_3_5
 apply pushBox b_1_3_6
 apply pushBox b_1_3_7
 apply pushBox b_1_3_8
 apply pushBox b_1_3_9
 apply pushBox b_1_3_10
 apply pushBox b_1_3_11
 apply pushBox b_1_3_12
 exact stopBox
theorem b_7_7_7_7 : Box4 [7, 7, 7, 7] 7 0 := smallProof [7, 7, 7, 7] [[28, 1, 27, 2, 26, 3, 25], [21, 6, 22, 5, 23, 4, 24], [7, 20, 8, 19, 9, 18, 10], [14, 15, 13, 16, 12, 17, 11]] (by decide +kernel)
theorem b_7_7_7_8 : Box4 [7, 7, 7, 8] 8 0 := smallProof [7, 7, 7, 8] [[29, 1, 28, 2, 27, 3, 26], [22, 6, 23, 5, 24, 4, 25], [8, 21, 7, 19, 10, 20, 9], [15, 14, 16, 13, 17, 12, 18, 11]] (by decide +kernel)
theorem b_7_7_7_9 : Box4 [7, 7, 7, 9] 9 0 := smallProof [7, 7, 7, 9] [[30, 1, 29, 2, 28, 3, 27], [23, 6, 24, 5, 25, 4, 26], [9, 20, 10, 22, 7, 21, 8], [16, 14, 15, 12, 17, 13, 19, 11, 18]] (by decide +kernel)
theorem b_7_7_7_10 : Box4 [7, 7, 7, 10] 10 0 := smallProof [7, 7, 7, 10] [[27, 5, 21, 8, 20, 9, 23], [29, 3, 24, 7, 22, 4, 28], [31, 1, 26, 6, 25, 2, 30], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_7_7_7_11 : Box4 [7, 7, 7, 11] 11 0 := smallProof [7, 7, 7, 11] [[28, 5, 22, 8, 21, 9, 24], [30, 3, 25, 7, 23, 4, 29], [32, 1, 27, 6, 26, 2, 31], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_7_7_7_12 : Box4 [7, 7, 7, 12] 12 0 := smallProof [7, 7, 7, 12] [[29, 5, 23, 8, 22, 9, 25], [31, 3, 26, 7, 24, 4, 30], [33, 1, 28, 6, 27, 2, 32], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_7_7_7 : Box4 [7, 7, 7] 7 1 := by
 apply pushBox b_7_7_7_7
 apply pushBox b_7_7_7_8
 apply pushBox b_7_7_7_9
 apply pushBox b_7_7_7_10
 apply pushBox b_7_7_7_11
 apply pushBox b_7_7_7_12
 exact stopBox
theorem b_7_7_8_8 : Box4 [7, 7, 8, 8] 8 0 := smallProof [7, 7, 8, 8] [[30, 1, 29, 2, 28, 3, 27], [23, 6, 24, 5, 25, 4, 26], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12]] (by decide +kernel)
theorem b_7_7_8_9 : Box4 [7, 7, 8, 9] 9 0 := smallProof [7, 7, 8, 9] [[31, 1, 30, 2, 29, 3, 28], [24, 6, 25, 5, 26, 4, 27], [9, 21, 10, 20, 7, 23, 8, 22], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_7_7_8_10 : Box4 [7, 7, 8, 10] 10 0 := smallProof [7, 7, 8, 10] [[32, 1, 31, 2, 30, 3, 29], [25, 6, 26, 5, 27, 4, 28], [10, 21, 9, 22, 8, 23, 7, 24], [18, 12, 19, 11, 20, 15, 16, 14, 17, 13]] (by decide +kernel)
theorem b_7_7_8_11 : Box4 [7, 7, 8, 11] 11 0 := smallProof [7, 7, 8, 11] [[33, 1, 29, 6, 27, 3, 32], [30, 5, 23, 9, 22, 10, 25], [31, 4, 26, 7, 24, 8, 28, 2], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_7_7_8_12 : Box4 [7, 7, 8, 12] 12 0 := smallProof [7, 7, 8, 12] [[34, 1, 30, 6, 28, 3, 33], [31, 5, 24, 9, 23, 10, 26], [32, 4, 27, 7, 25, 8, 29, 2], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_7_7_8 : Box4 [7, 7, 8] 8 1 := by
 apply pushBox b_7_7_8_8
 apply pushBox b_7_7_8_9
 apply pushBox b_7_7_8_10
 apply pushBox b_7_7_8_11
 apply pushBox b_7_7_8_12
 exact stopBox
theorem b_7_7_9_9 : Box4 [7, 7, 9, 9] 9 0 := smallProof [7, 7, 9, 9] [[32, 1, 31, 2, 30, 3, 29], [9, 23, 8, 21, 11, 22, 10], [25, 7, 24, 5, 26, 6, 28, 4, 27], [16, 17, 15, 18, 14, 19, 13, 20, 12]] (by decide +kernel)
theorem b_7_7_9_10 : Box4 [7, 7, 9, 10] 10 0 := smallProof [7, 7, 9, 10] [[33, 1, 32, 2, 31, 3, 30], [26, 6, 27, 5, 28, 4, 29], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_7_7_9_11 : Box4 [7, 7, 9, 11] 11 0 := smallProof [7, 7, 9, 11] [[32, 3, 27, 7, 28, 2, 33], [30, 5, 24, 8, 26, 4, 31], [34, 1, 29, 6, 23, 9, 22, 10, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_7_7_9_12 : Box4 [7, 7, 9, 12] 12 0 := smallProof [7, 7, 9, 12] [[33, 3, 28, 7, 29, 2, 34], [31, 5, 25, 8, 27, 4, 32], [35, 1, 30, 6, 24, 9, 23, 10, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_7_7_9 : Box4 [7, 7, 9] 9 1 := by
 apply pushBox b_7_7_9_9
 apply pushBox b_7_7_9_10
 apply pushBox b_7_7_9_11
 apply pushBox b_7_7_9_12
 exact stopBox
theorem b_7_7_10_10 : Box4 [7, 7, 10, 10] 10 0 := smallProof [7, 7, 10, 10] [[34, 1, 33, 2, 32, 3, 31], [27, 6, 28, 5, 29, 4, 30], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_7_7_10_11 : Box4 [7, 7, 10, 11] 11 0 := smallProof [7, 7, 10, 11] [[35, 1, 34, 2, 33, 3, 32], [28, 6, 29, 5, 30, 4, 31], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_7_7_10_12 : Box4 [7, 7, 10, 12] 12 0 := smallProof [7, 7, 10, 12] [[34, 3, 29, 7, 30, 2, 35], [32, 5, 25, 9, 28, 4, 33], [36, 1, 31, 6, 27, 10, 24, 11, 26, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_7_7_10 : Box4 [7, 7, 10] 10 1 := by
 apply pushBox b_7_7_10_10
 apply pushBox b_7_7_10_11
 apply pushBox b_7_7_10_12
 exact stopBox
theorem b_7_7_11_11 : Box4 [7, 7, 11, 11] 11 0 := smallProof [7, 7, 11, 11] [[36, 1, 35, 2, 34, 3, 33], [29, 6, 30, 5, 31, 4, 32], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_7_7_11_12 : Box4 [7, 7, 11, 12] 12 0 := smallProof [7, 7, 11, 12] [[37, 1, 32, 6, 31, 2, 36], [35, 3, 30, 7, 29, 8, 27], [33, 5, 25, 9, 26, 11, 24, 10, 28, 4, 34], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_7_7_11 : Box4 [7, 7, 11] 11 1 := by
 apply pushBox b_7_7_11_11
 apply pushBox b_7_7_11_12
 exact stopBox
theorem b_7_7_12_12 : Box4 [7, 7, 12, 12] 12 0 := smallProof [7, 7, 12, 12] [[38, 1, 37, 2, 36, 3, 35], [31, 6, 32, 5, 33, 4, 34], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_7_7_12 : Box4 [7, 7, 12] 12 1 := by
 apply pushBox b_7_7_12_12
 exact stopBox
theorem b_7_7 : Box4 [7, 7] 7 2 := by
 apply pushBox b_7_7_7
 apply pushBox b_7_7_8
 apply pushBox b_7_7_9
 apply pushBox b_7_7_10
 apply pushBox b_7_7_11
 apply pushBox b_7_7_12
 exact stopBox
theorem b_5_11_11_11 : Box4 [5, 11, 11, 11] 11 0 := smallProof [5, 11, 11, 11] [[38, 1, 37, 2, 36], [33, 4, 34, 3, 35, 7, 30, 6, 31, 5, 32], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_5_11_11_12 : Box4 [5, 11, 11, 12] 12 0 := smallProof [5, 11, 11, 12] [[39, 1, 38, 2, 37], [34, 4, 35, 3, 36, 7, 31, 6, 32, 5, 33], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_5_11_11 : Box4 [5, 11, 11] 11 1 := by
 apply pushBox b_5_11_11_11
 apply pushBox b_5_11_11_12
 exact stopBox
theorem b_5_11_12_12 : Box4 [5, 11, 12, 12] 12 0 := smallProof [5, 11, 12, 12] [[40, 1, 39, 2, 38], [35, 4, 36, 3, 37, 7, 32, 6, 33, 5, 34], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_5_11_12 : Box4 [5, 11, 12] 12 1 := by
 apply pushBox b_5_11_12_12
 exact stopBox
theorem b_5_11 : Box4 [5, 11] 11 2 := by
 apply pushBox b_5_11_11
 apply pushBox b_5_11_12
 exact stopBox
theorem b_11_12_12_12 : Box4 [11, 12, 12, 12] 12 0 := smallProof [11, 12, 12, 12] [[47, 1, 46, 2, 45, 3, 44, 4, 43, 5, 42], [36, 11, 37, 10, 38, 9, 39, 8, 40, 7, 41, 6], [12, 35, 13, 34, 14, 33, 15, 32, 16, 31, 17, 30], [24, 23, 25, 22, 26, 21, 27, 20, 28, 19, 29, 18]] (by decide +kernel)
theorem b_11_12_12 : Box4 [11, 12, 12] 12 1 := by
 apply pushBox b_11_12_12_12
 exact stopBox
theorem b_11_12 : Box4 [11, 12] 12 2 := by
 apply pushBox b_11_12_12
 exact stopBox
end Spider.Pack
