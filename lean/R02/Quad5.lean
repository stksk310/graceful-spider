import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_3_3_3_3 : Box4 [3, 3, 3, 3] 3 0 := smallProof [3, 3, 3, 3] [[3, 10, 2], [6, 7, 5], [9, 4, 8], [12, 1, 11]] (by decide +kernel)
theorem b_3_3_3_4 : Box4 [3, 3, 3, 4] 4 0 := smallProof [3, 3, 3, 4] [[13, 1, 8], [4, 7, 9], [6, 5, 10], [11, 3, 12, 2]] (by decide +kernel)
theorem b_3_3_3_5 : Box4 [3, 3, 3, 5] 5 0 := smallProof [3, 3, 3, 5] [[13, 1, 8], [6, 2, 12], [14, 5, 10], [11, 3, 4, 7, 9]] (by decide +kernel)
theorem b_3_3_3_6 : Box4 [3, 3, 3, 6] 6 0 := smallProof [3, 3, 3, 6] [[15, 1, 10], [6, 7, 11], [8, 5, 12], [13, 3, 14, 2, 4, 9]] (by decide +kernel)
theorem b_3_3_3_7 : Box4 [3, 3, 3, 7] 7 0 := smallProof [3, 3, 3, 7] [[15, 1, 10], [8, 2, 14], [16, 5, 12], [13, 3, 6, 7, 11, 9, 4]] (by decide +kernel)
theorem b_3_3_3_8 : Box4 [3, 3, 3, 8] 8 0 := smallProof [3, 3, 3, 8] [[17, 1, 12], [8, 7, 13], [10, 5, 14], [15, 3, 16, 2, 6, 9, 11, 4]] (by decide +kernel)
theorem b_3_3_3_9 : Box4 [3, 3, 3, 9] 9 0 := smallProof [3, 3, 3, 9] [[17, 1, 12], [10, 2, 16], [18, 5, 14], [15, 3, 8, 7, 13, 9, 6, 4, 11]] (by decide +kernel)
theorem b_3_3_3_10 : Box4 [3, 3, 3, 10] 10 0 := smallProof [3, 3, 3, 10] [[19, 1, 14], [10, 7, 15], [12, 5, 16], [17, 3, 18, 2, 8, 9, 13, 4, 6, 11]] (by decide +kernel)
theorem b_3_3_3_11 : Box4 [3, 3, 3, 11] 11 0 := smallProof [3, 3, 3, 11] [[19, 1, 14], [12, 2, 18], [20, 5, 16], [17, 3, 10, 7, 15, 9, 8, 4, 13, 11, 6]] (by decide +kernel)
theorem b_3_3_3_12 : Box4 [3, 3, 3, 12] 12 0 := smallProof [3, 3, 3, 12] [[21, 1, 16], [12, 7, 17], [14, 5, 18], [19, 3, 20, 2, 10, 9, 15, 4, 8, 11, 13, 6]] (by decide +kernel)
theorem b_3_3_3 : Box4 [3, 3, 3] 3 1 := by
 apply pushBox b_3_3_3_3
 apply pushBox b_3_3_3_4
 apply pushBox b_3_3_3_5
 apply pushBox b_3_3_3_6
 apply pushBox b_3_3_3_7
 apply pushBox b_3_3_3_8
 apply pushBox b_3_3_3_9
 apply pushBox b_3_3_3_10
 apply pushBox b_3_3_3_11
 apply pushBox b_3_3_3_12
 exact stopBox
