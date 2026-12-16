import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_2_6_6_6 : Box4 [2, 6, 6, 6] 6 0 := smallProof [2, 6, 6, 6] [[20, 1], [18, 2, 19, 4, 17, 3], [6, 16, 5, 14, 7, 15], [12, 8, 13, 10, 11, 9]] (by decide +kernel)
theorem b_2_6_6_7 : Box4 [2, 6, 6, 7] 7 0 := smallProof [2, 6, 6, 7] [[21, 1], [19, 2, 20, 4, 18, 3], [7, 15, 6, 16, 5, 17], [13, 8, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_6_6_8 : Box4 [2, 6, 6, 8] 8 0 := smallProof [2, 6, 6, 8] [[21, 1], [17, 7, 16, 5, 20, 2], [22, 3, 19, 6, 18, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_2_6_6_9 : Box4 [2, 6, 6, 9] 9 0 := smallProof [2, 6, 6, 9] [[22, 1], [18, 7, 17, 5, 21, 2], [23, 3, 20, 6, 19, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_6_6_10 : Box4 [2, 6, 6, 10] 10 0 := smallProof [2, 6, 6, 10] [[23, 1], [19, 7, 18, 5, 22, 2], [24, 3, 21, 6, 20, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_6_6_11 : Box4 [2, 6, 6, 11] 11 0 := smallProof [2, 6, 6, 11] [[24, 1], [20, 7, 19, 5, 23, 2], [25, 3, 22, 6, 21, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_6_6_12 : Box4 [2, 6, 6, 12] 12 0 := smallProof [2, 6, 6, 12] [[25, 1], [21, 7, 20, 5, 24, 2], [26, 3, 23, 6, 22, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_6_6 : Box4 [2, 6, 6] 6 1 := by
 apply pushBox b_2_6_6_6
 apply pushBox b_2_6_6_7
 apply pushBox b_2_6_6_8
 apply pushBox b_2_6_6_9
 apply pushBox b_2_6_6_10
 apply pushBox b_2_6_6_11
 apply pushBox b_2_6_6_12
 exact stopBox
theorem b_2_6_7_7 : Box4 [2, 6, 7, 7] 7 0 := smallProof [2, 6, 7, 7] [[22, 1], [20, 2, 21, 4, 19, 3], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_6_7_8 : Box4 [2, 6, 7, 8] 8 0 := smallProof [2, 6, 7, 8] [[22, 1], [23, 4, 21, 3, 18, 2], [20, 7, 16, 6, 17, 5, 19], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_2_6_7_9 : Box4 [2, 6, 7, 9] 9 0 := smallProof [2, 6, 7, 9] [[23, 1], [24, 4, 22, 3, 19, 2], [21, 7, 17, 6, 18, 5, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_6_7_10 : Box4 [2, 6, 7, 10] 10 0 := smallProof [2, 6, 7, 10] [[24, 1], [25, 4, 23, 3, 20, 2], [22, 7, 18, 6, 19, 5, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_6_7_11 : Box4 [2, 6, 7, 11] 11 0 := smallProof [2, 6, 7, 11] [[25, 1], [26, 4, 24, 3, 21, 2], [23, 7, 19, 6, 20, 5, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_6_7_12 : Box4 [2, 6, 7, 12] 12 0 := smallProof [2, 6, 7, 12] [[26, 1], [27, 4, 25, 3, 22, 2], [24, 7, 20, 6, 21, 5, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_6_7 : Box4 [2, 6, 7] 7 1 := by
 apply pushBox b_2_6_7_7
 apply pushBox b_2_6_7_8
 apply pushBox b_2_6_7_9
 apply pushBox b_2_6_7_10
 apply pushBox b_2_6_7_11
 apply pushBox b_2_6_7_12
 exact stopBox
theorem b_2_6_8_8 : Box4 [2, 6, 8, 8] 8 0 := smallProof [2, 6, 8, 8] [[24, 1], [22, 2, 23, 4, 21, 3], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_2_6_8_9 : Box4 [2, 6, 8, 9] 9 0 := smallProof [2, 6, 8, 9] [[24, 1], [25, 4, 23, 3, 20, 2], [22, 6, 21, 7, 19, 8, 18, 5], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_2_6_8_10 : Box4 [2, 6, 8, 10] 10 0 := smallProof [2, 6, 8, 10] [[25, 1], [26, 4, 24, 3, 21, 2], [23, 6, 22, 7, 20, 8, 19, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_6_8_11 : Box4 [2, 6, 8, 11] 11 0 := smallProof [2, 6, 8, 11] [[26, 1], [27, 4, 25, 3, 22, 2], [24, 6, 23, 7, 21, 8, 20, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_6_8_12 : Box4 [2, 6, 8, 12] 12 0 := smallProof [2, 6, 8, 12] [[27, 1], [28, 4, 26, 3, 23, 2], [25, 6, 24, 7, 22, 8, 21, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_6_8 : Box4 [2, 6, 8] 8 1 := by
 apply pushBox b_2_6_8_8
 apply pushBox b_2_6_8_9
 apply pushBox b_2_6_8_10
 apply pushBox b_2_6_8_11
 apply pushBox b_2_6_8_12
 exact stopBox
theorem b_2_6_9_9 : Box4 [2, 6, 9, 9] 9 0 := smallProof [2, 6, 9, 9] [[26, 1], [24, 3, 23, 5, 19, 6], [22, 7, 18, 8, 20, 4, 21, 2, 25], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_2_6_9_10 : Box4 [2, 6, 9, 10] 10 0 := smallProof [2, 6, 9, 10] [[27, 1], [25, 3, 24, 5, 20, 6], [23, 7, 19, 8, 21, 4, 22, 2, 26], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_6_9_11 : Box4 [2, 6, 9, 11] 11 0 := smallProof [2, 6, 9, 11] [[28, 1], [26, 3, 25, 5, 21, 6], [24, 7, 20, 8, 22, 4, 23, 2, 27], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_6_9_12 : Box4 [2, 6, 9, 12] 12 0 := smallProof [2, 6, 9, 12] [[29, 1], [27, 3, 26, 5, 22, 6], [25, 7, 21, 8, 23, 4, 24, 2, 28], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_6_9 : Box4 [2, 6, 9] 9 1 := by
 apply pushBox b_2_6_9_9
 apply pushBox b_2_6_9_10
 apply pushBox b_2_6_9_11
 apply pushBox b_2_6_9_12
 exact stopBox
theorem b_2_6_10_10 : Box4 [2, 6, 10, 10] 10 0 := smallProof [2, 6, 10, 10] [[27, 1], [28, 3, 26, 4, 25, 6], [24, 7, 23, 5, 20, 9, 21, 8, 22, 2], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_2_6_10_11 : Box4 [2, 6, 10, 11] 11 0 := smallProof [2, 6, 10, 11] [[28, 1], [29, 3, 27, 4, 26, 6], [25, 7, 24, 5, 21, 9, 22, 8, 23, 2], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_2_6_10_12 : Box4 [2, 6, 10, 12] 12 0 := smallProof [2, 6, 10, 12] [[29, 1], [30, 3, 28, 4, 27, 6], [26, 7, 25, 5, 22, 9, 23, 8, 24, 2], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_6_10 : Box4 [2, 6, 10] 10 1 := by
 apply pushBox b_2_6_10_10
 apply pushBox b_2_6_10_11
 apply pushBox b_2_6_10_12
 exact stopBox
theorem b_2_6_11_11 : Box4 [2, 6, 11, 11] 11 0 := smallProof [2, 6, 11, 11] [[29, 1], [27, 5, 26, 6, 25, 2], [30, 4, 28, 3, 21, 9, 22, 8, 23, 7, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_2_6_11_12 : Box4 [2, 6, 11, 12] 12 0 := smallProof [2, 6, 11, 12] [[30, 1], [28, 5, 27, 6, 26, 2], [31, 4, 29, 3, 22, 9, 23, 8, 24, 7, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_6_11 : Box4 [2, 6, 11] 11 1 := by
 apply pushBox b_2_6_11_11
 apply pushBox b_2_6_11_12
 exact stopBox
theorem b_2_6_12_12 : Box4 [2, 6, 12, 12] 12 0 := smallProof [2, 6, 12, 12] [[31, 1], [32, 4, 26, 8, 24, 7], [29, 6, 27, 3, 30, 5, 25, 10, 23, 9, 28, 2], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_2_6_12 : Box4 [2, 6, 12] 12 1 := by
 apply pushBox b_2_6_12_12
 exact stopBox
theorem b_2_6 : Box4 [2, 6] 6 2 := by
 apply pushBox b_2_6_6
 apply pushBox b_2_6_7
 apply pushBox b_2_6_8
 apply pushBox b_2_6_9
 apply pushBox b_2_6_10
 apply pushBox b_2_6_11
 apply pushBox b_2_6_12
 exact stopBox
theorem b_1_7_7_7 : Box4 [1, 7, 7, 7] 7 0 := smallProof [1, 7, 7, 7] [[22], [21, 1, 20, 2, 19, 3, 18], [14, 6, 15, 5, 16, 4, 17], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_1_7_7_8 : Box4 [1, 7, 7, 8] 8 0 := smallProof [1, 7, 7, 8] [[23], [22, 1, 21, 2, 20, 3, 19], [15, 6, 16, 5, 17, 4, 18], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_1_7_7_9 : Box4 [1, 7, 7, 9] 9 0 := smallProof [1, 7, 7, 9] [[24], [23, 1, 22, 2, 21, 3, 20], [16, 6, 17, 5, 18, 4, 19], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_7_7_10 : Box4 [1, 7, 7, 10] 10 0 := smallProof [1, 7, 7, 10] [[25], [24, 1, 23, 2, 22, 3, 21], [17, 6, 18, 5, 19, 4, 20], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_7_7_11 : Box4 [1, 7, 7, 11] 11 0 := smallProof [1, 7, 7, 11] [[26], [25, 1, 24, 2, 23, 3, 22], [18, 6, 19, 5, 20, 4, 21], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_7_7_12 : Box4 [1, 7, 7, 12] 12 0 := smallProof [1, 7, 7, 12] [[27], [26, 1, 25, 2, 24, 3, 23], [19, 6, 20, 5, 21, 4, 22], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_7_7 : Box4 [1, 7, 7] 7 1 := by
 apply pushBox b_1_7_7_7
 apply pushBox b_1_7_7_8
 apply pushBox b_1_7_7_9
 apply pushBox b_1_7_7_10
 apply pushBox b_1_7_7_11
 apply pushBox b_1_7_7_12
 exact stopBox
theorem b_1_7_8_8 : Box4 [1, 7, 8, 8] 8 0 := smallProof [1, 7, 8, 8] [[24], [23, 1, 22, 2, 21, 3, 20], [16, 7, 17, 6, 18, 5, 19, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_1_7_8_9 : Box4 [1, 7, 8, 9] 9 0 := smallProof [1, 7, 8, 9] [[25], [24, 1, 23, 2, 22, 3, 21], [17, 7, 18, 6, 19, 5, 20, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_1_7_8_10 : Box4 [1, 7, 8, 10] 10 0 := smallProof [1, 7, 8, 10] [[26], [25, 1, 24, 2, 23, 3, 22], [18, 7, 19, 6, 20, 5, 21, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_7_8_11 : Box4 [1, 7, 8, 11] 11 0 := smallProof [1, 7, 8, 11] [[27], [26, 1, 25, 2, 24, 3, 23], [19, 7, 20, 6, 21, 5, 22, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_7_8_12 : Box4 [1, 7, 8, 12] 12 0 := smallProof [1, 7, 8, 12] [[28], [27, 1, 26, 2, 25, 3, 24], [20, 7, 21, 6, 22, 5, 23, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_7_8 : Box4 [1, 7, 8] 8 1 := by
 apply pushBox b_1_7_8_8
 apply pushBox b_1_7_8_9
 apply pushBox b_1_7_8_10
 apply pushBox b_1_7_8_11
 apply pushBox b_1_7_8_12
 exact stopBox
theorem b_1_7_9_9 : Box4 [1, 7, 9, 9] 9 0 := smallProof [1, 7, 9, 9] [[26], [25, 1, 24, 2, 23, 3, 22], [18, 7, 17, 5, 19, 6, 21, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_1_7_9_10 : Box4 [1, 7, 9, 10] 10 0 := smallProof [1, 7, 9, 10] [[27], [26, 1, 25, 2, 24, 3, 23], [19, 7, 18, 5, 20, 6, 22, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_7_9_11 : Box4 [1, 7, 9, 11] 11 0 := smallProof [1, 7, 9, 11] [[28], [27, 1, 26, 2, 25, 3, 24], [20, 7, 19, 5, 21, 6, 23, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_7_9_12 : Box4 [1, 7, 9, 12] 12 0 := smallProof [1, 7, 9, 12] [[29], [28, 1, 27, 2, 26, 3, 25], [21, 7, 20, 5, 22, 6, 24, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_7_9 : Box4 [1, 7, 9] 9 1 := by
 apply pushBox b_1_7_9_9
 apply pushBox b_1_7_9_10
 apply pushBox b_1_7_9_11
 apply pushBox b_1_7_9_12
 exact stopBox
theorem b_1_7_10_10 : Box4 [1, 7, 10, 10] 10 0 := smallProof [1, 7, 10, 10] [[28], [27, 1, 26, 2, 25, 3, 24], [20, 8, 19, 6, 21, 7, 23, 4, 22, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_1_7_10_11 : Box4 [1, 7, 10, 11] 11 0 := smallProof [1, 7, 10, 11] [[29], [28, 1, 27, 2, 26, 3, 25], [21, 8, 20, 6, 22, 7, 24, 4, 23, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_7_10_12 : Box4 [1, 7, 10, 12] 12 0 := smallProof [1, 7, 10, 12] [[30], [29, 1, 28, 2, 27, 3, 26], [22, 8, 21, 6, 23, 7, 25, 4, 24, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_7_10 : Box4 [1, 7, 10] 10 1 := by
 apply pushBox b_1_7_10_10
 apply pushBox b_1_7_10_11
 apply pushBox b_1_7_10_12
 exact stopBox
theorem b_1_7_11_11 : Box4 [1, 7, 11, 11] 11 0 := smallProof [1, 7, 11, 11] [[30], [29, 1, 28, 2, 27, 3, 26], [22, 7, 21, 8, 20, 4, 25, 5, 24, 6, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_7_11_12 : Box4 [1, 7, 11, 12] 12 0 := smallProof [1, 7, 11, 12] [[31], [30, 1, 29, 2, 28, 3, 27], [23, 7, 22, 8, 21, 4, 26, 5, 25, 6, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_7_11 : Box4 [1, 7, 11] 11 1 := by
 apply pushBox b_1_7_11_11
 apply pushBox b_1_7_11_12
 exact stopBox
theorem b_1_7_12_12 : Box4 [1, 7, 12, 12] 12 0 := smallProof [1, 7, 12, 12] [[32], [31, 1, 30, 2, 29, 3, 28], [24, 8, 23, 9, 22, 5, 27, 4, 25, 7, 26, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_7_12 : Box4 [1, 7, 12] 12 1 := by
 apply pushBox b_1_7_12_12
 exact stopBox
theorem b_1_7 : Box4 [1, 7] 7 2 := by
 apply pushBox b_1_7_7
 apply pushBox b_1_7_8
 apply pushBox b_1_7_9
 apply pushBox b_1_7_10
 apply pushBox b_1_7_11
 apply pushBox b_1_7_12
 exact stopBox
theorem b_7_9_9_9 : Box4 [7, 9, 9, 9] 9 0 := smallProof [7, 9, 9, 9] [[34, 1, 33, 2, 32, 3, 31], [27, 7, 26, 5, 28, 6, 30, 4, 29], [9, 25, 8, 23, 10, 24, 12, 22, 11], [18, 16, 17, 14, 19, 15, 21, 13, 20]] (by decide +kernel)
theorem b_7_9_9_10 : Box4 [7, 9, 9, 10] 10 0 := smallProof [7, 9, 9, 10] [[35, 1, 34, 2, 33, 3, 32], [28, 7, 27, 5, 29, 6, 31, 4, 30], [19, 14, 20, 13, 21, 17, 16, 18, 15], [9, 26, 8, 24, 10, 25, 12, 22, 11, 23]] (by decide +kernel)
theorem b_7_9_9_11 : Box4 [7, 9, 9, 11] 11 0 := smallProof [7, 9, 9, 11] [[36, 1, 35, 2, 34, 3, 33], [29, 7, 28, 5, 30, 6, 32, 4, 31], [11, 24, 12, 26, 10, 25, 8, 27, 9], [20, 16, 19, 17, 18, 13, 23, 14, 22, 15, 21]] (by decide +kernel)
theorem b_7_9_9_12 : Box4 [7, 9, 9, 12] 12 0 := smallProof [7, 9, 9, 12] [[35, 3, 30, 7, 31, 2, 36], [37, 1, 32, 6, 28, 8, 29, 4, 34], [33, 5, 24, 11, 25, 10, 26, 9, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_7_9_9 : Box4 [7, 9, 9] 9 1 := by
 apply pushBox b_7_9_9_9
 apply pushBox b_7_9_9_10
 apply pushBox b_7_9_9_11
 apply pushBox b_7_9_9_12
 exact stopBox
theorem b_7_9_10_10 : Box4 [7, 9, 10, 10] 10 0 := smallProof [7, 9, 10, 10] [[36, 1, 35, 2, 34, 3, 33], [29, 7, 28, 5, 30, 6, 32, 4, 31], [10, 26, 9, 27, 8, 23, 12, 24, 11, 25], [20, 14, 21, 13, 22, 17, 18, 16, 19, 15]] (by decide +kernel)
theorem b_7_9_10_11 : Box4 [7, 9, 10, 11] 11 0 := smallProof [7, 9, 10, 11] [[37, 1, 36, 2, 35, 3, 34], [30, 7, 29, 5, 31, 6, 33, 4, 32], [11, 24, 12, 26, 10, 25, 8, 28, 9, 27], [21, 14, 22, 13, 23, 17, 18, 16, 19, 15, 20]] (by decide +kernel)
theorem b_7_9_10_12 : Box4 [7, 9, 10, 12] 12 0 := smallProof [7, 9, 10, 12] [[38, 1, 37, 2, 36, 3, 35], [31, 7, 30, 5, 32, 6, 34, 4, 33], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29], [22, 14, 23, 13, 24, 17, 19, 18, 21, 15, 20, 16]] (by decide +kernel)
theorem b_7_9_10 : Box4 [7, 9, 10] 10 1 := by
 apply pushBox b_7_9_10_10
 apply pushBox b_7_9_10_11
 apply pushBox b_7_9_10_12
 exact stopBox
theorem b_7_9_11_11 : Box4 [7, 9, 11, 11] 11 0 := smallProof [7, 9, 11, 11] [[38, 1, 37, 2, 36, 3, 35], [31, 7, 30, 5, 32, 6, 34, 4, 33], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_7_9_11_12 : Box4 [7, 9, 11, 12] 12 0 := smallProof [7, 9, 11, 12] [[39, 1, 38, 2, 37, 3, 36], [32, 7, 31, 5, 33, 6, 35, 4, 34], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_7_9_11 : Box4 [7, 9, 11] 11 1 := by
 apply pushBox b_7_9_11_11
 apply pushBox b_7_9_11_12
 exact stopBox
theorem b_7_9_12_12 : Box4 [7, 9, 12, 12] 12 0 := smallProof [7, 9, 12, 12] [[40, 1, 39, 2, 38, 3, 37], [33, 7, 32, 5, 34, 6, 36, 4, 35], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_7_9_12 : Box4 [7, 9, 12] 12 1 := by
 apply pushBox b_7_9_12_12
 exact stopBox
theorem b_7_9 : Box4 [7, 9] 9 2 := by
 apply pushBox b_7_9_9
 apply pushBox b_7_9_10
 apply pushBox b_7_9_11
 apply pushBox b_7_9_12
 exact stopBox
theorem b_10_12_12_12 : Box4 [10, 12, 12, 12] 12 0 := smallProof [10, 12, 12, 12] [[46, 1, 45, 2, 44, 3, 43, 4, 42, 5], [36, 11, 37, 10, 38, 9, 39, 8, 40, 7, 41, 6], [12, 35, 13, 34, 14, 33, 15, 32, 16, 31, 17, 30], [24, 23, 25, 22, 26, 21, 27, 20, 28, 19, 29, 18]] (by decide +kernel)
theorem b_10_12_12 : Box4 [10, 12, 12] 12 1 := by
 apply pushBox b_10_12_12_12
 exact stopBox
theorem b_10_12 : Box4 [10, 12] 12 2 := by
 apply pushBox b_10_12_12
 exact stopBox
end Spider.Pack
