import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_4_4_4 : Box4 [1, 4, 4, 4] 4 0 := smallProof [1, 4, 4, 4] [[13], [4, 9, 3, 10], [8, 5, 7, 6], [12, 1, 11, 2]] (by decide +kernel)
theorem b_1_4_4_5 : Box4 [1, 4, 4, 5] 5 0 := smallProof [1, 4, 4, 5] [[14], [4, 9, 3, 10], [8, 5, 7, 6], [13, 1, 12, 2, 11]] (by decide +kernel)
theorem b_1_4_4_6 : Box4 [1, 4, 4, 6] 6 0 := smallProof [1, 4, 4, 6] [[15], [4, 11, 5, 10], [8, 7, 9, 6], [14, 1, 13, 2, 12, 3]] (by decide +kernel)
theorem b_1_4_4_7 : Box4 [1, 4, 4, 7] 7 0 := smallProof [1, 4, 4, 7] [[16], [4, 11, 5, 10], [8, 7, 9, 6], [15, 1, 14, 2, 13, 3, 12]] (by decide +kernel)
theorem b_1_4_4_8 : Box4 [1, 4, 4, 8] 8 0 := smallProof [1, 4, 4, 8] [[17], [16, 1, 15, 2], [12, 5, 11, 6], [8, 9, 7, 10, 14, 3, 13, 4]] (by decide +kernel)
theorem b_1_4_4_9 : Box4 [1, 4, 4, 9] 9 0 := smallProof [1, 4, 4, 9] [[18], [16, 1, 15, 2], [12, 5, 11, 6], [17, 9, 8, 10, 7, 3, 14, 4, 13]] (by decide +kernel)
theorem b_1_4_4_10 : Box4 [1, 4, 4, 10] 10 0 := smallProof [1, 4, 4, 10] [[19], [16, 3, 17, 2], [12, 7, 13, 6], [18, 1, 9, 10, 8, 11, 15, 4, 14, 5]] (by decide +kernel)
theorem b_1_4_4_11 : Box4 [1, 4, 4, 11] 11 0 := smallProof [1, 4, 4, 11] [[20], [16, 3, 17, 2], [12, 7, 13, 6], [19, 1, 18, 10, 9, 11, 8, 4, 15, 5, 14]] (by decide +kernel)
theorem b_1_4_4_12 : Box4 [1, 4, 4, 12] 12 0 := smallProof [1, 4, 4, 12] [[21], [20, 1, 19, 2], [16, 5, 15, 6], [12, 9, 11, 10, 18, 3, 17, 4, 8, 13, 7, 14]] (by decide +kernel)
theorem b_1_4_4 : Box4 [1, 4, 4] 4 1 := by
 apply pushBox b_1_4_4_4
 apply pushBox b_1_4_4_5
 apply pushBox b_1_4_4_6
 apply pushBox b_1_4_4_7
 apply pushBox b_1_4_4_8
 apply pushBox b_1_4_4_9
 apply pushBox b_1_4_4_10
 apply pushBox b_1_4_4_11
 apply pushBox b_1_4_4_12
 exact stopBox