theorem b_3_3_4_4 : Box4 [3, 3, 4, 4] 4 0 := smallProof [3, 3, 4, 4] [[14, 1, 13], [11, 2, 12], [4, 9, 3, 10], [8, 5, 7, 6]] (by decide +kernel)
theorem b_3_3_4_5 : Box4 [3, 3, 4, 5] 5 0 := smallProof [3, 3, 4, 5] [[12, 3, 13], [15, 1, 14], [11, 4, 10, 2], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_3_3_4_6 : Box4 [3, 3, 4, 6] 6 0 := smallProof [3, 3, 4, 6] [[13, 3, 14], [16, 1, 15], [12, 4, 11, 2], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_3_3_4_7 : Box4 [3, 3, 4, 7] 7 0 := smallProof [3, 3, 4, 7] [[14, 3, 15], [17, 1, 16], [13, 4, 12, 2], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_3_3_4_8 : Box4 [3, 3, 4, 8] 8 0 := smallProof [3, 3, 4, 8] [[15, 3, 16], [18, 1, 17], [14, 4, 13, 2], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_3_3_4_9 : Box4 [3, 3, 4, 9] 9 0 := smallProof [3, 3, 4, 9] [[16, 3, 17], [19, 1, 18], [15, 4, 14, 2], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_3_3_4_10 : Box4 [3, 3, 4, 10] 10 0 := smallProof [3, 3, 4, 10] [[17, 3, 18], [20, 1, 19], [16, 4, 15, 2], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_3_3_4_11 : Box4 [3, 3, 4, 11] 11 0 := smallProof [3, 3, 4, 11] [[18, 3, 19], [21, 1, 20], [17, 4, 16, 2], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_3_3_4_12 : Box4 [3, 3, 4, 12] 12 0 := smallProof [3, 3, 4, 12] [[19, 3, 20], [22, 1, 21], [18, 4, 17, 2], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_3_3_4 : Box4 [3, 3, 4] 4 1 := by
 apply pushBox b_3_3_4_4
 apply pushBox b_3_3_4_5
 apply pushBox b_3_3_4_6
 apply pushBox b_3_3_4_7
 apply pushBox b_3_3_4_8
 apply pushBox b_3_3_4_9
 apply pushBox b_3_3_4_10
 apply pushBox b_3_3_4_11
 apply pushBox b_3_3_4_12
 exact stopBox
theorem b_3_3_5_5 : Box4 [3, 3, 5, 5] 5 0 := smallProof [3, 3, 5, 5] [[13, 3, 12], [16, 1, 15], [11, 4, 10, 2, 14], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_3_3_5_6 : Box4 [3, 3, 5, 6] 6 0 := smallProof [3, 3, 5, 6] [[14, 3, 13], [17, 1, 16], [12, 4, 11, 2, 15], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_3_3_5_7 : Box4 [3, 3, 5, 7] 7 0 := smallProof [3, 3, 5, 7] [[15, 3, 14], [18, 1, 17], [13, 4, 12, 2, 16], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_3_3_5_8 : Box4 [3, 3, 5, 8] 8 0 := smallProof [3, 3, 5, 8] [[16, 3, 15], [19, 1, 18], [14, 4, 13, 2, 17], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_3_3_5_9 : Box4 [3, 3, 5, 9] 9 0 := smallProof [3, 3, 5, 9] [[17, 3, 16], [20, 1, 19], [15, 4, 14, 2, 18], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_3_3_5_10 : Box4 [3, 3, 5, 10] 10 0 := smallProof [3, 3, 5, 10] [[18, 3, 17], [21, 1, 20], [16, 4, 15, 2, 19], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_3_3_5_11 : Box4 [3, 3, 5, 11] 11 0 := smallProof [3, 3, 5, 11] [[19, 3, 18], [22, 1, 21], [17, 4, 16, 2, 20], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_3_3_5_12 : Box4 [3, 3, 5, 12] 12 0 := smallProof [3, 3, 5, 12] [[20, 3, 19], [23, 1, 22], [18, 4, 17, 2, 21], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_3_3_5 : Box4 [3, 3, 5] 5 1 := by
 apply pushBox b_3_3_5_5
 apply pushBox b_3_3_5_6
 apply pushBox b_3_3_5_7
 apply pushBox b_3_3_5_8
 apply pushBox b_3_3_5_9
 apply pushBox b_3_3_5_10
 apply pushBox b_3_3_5_11
 apply pushBox b_3_3_5_12
 exact stopBox
theorem b_3_3_6_6 : Box4 [3, 3, 6, 6] 6 0 := smallProof [3, 3, 6, 6] [[14, 4, 16], [18, 1, 17], [15, 2, 13, 5, 12, 3], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_3_3_6_7 : Box4 [3, 3, 6, 7] 7 0 := smallProof [3, 3, 6, 7] [[15, 4, 17], [19, 1, 18], [16, 2, 14, 5, 13, 3], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_3_3_6_8 : Box4 [3, 3, 6, 8] 8 0 := smallProof [3, 3, 6, 8] [[16, 4, 18], [20, 1, 19], [17, 2, 15, 5, 14, 3], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_3_3_6_9 : Box4 [3, 3, 6, 9] 9 0 := smallProof [3, 3, 6, 9] [[17, 4, 19], [21, 1, 20], [18, 2, 16, 5, 15, 3], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_3_3_6_10 : Box4 [3, 3, 6, 10] 10 0 := smallProof [3, 3, 6, 10] [[18, 4, 20], [22, 1, 21], [19, 2, 17, 5, 16, 3], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_3_3_6_11 : Box4 [3, 3, 6, 11] 11 0 := smallProof [3, 3, 6, 11] [[19, 4, 21], [23, 1, 22], [20, 2, 18, 5, 17, 3], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_3_3_6_12 : Box4 [3, 3, 6, 12] 12 0 := smallProof [3, 3, 6, 12] [[20, 4, 22], [24, 1, 23], [21, 2, 19, 5, 18, 3], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_3_3_6 : Box4 [3, 3, 6] 6 1 := by
 apply pushBox b_3_3_6_6
 apply pushBox b_3_3_6_7
 apply pushBox b_3_3_6_8
 apply pushBox b_3_3_6_9
 apply pushBox b_3_3_6_10
 apply pushBox b_3_3_6_11
 apply pushBox b_3_3_6_12
 exact stopBox
theorem b_3_3_7_7 : Box4 [3, 3, 7, 7] 7 0 := smallProof [3, 3, 7, 7] [[18, 2, 19], [15, 3, 17], [20, 1, 14, 4, 13, 5, 16], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_3_3_7_8 : Box4 [3, 3, 7, 8] 8 0 := smallProof [3, 3, 7, 8] [[19, 2, 20], [16, 3, 18], [21, 1, 15, 4, 14, 5, 17], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_3_3_7_9 : Box4 [3, 3, 7, 9] 9 0 := smallProof [3, 3, 7, 9] [[20, 2, 21], [17, 3, 19], [22, 1, 16, 4, 15, 5, 18], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_3_3_7_10 : Box4 [3, 3, 7, 10] 10 0 := smallProof [3, 3, 7, 10] [[21, 2, 22], [18, 3, 20], [23, 1, 17, 4, 16, 5, 19], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_3_3_7_11 : Box4 [3, 3, 7, 11] 11 0 := smallProof [3, 3, 7, 11] [[22, 2, 23], [19, 3, 21], [24, 1, 18, 4, 17, 5, 20], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_3_3_7_12 : Box4 [3, 3, 7, 12] 12 0 := smallProof [3, 3, 7, 12] [[23, 2, 24], [20, 3, 22], [25, 1, 19, 4, 18, 5, 21], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_3_3_7 : Box4 [3, 3, 7] 7 1 := by
 apply pushBox b_3_3_7_7
 apply pushBox b_3_3_7_8
 apply pushBox b_3_3_7_9
 apply pushBox b_3_3_7_10
 apply pushBox b_3_3_7_11
 apply pushBox b_3_3_7_12
 exact stopBox
theorem b_3_3_8_8 : Box4 [3, 3, 8, 8] 8 0 := smallProof [3, 3, 8, 8] [[20, 2, 21], [16, 4, 19], [22, 1, 18, 5, 15, 6, 17, 3], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_3_8_9 : Box4 [3, 3, 8, 9] 9 0 := smallProof [3, 3, 8, 9] [[21, 2, 22], [17, 4, 20], [23, 1, 19, 5, 16, 6, 18, 3], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_3_8_10 : Box4 [3, 3, 8, 10] 10 0 := smallProof [3, 3, 8, 10] [[22, 2, 23], [18, 4, 21], [24, 1, 20, 5, 17, 6, 19, 3], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_3_8_11 : Box4 [3, 3, 8, 11] 11 0 := smallProof [3, 3, 8, 11] [[23, 2, 24], [19, 4, 22], [25, 1, 21, 5, 18, 6, 20, 3], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_3_8_12 : Box4 [3, 3, 8, 12] 12 0 := smallProof [3, 3, 8, 12] [[24, 2, 25], [20, 4, 23], [26, 1, 22, 5, 19, 6, 21, 3], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_3_8 : Box4 [3, 3, 8] 8 1 := by
 apply pushBox b_3_3_8_8
 apply pushBox b_3_3_8_9
 apply pushBox b_3_3_8_10
 apply pushBox b_3_3_8_11
 apply pushBox b_3_3_8_12
 exact stopBox
theorem b_3_3_9_9 : Box4 [3, 3, 9, 9] 9 0 := smallProof [3, 3, 9, 9] [[22, 2, 23], [18, 4, 19], [24, 1, 20, 3, 16, 6, 17, 5, 21], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_3_9_10 : Box4 [3, 3, 9, 10] 10 0 := smallProof [3, 3, 9, 10] [[23, 2, 24], [19, 4, 20], [25, 1, 21, 3, 17, 6, 18, 5, 22], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_3_9_11 : Box4 [3, 3, 9, 11] 11 0 := smallProof [3, 3, 9, 11] [[24, 2, 25], [20, 4, 21], [26, 1, 22, 3, 18, 6, 19, 5, 23], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_3_9_12 : Box4 [3, 3, 9, 12] 12 0 := smallProof [3, 3, 9, 12] [[25, 2, 26], [21, 4, 22], [27, 1, 23, 3, 19, 6, 20, 5, 24], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_3_9 : Box4 [3, 3, 9] 9 1 := by
 apply pushBox b_3_3_9_9
 apply pushBox b_3_3_9_10
 apply pushBox b_3_3_9_11
 apply pushBox b_3_3_9_12
 exact stopBox
theorem b_3_3_10_10 : Box4 [3, 3, 10, 10] 10 0 := smallProof [3, 3, 10, 10] [[25, 3, 24], [23, 4, 21], [26, 2, 22, 6, 20, 5, 18, 7, 19, 1], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_3_10_11 : Box4 [3, 3, 10, 11] 11 0 := smallProof [3, 3, 10, 11] [[26, 3, 25], [24, 4, 22], [27, 2, 23, 6, 21, 5, 19, 7, 20, 1], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_3_10_12 : Box4 [3, 3, 10, 12] 12 0 := smallProof [3, 3, 10, 12] [[27, 3, 26], [25, 4, 23], [28, 2, 24, 6, 22, 5, 20, 7, 21, 1], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_3_10 : Box4 [3, 3, 10] 10 1 := by
 apply pushBox b_3_3_10_10
 apply pushBox b_3_3_10_11
 apply pushBox b_3_3_10_12
 exact stopBox
theorem b_3_3_11_11 : Box4 [3, 3, 11, 11] 11 0 := smallProof [3, 3, 11, 11] [[28, 1, 25], [23, 4, 22], [26, 6, 21, 5, 19, 7, 20, 3, 24, 2, 27], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_3_11_12 : Box4 [3, 3, 11, 12] 12 0 := smallProof [3, 3, 11, 12] [[29, 1, 26], [24, 4, 23], [27, 6, 22, 5, 20, 7, 21, 3, 25, 2, 28], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_3_11 : Box4 [3, 3, 11] 11 1 := by
 apply pushBox b_3_3_11_11
 apply pushBox b_3_3_11_12
 exact stopBox
theorem b_3_3_12_12 : Box4 [3, 3, 12, 12] 12 0 := smallProof [3, 3, 12, 12] [[30, 2, 28], [29, 4, 24], [27, 6, 23, 5, 21, 8, 22, 7, 26, 3, 25, 1], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_3_12 : Box4 [3, 3, 12] 12 1 := by
 apply pushBox b_3_3_12_12
 exact stopBox
theorem b_3_3 : Box4 [3, 3] 3 2 := by
 apply pushBox b_3_3_3
 apply pushBox b_3_3_4
 apply pushBox b_3_3_5
 apply pushBox b_3_3_6
 apply pushBox b_3_3_7
 apply pushBox b_3_3_8
 apply pushBox b_3_3_9
 apply pushBox b_3_3_10
 apply pushBox b_3_3_11
 apply pushBox b_3_3_12
 exact stopBox
theorem b_2_9_9_9 : Box4 [2, 9, 9, 9] 9 0 := smallProof [2, 9, 9, 9] [[29, 1], [27, 2, 28, 4, 26, 3, 24, 5, 25], [9, 20, 10, 22, 8, 21, 6, 23, 7], [18, 11, 19, 13, 17, 12, 15, 14, 16]] (by decide +kernel)
theorem b_2_9_9_10 : Box4 [2, 9, 9, 10] 10 0 := smallProof [2, 9, 9, 10] [[29, 1], [26, 6, 25, 2, 27, 5, 22, 4, 28], [30, 3, 24, 9, 20, 8, 21, 7, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_2_9_9_11 : Box4 [2, 9, 9, 11] 11 0 := smallProof [2, 9, 9, 11] [[30, 1], [27, 6, 26, 2, 28, 5, 23, 4, 29], [31, 3, 25, 9, 21, 8, 22, 7, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_2_9_9_12 : Box4 [2, 9, 9, 12] 12 0 := smallProof [2, 9, 9, 12] [[31, 1], [28, 6, 27, 2, 29, 5, 24, 4, 30], [32, 3, 26, 9, 22, 8, 23, 7, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_9_9 : Box4 [2, 9, 9] 9 1 := by
 apply pushBox b_2_9_9_9
 apply pushBox b_2_9_9_10
 apply pushBox b_2_9_9_11
 apply pushBox b_2_9_9_12
 exact stopBox
theorem b_2_9_10_10 : Box4 [2, 9, 10, 10] 10 0 := smallProof [2, 9, 10, 10] [[31, 1], [29, 2, 30, 4, 28, 3, 26, 5, 27], [10, 21, 9, 22, 8, 23, 7, 24, 6, 25], [20, 11, 19, 12, 18, 13, 17, 14, 16, 15]] (by decide +kernel)
theorem b_2_9_10_11 : Box4 [2, 9, 10, 11] 11 0 := smallProof [2, 9, 10, 11] [[31, 1], [28, 6, 27, 2, 29, 5, 24, 4, 30], [32, 3, 26, 8, 25, 9, 23, 10, 22, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_2_9_10_12 : Box4 [2, 9, 10, 12] 12 0 := smallProof [2, 9, 10, 12] [[32, 1], [29, 6, 28, 2, 30, 5, 25, 4, 31], [33, 3, 27, 8, 26, 9, 24, 10, 23, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_2_9_10 : Box4 [2, 9, 10] 10 1 := by
 apply pushBox b_2_9_10_10
 apply pushBox b_2_9_10_11
 apply pushBox b_2_9_10_12
 exact stopBox
theorem b_2_9_11_11 : Box4 [2, 9, 11, 11] 11 0 := smallProof [2, 9, 11, 11] [[33, 1], [29, 7, 26, 6, 27, 4, 28, 2, 32], [31, 3, 30, 5, 23, 10, 22, 8, 25, 9, 24], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_2_9_11_12 : Box4 [2, 9, 11, 12] 12 0 := smallProof [2, 9, 11, 12] [[34, 1], [30, 7, 27, 6, 28, 4, 29, 2, 33], [32, 3, 31, 5, 24, 10, 23, 8, 26, 9, 25], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_2_9_11 : Box4 [2, 9, 11] 11 1 := by
 apply pushBox b_2_9_11_11
 apply pushBox b_2_9_11_12
 exact stopBox
theorem b_2_9_12_12 : Box4 [2, 9, 12, 12] 12 0 := smallProof [2, 9, 12, 12] [[35, 1], [33, 3, 32, 6, 29, 5, 30, 2, 34], [31, 4, 26, 8, 27, 7, 28, 11, 24, 10, 25, 9], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_2_9_12 : Box4 [2, 9, 12] 12 1 := by
 apply pushBox b_2_9_12_12
 exact stopBox
theorem b_2_9 : Box4 [2, 9] 9 2 := by
 apply pushBox b_2_9_9
 apply pushBox b_2_9_10
 apply pushBox b_2_9_11
 apply pushBox b_2_9_12
 exact stopBox
theorem b_8_9_9_9 : Box4 [8, 9, 9, 9] 9 0 := smallProof [8, 9, 9, 9] [[35, 1, 34, 2, 33, 3, 32, 4], [27, 8, 28, 7, 29, 6, 30, 5, 31], [9, 26, 10, 25, 11, 24, 12, 23, 13], [18, 19, 17, 20, 16, 21, 15, 22, 14]] (by decide +kernel)
theorem b_8_9_9_10 : Box4 [8, 9, 9, 10] 10 0 := smallProof [8, 9, 9, 10] [[36, 1, 35, 2, 34, 3, 33, 4], [28, 8, 29, 7, 30, 6, 31, 5, 32], [10, 27, 9, 25, 11, 26, 13, 24, 12], [19, 18, 20, 17, 21, 16, 22, 15, 23, 14]] (by decide +kernel)
theorem b_8_9_9_11 : Box4 [8, 9, 9, 11] 11 0 := smallProof [8, 9, 9, 11] [[37, 1, 36, 2, 35, 3, 34, 4], [29, 8, 30, 7, 31, 6, 32, 5, 33], [20, 18, 19, 16, 21, 17, 23, 15, 22], [9, 28, 10, 27, 11, 26, 12, 25, 13, 24, 14]] (by decide +kernel)
theorem b_8_9_9_12 : Box4 [8, 9, 9, 12] 12 0 := smallProof [8, 9, 9, 12] [[38, 1, 37, 2, 36, 3, 35, 4], [30, 8, 31, 7, 32, 6, 33, 5, 34], [12, 26, 13, 28, 11, 27, 9, 29, 10], [21, 19, 20, 17, 22, 18, 24, 16, 23, 14, 25, 15]] (by decide +kernel)
theorem b_8_9_9 : Box4 [8, 9, 9] 9 1 := by
 apply pushBox b_8_9_9_9
 apply pushBox b_8_9_9_10
 apply pushBox b_8_9_9_11
 apply pushBox b_8_9_9_12
 exact stopBox
theorem b_8_9_10_10 : Box4 [8, 9, 10, 10] 10 0 := smallProof [8, 9, 10, 10] [[37, 1, 36, 2, 35, 3, 34, 4], [29, 8, 30, 7, 31, 6, 32, 5, 33], [10, 28, 9, 26, 11, 27, 13, 24, 12, 25], [20, 18, 19, 16, 21, 17, 23, 14, 22, 15]] (by decide +kernel)
theorem b_8_9_10_11 : Box4 [8, 9, 10, 11] 11 0 := smallProof [8, 9, 10, 11] [[38, 1, 37, 2, 36, 3, 35, 4], [30, 8, 31, 7, 32, 6, 33, 5, 34], [11, 28, 10, 29, 9, 25, 13, 26, 12, 27], [21, 17, 20, 18, 19, 14, 24, 15, 23, 16, 22]] (by decide +kernel)
theorem b_8_9_10_12 : Box4 [8, 9, 10, 12] 12 0 := smallProof [8, 9, 10, 12] [[39, 1, 38, 2, 37, 3, 36, 4], [31, 8, 32, 7, 33, 6, 34, 5, 35], [12, 26, 13, 28, 11, 27, 9, 30, 10, 29], [22, 18, 21, 19, 20, 15, 25, 14, 23, 17, 24, 16]] (by decide +kernel)
theorem b_8_9_10 : Box4 [8, 9, 10] 10 1 := by
 apply pushBox b_8_9_10_10
 apply pushBox b_8_9_10_11
 apply pushBox b_8_9_10_12
 exact stopBox
theorem b_8_9_11_11 : Box4 [8, 9, 11, 11] 11 0 := smallProof [8, 9, 11, 11] [[39, 1, 38, 2, 37, 3, 36, 4], [31, 8, 32, 7, 33, 6, 34, 5, 35], [11, 29, 10, 30, 9, 26, 14, 27, 13, 28, 12], [22, 18, 21, 19, 20, 15, 25, 16, 24, 17, 23]] (by decide +kernel)
theorem b_8_9_11_12 : Box4 [8, 9, 11, 12] 12 0 := smallProof [8, 9, 11, 12] [[40, 1, 39, 2, 38, 3, 37, 4], [32, 8, 33, 7, 34, 6, 35, 5, 36], [12, 28, 13, 27, 14, 31, 9, 30, 10, 29, 11], [23, 19, 22, 20, 21, 16, 26, 15, 24, 18, 25, 17]] (by decide +kernel)
theorem b_8_9_11 : Box4 [8, 9, 11] 11 1 := by
 apply pushBox b_8_9_11_11
 apply pushBox b_8_9_11_12
 exact stopBox
theorem b_8_9_12_12 : Box4 [8, 9, 12, 12] 12 0 := smallProof [8, 9, 12, 12] [[41, 1, 40, 2, 39, 3, 38, 4], [33, 8, 34, 7, 35, 6, 36, 5, 37], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_8_9_12 : Box4 [8, 9, 12] 12 1 := by
 apply pushBox b_8_9_12_12
 exact stopBox
theorem b_8_9 : Box4 [8, 9] 9 2 := by
 apply pushBox b_8_9_9
 apply pushBox b_8_9_10
 apply pushBox b_8_9_11
 apply pushBox b_8_9_12
 exact stopBox
end Spider.Pack