theorem b_1_4_5_5 : Box4 [1, 4, 5, 5] 5 0 := smallProof [1, 4, 5, 5] [[15], [14, 1, 13, 2], [10, 4, 11, 3, 12], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_1_4_5_6 : Box4 [1, 4, 5, 6] 6 0 := smallProof [1, 4, 5, 6] [[16], [15, 1, 14, 2], [11, 4, 12, 3, 13], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_1_4_5_7 : Box4 [1, 4, 5, 7] 7 0 := smallProof [1, 4, 5, 7] [[17], [16, 1, 15, 2], [12, 4, 13, 3, 14], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_4_5_8 : Box4 [1, 4, 5, 8] 8 0 := smallProof [1, 4, 5, 8] [[18], [17, 1, 16, 2], [13, 4, 14, 3, 15], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_4_5_9 : Box4 [1, 4, 5, 9] 9 0 := smallProof [1, 4, 5, 9] [[19], [18, 1, 17, 2], [14, 4, 15, 3, 16], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_4_5_10 : Box4 [1, 4, 5, 10] 10 0 := smallProof [1, 4, 5, 10] [[20], [19, 1, 18, 2], [15, 4, 16, 3, 17], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_4_5_11 : Box4 [1, 4, 5, 11] 11 0 := smallProof [1, 4, 5, 11] [[21], [20, 1, 19, 2], [16, 4, 17, 3, 18], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_4_5_12 : Box4 [1, 4, 5, 12] 12 0 := smallProof [1, 4, 5, 12] [[22], [21, 1, 20, 2], [17, 4, 18, 3, 19], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_4_5 : Box4 [1, 4, 5] 5 1 := by
 apply pushBox b_1_4_5_5
 apply pushBox b_1_4_5_6
 apply pushBox b_1_4_5_7
 apply pushBox b_1_4_5_8
 apply pushBox b_1_4_5_9
 apply pushBox b_1_4_5_10
 apply pushBox b_1_4_5_11
 apply pushBox b_1_4_5_12
 exact stopBox
theorem b_1_4_6_6 : Box4 [1, 4, 6, 6] 6 0 := smallProof [1, 4, 6, 6] [[17], [16, 1, 15, 2], [12, 5, 13, 4, 14, 3], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_1_4_6_7 : Box4 [1, 4, 6, 7] 7 0 := smallProof [1, 4, 6, 7] [[18], [17, 1, 16, 2], [13, 5, 14, 4, 15, 3], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_1_4_6_8 : Box4 [1, 4, 6, 8] 8 0 := smallProof [1, 4, 6, 8] [[19], [18, 1, 17, 2], [14, 5, 15, 4, 16, 3], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_4_6_9 : Box4 [1, 4, 6, 9] 9 0 := smallProof [1, 4, 6, 9] [[20], [19, 1, 18, 2], [15, 5, 16, 4, 17, 3], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_4_6_10 : Box4 [1, 4, 6, 10] 10 0 := smallProof [1, 4, 6, 10] [[21], [20, 1, 19, 2], [16, 5, 17, 4, 18, 3], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_4_6_11 : Box4 [1, 4, 6, 11] 11 0 := smallProof [1, 4, 6, 11] [[22], [21, 1, 20, 2], [17, 5, 18, 4, 19, 3], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_4_6_12 : Box4 [1, 4, 6, 12] 12 0 := smallProof [1, 4, 6, 12] [[23], [22, 1, 21, 2], [18, 5, 19, 4, 20, 3], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_4_6 : Box4 [1, 4, 6] 6 1 := by
 apply pushBox b_1_4_6_6
 apply pushBox b_1_4_6_7
 apply pushBox b_1_4_6_8
 apply pushBox b_1_4_6_9
 apply pushBox b_1_4_6_10
 apply pushBox b_1_4_6_11
 apply pushBox b_1_4_6_12
 exact stopBox
theorem b_1_4_7_7 : Box4 [1, 4, 7, 7] 7 0 := smallProof [1, 4, 7, 7] [[19], [18, 1, 17, 2], [14, 5, 13, 3, 16, 4, 15], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_1_4_7_8 : Box4 [1, 4, 7, 8] 8 0 := smallProof [1, 4, 7, 8] [[20], [19, 1, 18, 2], [15, 5, 14, 3, 17, 4, 16], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_4_7_9 : Box4 [1, 4, 7, 9] 9 0 := smallProof [1, 4, 7, 9] [[21], [20, 1, 19, 2], [16, 5, 15, 3, 18, 4, 17], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_4_7_10 : Box4 [1, 4, 7, 10] 10 0 := smallProof [1, 4, 7, 10] [[22], [21, 1, 20, 2], [17, 5, 16, 3, 19, 4, 18], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_4_7_11 : Box4 [1, 4, 7, 11] 11 0 := smallProof [1, 4, 7, 11] [[23], [22, 1, 21, 2], [18, 5, 17, 3, 20, 4, 19], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_4_7_12 : Box4 [1, 4, 7, 12] 12 0 := smallProof [1, 4, 7, 12] [[24], [23, 1, 22, 2], [19, 5, 18, 3, 21, 4, 20], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_4_7 : Box4 [1, 4, 7] 7 1 := by
 apply pushBox b_1_4_7_7
 apply pushBox b_1_4_7_8
 apply pushBox b_1_4_7_9
 apply pushBox b_1_4_7_10
 apply pushBox b_1_4_7_11
 apply pushBox b_1_4_7_12
 exact stopBox
theorem b_1_4_8_8 : Box4 [1, 4, 8, 8] 8 0 := smallProof [1, 4, 8, 8] [[21], [20, 1, 19, 2], [16, 5, 15, 6, 18, 3, 17, 4], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_1_4_8_9 : Box4 [1, 4, 8, 9] 9 0 := smallProof [1, 4, 8, 9] [[22], [21, 1, 20, 2], [17, 5, 16, 6, 19, 3, 18, 4], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_4_8_10 : Box4 [1, 4, 8, 10] 10 0 := smallProof [1, 4, 8, 10] [[23], [22, 1, 21, 2], [18, 5, 17, 6, 20, 3, 19, 4], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_4_8_11 : Box4 [1, 4, 8, 11] 11 0 := smallProof [1, 4, 8, 11] [[24], [23, 1, 22, 2], [19, 5, 18, 6, 21, 3, 20, 4], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_4_8_12 : Box4 [1, 4, 8, 12] 12 0 := smallProof [1, 4, 8, 12] [[25], [24, 1, 23, 2], [20, 5, 19, 6, 22, 3, 21, 4], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_4_8 : Box4 [1, 4, 8] 8 1 := by
 apply pushBox b_1_4_8_8
 apply pushBox b_1_4_8_9
 apply pushBox b_1_4_8_10
 apply pushBox b_1_4_8_11
 apply pushBox b_1_4_8_12
 exact stopBox
theorem b_1_4_9_9 : Box4 [1, 4, 9, 9] 9 0 := smallProof [1, 4, 9, 9] [[23], [21, 1, 20, 2], [22, 5, 17, 6, 16, 3, 19, 4, 18], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_4_9_10 : Box4 [1, 4, 9, 10] 10 0 := smallProof [1, 4, 9, 10] [[24], [22, 1, 21, 2], [23, 5, 18, 6, 17, 3, 20, 4, 19], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_4_9_11 : Box4 [1, 4, 9, 11] 11 0 := smallProof [1, 4, 9, 11] [[25], [23, 1, 22, 2], [24, 5, 19, 6, 18, 3, 21, 4, 20], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_4_9_12 : Box4 [1, 4, 9, 12] 12 0 := smallProof [1, 4, 9, 12] [[26], [24, 1, 23, 2], [25, 5, 20, 6, 19, 3, 22, 4, 21], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_4_9 : Box4 [1, 4, 9] 9 1 := by
 apply pushBox b_1_4_9_9
 apply pushBox b_1_4_9_10
 apply pushBox b_1_4_9_11
 apply pushBox b_1_4_9_12
 exact stopBox
theorem b_1_4_10_10 : Box4 [1, 4, 10, 10] 10 0 := smallProof [1, 4, 10, 10] [[25], [24, 1, 23, 2], [20, 4, 21, 3, 22, 7, 18, 6, 19, 5], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_4_10_11 : Box4 [1, 4, 10, 11] 11 0 := smallProof [1, 4, 10, 11] [[26], [25, 1, 24, 2], [21, 4, 22, 3, 23, 7, 19, 6, 20, 5], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_4_10_12 : Box4 [1, 4, 10, 12] 12 0 := smallProof [1, 4, 10, 12] [[27], [26, 1, 25, 2], [22, 4, 23, 3, 24, 7, 20, 6, 21, 5], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_4_10 : Box4 [1, 4, 10] 10 1 := by
 apply pushBox b_1_4_10_10
 apply pushBox b_1_4_10_11
 apply pushBox b_1_4_10_12
 exact stopBox
theorem b_1_4_11_11 : Box4 [1, 4, 11, 11] 11 0 := smallProof [1, 4, 11, 11] [[27], [26, 1, 25, 2], [22, 4, 23, 3, 24, 7, 19, 6, 20, 5, 21], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_4_11_12 : Box4 [1, 4, 11, 12] 12 0 := smallProof [1, 4, 11, 12] [[28], [27, 1, 26, 2], [23, 4, 24, 3, 25, 7, 20, 6, 21, 5, 22], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_4_11 : Box4 [1, 4, 11] 11 1 := by
 apply pushBox b_1_4_11_11
 apply pushBox b_1_4_11_12
 exact stopBox
theorem b_1_4_12_12 : Box4 [1, 4, 12, 12] 12 0 := smallProof [1, 4, 12, 12] [[29], [28, 1, 27, 2], [24, 4, 25, 3, 26, 7, 21, 8, 23, 5, 22, 6], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_4_12 : Box4 [1, 4, 12] 12 1 := by
 apply pushBox b_1_4_12_12
 exact stopBox
theorem b_1_4 : Box4 [1, 4] 4 2 := by
 apply pushBox b_1_4_4
 apply pushBox b_1_4_5
 apply pushBox b_1_4_6
 apply pushBox b_1_4_7
 apply pushBox b_1_4_8
 apply pushBox b_1_4_9
 apply pushBox b_1_4_10
 apply pushBox b_1_4_11
 apply pushBox b_1_4_12
 exact stopBox
theorem b_5_7_7_7 : Box4 [5, 7, 7, 7] 7 0 := smallProof [5, 7, 7, 7] [[26, 1, 25, 2, 24], [21, 5, 20, 3, 23, 4, 22], [7, 19, 6, 17, 9, 18, 8], [14, 12, 13, 10, 16, 11, 15]] (by decide +kernel)
theorem b_5_7_7_8 : Box4 [5, 7, 7, 8] 8 0 := smallProof [5, 7, 7, 8] [[27, 1, 26, 2, 25], [22, 5, 21, 3, 24, 4, 23], [8, 18, 9, 20, 6, 19, 7], [15, 12, 14, 13, 17, 10, 16, 11]] (by decide +kernel)
theorem b_5_7_7_9 : Box4 [5, 7, 7, 9] 9 0 := smallProof [5, 7, 7, 9] [[26, 3, 22, 2, 27], [28, 1, 23, 5, 19, 6, 21], [24, 7, 18, 8, 20, 4, 25], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_5_7_7_10 : Box4 [5, 7, 7, 10] 10 0 := smallProof [5, 7, 7, 10] [[27, 3, 23, 2, 28], [29, 1, 24, 5, 20, 6, 22], [25, 7, 19, 8, 21, 4, 26], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_5_7_7_11 : Box4 [5, 7, 7, 11] 11 0 := smallProof [5, 7, 7, 11] [[28, 3, 24, 2, 29], [30, 1, 25, 5, 21, 6, 23], [26, 7, 20, 8, 22, 4, 27], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_5_7_7_12 : Box4 [5, 7, 7, 12] 12 0 := smallProof [5, 7, 7, 12] [[29, 3, 25, 2, 30], [31, 1, 26, 5, 22, 6, 24], [27, 7, 21, 8, 23, 4, 28], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_5_7_7 : Box4 [5, 7, 7] 7 1 := by
 apply pushBox b_5_7_7_7
 apply pushBox b_5_7_7_8
 apply pushBox b_5_7_7_9
 apply pushBox b_5_7_7_10
 apply pushBox b_5_7_7_11
 apply pushBox b_5_7_7_12
 exact stopBox
theorem b_5_7_8_8 : Box4 [5, 7, 8, 8] 8 0 := smallProof [5, 7, 8, 8] [[28, 1, 27, 2, 26], [23, 5, 22, 3, 25, 4, 24], [8, 19, 9, 18, 6, 21, 7, 20], [16, 11, 17, 10, 14, 13, 15, 12]] (by decide +kernel)
theorem b_5_7_8_9 : Box4 [5, 7, 8, 9] 9 0 := smallProof [5, 7, 8, 9] [[29, 1, 28, 2, 27], [24, 5, 23, 3, 26, 4, 25], [9, 19, 8, 20, 7, 21, 6, 22], [17, 10, 18, 12, 16, 11, 14, 13, 15]] (by decide +kernel)
theorem b_5_7_8_10 : Box4 [5, 7, 8, 10] 10 0 := smallProof [5, 7, 8, 10] [[28, 3, 24, 2, 29], [30, 1, 25, 5, 23, 4, 27], [26, 9, 20, 8, 21, 7, 22, 6], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_5_7_8_11 : Box4 [5, 7, 8, 11] 11 0 := smallProof [5, 7, 8, 11] [[29, 3, 25, 2, 30], [31, 1, 26, 5, 24, 4, 28], [27, 9, 21, 8, 22, 7, 23, 6], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_5_7_8_12 : Box4 [5, 7, 8, 12] 12 0 := smallProof [5, 7, 8, 12] [[30, 3, 26, 2, 31], [32, 1, 27, 5, 25, 4, 29], [28, 9, 22, 8, 23, 7, 24, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_5_7_8 : Box4 [5, 7, 8] 8 1 := by
 apply pushBox b_5_7_8_8
 apply pushBox b_5_7_8_9
 apply pushBox b_5_7_8_10
 apply pushBox b_5_7_8_11
 apply pushBox b_5_7_8_12
 exact stopBox
theorem b_5_7_9_9 : Box4 [5, 7, 9, 9] 9 0 := smallProof [5, 7, 9, 9] [[30, 1, 29, 2, 28], [25, 5, 24, 3, 27, 4, 26], [9, 20, 10, 22, 8, 21, 6, 23, 7], [18, 11, 19, 13, 17, 12, 15, 14, 16]] (by decide +kernel)
theorem b_5_7_9_10 : Box4 [5, 7, 9, 10] 10 0 := smallProof [5, 7, 9, 10] [[29, 3, 25, 2, 30], [31, 1, 26, 5, 24, 4, 28], [27, 9, 20, 8, 21, 7, 22, 6, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_5_7_9_11 : Box4 [5, 7, 9, 11] 11 0 := smallProof [5, 7, 9, 11] [[30, 3, 26, 2, 31], [32, 1, 27, 5, 25, 4, 29], [28, 9, 21, 8, 22, 7, 23, 6, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_5_7_9_12 : Box4 [5, 7, 9, 12] 12 0 := smallProof [5, 7, 9, 12] [[31, 3, 27, 2, 32], [33, 1, 28, 5, 26, 4, 30], [29, 9, 22, 8, 23, 7, 24, 6, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_5_7_9 : Box4 [5, 7, 9] 9 1 := by
 apply pushBox b_5_7_9_9
 apply pushBox b_5_7_9_10
 apply pushBox b_5_7_9_11
 apply pushBox b_5_7_9_12
 exact stopBox
theorem b_5_7_10_10 : Box4 [5, 7, 10, 10] 10 0 := smallProof [5, 7, 10, 10] [[32, 1, 31, 2, 30], [27, 5, 26, 3, 29, 4, 28], [10, 21, 9, 22, 8, 23, 7, 24, 6, 25], [20, 11, 19, 12, 18, 13, 17, 14, 16, 15]] (by decide +kernel)
theorem b_5_7_10_11 : Box4 [5, 7, 10, 11] 11 0 := smallProof [5, 7, 10, 11] [[31, 3, 27, 2, 32], [33, 1, 28, 5, 26, 4, 30], [29, 9, 22, 10, 24, 8, 23, 6, 25, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_5_7_10_12 : Box4 [5, 7, 10, 12] 12 0 := smallProof [5, 7, 10, 12] [[32, 3, 28, 2, 33], [34, 1, 29, 5, 27, 4, 31], [30, 9, 23, 10, 25, 8, 24, 6, 26, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_5_7_10 : Box4 [5, 7, 10] 10 1 := by
 apply pushBox b_5_7_10_10
 apply pushBox b_5_7_10_11
 apply pushBox b_5_7_10_12
 exact stopBox
theorem b_5_7_11_11 : Box4 [5, 7, 11, 11] 11 0 := smallProof [5, 7, 11, 11] [[32, 3, 28, 2, 33], [34, 1, 29, 5, 27, 4, 31], [30, 9, 22, 10, 24, 8, 23, 6, 26, 7, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_5_7_11_12 : Box4 [5, 7, 11, 12] 12 0 := smallProof [5, 7, 11, 12] [[33, 3, 29, 2, 34], [35, 1, 30, 5, 28, 4, 32], [31, 9, 23, 10, 25, 8, 24, 6, 27, 7, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_5_7_11 : Box4 [5, 7, 11] 11 1 := by
 apply pushBox b_5_7_11_11
 apply pushBox b_5_7_11_12
 exact stopBox
theorem b_5_7_12_12 : Box4 [5, 7, 12, 12] 12 0 := smallProof [5, 7, 12, 12] [[34, 3, 30, 2, 35], [36, 1, 31, 5, 29, 4, 33], [32, 9, 25, 10, 24, 11, 28, 6, 27, 7, 26, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_5_7_12 : Box4 [5, 7, 12] 12 1 := by
 apply pushBox b_5_7_12_12
 exact stopBox
theorem b_5_7 : Box4 [5, 7] 7 2 := by
 apply pushBox b_5_7_7
 apply pushBox b_5_7_8
 apply pushBox b_5_7_9
 apply pushBox b_5_7_10
 apply pushBox b_5_7_11
 apply pushBox b_5_7_12
 exact stopBox
theorem b_10_10_10_10 : Box4 [10, 10, 10, 10] 10 0 := smallProof [10, 10, 10, 10] [[10, 31, 9, 32, 8, 33, 7, 34, 6, 35], [20, 21, 19, 22, 18, 23, 17, 24, 16, 25], [30, 11, 29, 12, 28, 13, 27, 14, 26, 15], [40, 1, 39, 2, 38, 3, 37, 4, 36, 5]] (by decide +kernel)
theorem b_10_10_10_11 : Box4 [10, 10, 10, 11] 11 0 := smallProof [10, 10, 10, 11] [[40, 10, 32, 9, 33, 8, 34, 7, 35, 6], [41, 2, 39, 1, 37, 3, 38, 5, 36, 4], [11, 31, 12, 30, 13, 29, 14, 28, 15, 27], [21, 22, 20, 23, 19, 24, 18, 25, 17, 26, 16]] (by decide +kernel)
theorem b_10_10_10_12 : Box4 [10, 10, 10, 12] 12 0 := smallProof [10, 10, 10, 12] [[41, 10, 33, 9, 34, 8, 35, 7, 36, 6], [42, 2, 40, 1, 38, 3, 39, 5, 37, 4], [12, 32, 11, 30, 13, 31, 15, 28, 14, 29], [22, 21, 23, 20, 24, 19, 25, 18, 26, 17, 27, 16]] (by decide +kernel)
theorem b_10_10_10 : Box4 [10, 10, 10] 10 1 := by
 apply pushBox b_10_10_10_10
 apply pushBox b_10_10_10_11
 apply pushBox b_10_10_10_12
 exact stopBox
theorem b_10_10_11_11 : Box4 [10, 10, 11, 11] 11 0 := smallProof [10, 10, 11, 11] [[41, 10, 33, 9, 34, 8, 35, 7, 36, 6], [42, 2, 40, 1, 38, 3, 39, 5, 37, 4], [11, 32, 12, 31, 13, 30, 14, 29, 15, 28, 16], [22, 23, 21, 24, 20, 25, 19, 26, 18, 27, 17]] (by decide +kernel)
theorem b_10_10_11_12 : Box4 [10, 10, 11, 12] 12 0 := smallProof [10, 10, 11, 12] [[42, 10, 34, 9, 35, 8, 36, 7, 37, 6], [43, 2, 41, 1, 39, 3, 40, 5, 38, 4], [12, 33, 11, 31, 14, 32, 13, 29, 16, 30, 15], [23, 22, 24, 21, 25, 20, 26, 19, 27, 18, 28, 17]] (by decide +kernel)
theorem b_10_10_11 : Box4 [10, 10, 11] 11 1 := by
 apply pushBox b_10_10_11_11
 apply pushBox b_10_10_11_12
 exact stopBox
theorem b_10_10_12_12 : Box4 [10, 10, 12, 12] 12 0 := smallProof [10, 10, 12, 12] [[43, 10, 35, 9, 36, 8, 37, 7, 38, 6], [44, 2, 42, 1, 40, 3, 41, 5, 39, 4], [12, 34, 11, 32, 13, 33, 15, 31, 14, 29, 16, 30], [24, 22, 23, 20, 25, 21, 27, 19, 26, 17, 28, 18]] (by decide +kernel)
theorem b_10_10_12 : Box4 [10, 10, 12] 12 1 := by
 apply pushBox b_10_10_12_12
 exact stopBox
theorem b_10_10 : Box4 [10, 10] 10 2 := by
 apply pushBox b_10_10_10
 apply pushBox b_10_10_11
 apply pushBox b_10_10_12
 exact stopBox
end Spider.Pack
