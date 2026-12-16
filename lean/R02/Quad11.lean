import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_2_5_5_5 : Box4 [2, 5, 5, 5] 5 0 := smallProof [2, 5, 5, 5] [[17, 1], [15, 2, 16, 4, 13], [5, 12, 6, 14, 3], [10, 7, 11, 9, 8]] (by decide +kernel)
theorem b_2_5_5_6 : Box4 [2, 5, 5, 6] 6 0 := smallProof [2, 5, 5, 6] [[18, 1], [15, 2, 13, 3, 17], [16, 4, 12, 5, 14], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_2_5_5_7 : Box4 [2, 5, 5, 7] 7 0 := smallProof [2, 5, 5, 7] [[19, 1], [16, 2, 14, 3, 18], [17, 4, 13, 5, 15], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_2_5_5_8 : Box4 [2, 5, 5, 8] 8 0 := smallProof [2, 5, 5, 8] [[20, 1], [17, 2, 15, 3, 19], [18, 4, 14, 5, 16], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_2_5_5_9 : Box4 [2, 5, 5, 9] 9 0 := smallProof [2, 5, 5, 9] [[21, 1], [18, 2, 16, 3, 20], [19, 4, 15, 5, 17], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_2_5_5_10 : Box4 [2, 5, 5, 10] 10 0 := smallProof [2, 5, 5, 10] [[22, 1], [19, 2, 17, 3, 21], [20, 4, 16, 5, 18], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_2_5_5_11 : Box4 [2, 5, 5, 11] 11 0 := smallProof [2, 5, 5, 11] [[23, 1], [20, 2, 18, 3, 22], [21, 4, 17, 5, 19], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_2_5_5_12 : Box4 [2, 5, 5, 12] 12 0 := smallProof [2, 5, 5, 12] [[24, 1], [21, 2, 19, 3, 23], [22, 4, 18, 5, 20], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_2_5_5 : Box4 [2, 5, 5] 5 1 := by
 apply pushBox b_2_5_5_5
 apply pushBox b_2_5_5_6
 apply pushBox b_2_5_5_7
 apply pushBox b_2_5_5_8
 apply pushBox b_2_5_5_9
 apply pushBox b_2_5_5_10
 apply pushBox b_2_5_5_11
 apply pushBox b_2_5_5_12
 exact stopBox
theorem b_2_5_6_6 : Box4 [2, 5, 6, 6] 6 0 := smallProof [2, 5, 6, 6] [[18, 1], [19, 3, 16, 2, 17], [6, 13, 5, 14, 4, 15], [12, 7, 11, 8, 10, 9]] (by decide +kernel)
theorem b_2_5_6_7 : Box4 [2, 5, 6, 7] 7 0 := smallProof [2, 5, 6, 7] [[20, 2], [15, 5, 14, 6, 17], [19, 3, 16, 4, 18, 1], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_2_5_6_8 : Box4 [2, 5, 6, 8] 8 0 := smallProof [2, 5, 6, 8] [[21, 2], [16, 5, 15, 6, 18], [20, 3, 17, 4, 19, 1], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_5_6_9 : Box4 [2, 5, 6, 9] 9 0 := smallProof [2, 5, 6, 9] [[22, 2], [17, 5, 16, 6, 19], [21, 3, 18, 4, 20, 1], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_5_6_10 : Box4 [2, 5, 6, 10] 10 0 := smallProof [2, 5, 6, 10] [[23, 2], [18, 5, 17, 6, 20], [22, 3, 19, 4, 21, 1], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_5_6_11 : Box4 [2, 5, 6, 11] 11 0 := smallProof [2, 5, 6, 11] [[24, 2], [19, 5, 18, 6, 21], [23, 3, 20, 4, 22, 1], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_5_6_12 : Box4 [2, 5, 6, 12] 12 0 := smallProof [2, 5, 6, 12] [[25, 2], [20, 5, 19, 6, 22], [24, 3, 21, 4, 23, 1], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_5_6 : Box4 [2, 5, 6] 6 1 := by
 apply pushBox b_2_5_6_6
 apply pushBox b_2_5_6_7
 apply pushBox b_2_5_6_8
 apply pushBox b_2_5_6_9
 apply pushBox b_2_5_6_10
 apply pushBox b_2_5_6_11
 apply pushBox b_2_5_6_12
 exact stopBox
theorem b_2_5_7_7 : Box4 [2, 5, 7, 7] 7 0 := smallProof [2, 5, 7, 7] [[21, 1], [18, 3, 17, 4, 20], [19, 2, 14, 6, 15, 5, 16], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_2_5_7_8 : Box4 [2, 5, 7, 8] 8 0 := smallProof [2, 5, 7, 8] [[22, 1], [19, 3, 18, 4, 21], [20, 2, 15, 6, 16, 5, 17], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_5_7_9 : Box4 [2, 5, 7, 9] 9 0 := smallProof [2, 5, 7, 9] [[23, 1], [20, 3, 19, 4, 22], [21, 2, 16, 6, 17, 5, 18], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_5_7_10 : Box4 [2, 5, 7, 10] 10 0 := smallProof [2, 5, 7, 10] [[24, 1], [21, 3, 20, 4, 23], [22, 2, 17, 6, 18, 5, 19], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_5_7_11 : Box4 [2, 5, 7, 11] 11 0 := smallProof [2, 5, 7, 11] [[25, 1], [22, 3, 21, 4, 24], [23, 2, 18, 6, 19, 5, 20], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_5_7_12 : Box4 [2, 5, 7, 12] 12 0 := smallProof [2, 5, 7, 12] [[26, 1], [23, 3, 22, 4, 25], [24, 2, 19, 6, 20, 5, 21], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_5_7 : Box4 [2, 5, 7] 7 1 := by
 apply pushBox b_2_5_7_7
 apply pushBox b_2_5_7_8
 apply pushBox b_2_5_7_9
 apply pushBox b_2_5_7_10
 apply pushBox b_2_5_7_11
 apply pushBox b_2_5_7_12
 exact stopBox
theorem b_2_5_8_8 : Box4 [2, 5, 8, 8] 8 0 := smallProof [2, 5, 8, 8] [[22, 1], [19, 2, 20, 5, 21], [23, 3, 16, 7, 17, 6, 18, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_2_5_8_9 : Box4 [2, 5, 8, 9] 9 0 := smallProof [2, 5, 8, 9] [[23, 1], [20, 2, 21, 5, 22], [24, 3, 17, 7, 18, 6, 19, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_5_8_10 : Box4 [2, 5, 8, 10] 10 0 := smallProof [2, 5, 8, 10] [[24, 1], [21, 2, 22, 5, 23], [25, 3, 18, 7, 19, 6, 20, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_5_8_11 : Box4 [2, 5, 8, 11] 11 0 := smallProof [2, 5, 8, 11] [[25, 1], [22, 2, 23, 5, 24], [26, 3, 19, 7, 20, 6, 21, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_5_8_12 : Box4 [2, 5, 8, 12] 12 0 := smallProof [2, 5, 8, 12] [[26, 1], [23, 2, 24, 5, 25], [27, 3, 20, 7, 21, 6, 22, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_5_8 : Box4 [2, 5, 8] 8 1 := by
 apply pushBox b_2_5_8_8
 apply pushBox b_2_5_8_9
 apply pushBox b_2_5_8_10
 apply pushBox b_2_5_8_11
 apply pushBox b_2_5_8_12
 exact stopBox
theorem b_2_5_9_9 : Box4 [2, 5, 9, 9] 9 0 := smallProof [2, 5, 9, 9] [[24, 1], [21, 2, 22, 5, 23], [25, 3, 19, 4, 18, 6, 17, 7, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_5_9_10 : Box4 [2, 5, 9, 10] 10 0 := smallProof [2, 5, 9, 10] [[25, 1], [22, 2, 23, 5, 24], [26, 3, 20, 4, 19, 6, 18, 7, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_5_9_11 : Box4 [2, 5, 9, 11] 11 0 := smallProof [2, 5, 9, 11] [[26, 1], [23, 2, 24, 5, 25], [27, 3, 21, 4, 20, 6, 19, 7, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_5_9_12 : Box4 [2, 5, 9, 12] 12 0 := smallProof [2, 5, 9, 12] [[27, 1], [24, 2, 25, 5, 26], [28, 3, 22, 4, 21, 6, 20, 7, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_5_9 : Box4 [2, 5, 9] 9 1 := by
 apply pushBox b_2_5_9_9
 apply pushBox b_2_5_9_10
 apply pushBox b_2_5_9_11
 apply pushBox b_2_5_9_12
 exact stopBox
theorem b_2_5_10_10 : Box4 [2, 5, 10, 10] 10 0 := smallProof [2, 5, 10, 10] [[24, 5], [27, 2, 22, 4, 25], [26, 3, 20, 6, 21, 8, 19, 7, 23, 1], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_5_10_11 : Box4 [2, 5, 10, 11] 11 0 := smallProof [2, 5, 10, 11] [[25, 5], [28, 2, 23, 4, 26], [27, 3, 21, 6, 22, 8, 20, 7, 24, 1], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_5_10_12 : Box4 [2, 5, 10, 12] 12 0 := smallProof [2, 5, 10, 12] [[26, 5], [29, 2, 24, 4, 27], [28, 3, 22, 6, 23, 8, 21, 7, 25, 1], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_5_10 : Box4 [2, 5, 10] 10 1 := by
 apply pushBox b_2_5_10_10
 apply pushBox b_2_5_10_11
 apply pushBox b_2_5_10_12
 exact stopBox
theorem b_2_5_11_11 : Box4 [2, 5, 11, 11] 11 0 := smallProof [2, 5, 11, 11] [[29, 1], [25, 4, 24, 2, 28], [27, 3, 26, 7, 21, 8, 20, 5, 23, 6, 22], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_5_11_12 : Box4 [2, 5, 11, 12] 12 0 := smallProof [2, 5, 11, 12] [[30, 1], [26, 4, 25, 2, 29], [28, 3, 27, 7, 22, 8, 21, 5, 24, 6, 23], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_5_11 : Box4 [2, 5, 11] 11 1 := by
 apply pushBox b_2_5_11_11
 apply pushBox b_2_5_11_12
 exact stopBox
theorem b_2_5_12_12 : Box4 [2, 5, 12, 12] 12 0 := smallProof [2, 5, 12, 12] [[31, 1], [26, 4, 27, 3, 28], [29, 2, 30, 9, 22, 8, 23, 7, 24, 6, 25, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_5_12 : Box4 [2, 5, 12] 12 1 := by
 apply pushBox b_2_5_12_12
 exact stopBox
theorem b_2_5 : Box4 [2, 5] 5 2 := by
 apply pushBox b_2_5_5
 apply pushBox b_2_5_6
 apply pushBox b_2_5_7
 apply pushBox b_2_5_8
 apply pushBox b_2_5_9
 apply pushBox b_2_5_10
 apply pushBox b_2_5_11
 apply pushBox b_2_5_12
 exact stopBox
theorem b_1_8_8_8 : Box4 [1, 8, 8, 8] 8 0 := smallProof [1, 8, 8, 8] [[25], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12], [24, 1, 23, 2, 22, 3, 21, 4]] (by decide +kernel)
theorem b_1_8_8_9 : Box4 [1, 8, 8, 9] 9 0 := smallProof [1, 8, 8, 9] [[26], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12], [25, 1, 24, 2, 23, 3, 22, 4, 21]] (by decide +kernel)
theorem b_1_8_8_10 : Box4 [1, 8, 8, 10] 10 0 := smallProof [1, 8, 8, 10] [[27], [8, 19, 9, 18, 6, 21, 7, 20], [16, 11, 17, 10, 14, 13, 15, 12], [26, 1, 25, 2, 24, 3, 23, 4, 22, 5]] (by decide +kernel)
theorem b_1_8_8_11 : Box4 [1, 8, 8, 11] 11 0 := smallProof [1, 8, 8, 11] [[28], [8, 19, 9, 18, 6, 21, 7, 20], [16, 11, 17, 10, 14, 13, 15, 12], [27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22]] (by decide +kernel)
theorem b_1_8_8_12 : Box4 [1, 8, 8, 12] 12 0 := smallProof [1, 8, 8, 12] [[29], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12], [28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6]] (by decide +kernel)
theorem b_1_8_8 : Box4 [1, 8, 8] 8 1 := by
 apply pushBox b_1_8_8_8
 apply pushBox b_1_8_8_9
 apply pushBox b_1_8_8_10
 apply pushBox b_1_8_8_11
 apply pushBox b_1_8_8_12
 exact stopBox
theorem b_1_8_9_9 : Box4 [1, 8, 9, 9] 9 0 := smallProof [1, 8, 9, 9] [[27], [26, 1, 25, 2, 24, 3, 23, 4], [18, 8, 19, 7, 20, 6, 21, 5, 22], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_1_8_9_10 : Box4 [1, 8, 9, 10] 10 0 := smallProof [1, 8, 9, 10] [[28], [27, 1, 26, 2, 25, 3, 24, 4], [19, 8, 20, 7, 21, 6, 22, 5, 23], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_1_8_9_11 : Box4 [1, 8, 9, 11] 11 0 := smallProof [1, 8, 9, 11] [[29], [28, 1, 27, 2, 26, 3, 25, 4], [20, 8, 21, 7, 22, 6, 23, 5, 24], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_8_9_12 : Box4 [1, 8, 9, 12] 12 0 := smallProof [1, 8, 9, 12] [[30], [29, 1, 28, 2, 27, 3, 26, 4], [21, 8, 22, 7, 23, 6, 24, 5, 25], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_8_9 : Box4 [1, 8, 9] 9 1 := by
 apply pushBox b_1_8_9_9
 apply pushBox b_1_8_9_10
 apply pushBox b_1_8_9_11
 apply pushBox b_1_8_9_12
 exact stopBox
theorem b_1_8_10_10 : Box4 [1, 8, 10, 10] 10 0 := smallProof [1, 8, 10, 10] [[29], [28, 1, 27, 2, 26, 3, 25, 4], [20, 9, 21, 8, 22, 7, 23, 6, 24, 5], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_1_8_10_11 : Box4 [1, 8, 10, 11] 11 0 := smallProof [1, 8, 10, 11] [[30], [29, 1, 28, 2, 27, 3, 26, 4], [21, 9, 22, 8, 23, 7, 24, 6, 25, 5], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_1_8_10_12 : Box4 [1, 8, 10, 12] 12 0 := smallProof [1, 8, 10, 12] [[31], [30, 1, 29, 2, 28, 3, 27, 4], [22, 9, 23, 8, 24, 7, 25, 6, 26, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_8_10 : Box4 [1, 8, 10] 10 1 := by
 apply pushBox b_1_8_10_10
 apply pushBox b_1_8_10_11
 apply pushBox b_1_8_10_12
 exact stopBox
theorem b_1_8_11_11 : Box4 [1, 8, 11, 11] 11 0 := smallProof [1, 8, 11, 11] [[31], [30, 1, 29, 2, 28, 3, 27, 4], [22, 9, 21, 7, 24, 8, 23, 5, 26, 6, 25], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_1_8_11_12 : Box4 [1, 8, 11, 12] 12 0 := smallProof [1, 8, 11, 12] [[32], [31, 1, 30, 2, 29, 3, 28, 4], [23, 9, 22, 7, 25, 8, 24, 5, 27, 6, 26], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_8_11 : Box4 [1, 8, 11] 11 1 := by
 apply pushBox b_1_8_11_11
 apply pushBox b_1_8_11_12
 exact stopBox
theorem b_1_8_12_12 : Box4 [1, 8, 12, 12] 12 0 := smallProof [1, 8, 12, 12] [[33], [32, 1, 31, 2, 30, 3, 29, 4], [24, 10, 23, 8, 25, 9, 27, 7, 26, 5, 28, 6], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_1_8_12 : Box4 [1, 8, 12] 12 1 := by
 apply pushBox b_1_8_12_12
 exact stopBox
theorem b_1_8 : Box4 [1, 8] 8 2 := by
 apply pushBox b_1_8_8
 apply pushBox b_1_8_9
 apply pushBox b_1_8_10
 apply pushBox b_1_8_11
 apply pushBox b_1_8_12
 exact stopBox
theorem b_5_9_9_9 : Box4 [5, 9, 9, 9] 9 0 := smallProof [5, 9, 9, 9] [[32, 1, 31, 2, 30], [27, 4, 28, 3, 29, 7, 24, 8, 23], [9, 22, 10, 21, 11, 25, 6, 26, 5], [18, 13, 19, 12, 20, 16, 15, 17, 14]] (by decide +kernel)
theorem b_5_9_9_10 : Box4 [5, 9, 9, 10] 10 0 := smallProof [5, 9, 9, 10] [[32, 1, 31, 2, 30], [33, 6, 26, 5, 27, 4, 28, 3, 29], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_5_9_9_11 : Box4 [5, 9, 9, 11] 11 0 := smallProof [5, 9, 9, 11] [[34, 1, 29, 4, 31], [32, 3, 26, 5, 27, 8, 28, 2, 33], [30, 6, 24, 7, 23, 9, 22, 10, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_5_9_9_12 : Box4 [5, 9, 9, 12] 12 0 := smallProof [5, 9, 9, 12] [[35, 1, 30, 4, 32], [33, 3, 27, 5, 28, 8, 29, 2, 34], [31, 6, 25, 7, 24, 9, 23, 10, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_5_9_9 : Box4 [5, 9, 9] 9 1 := by
 apply pushBox b_5_9_9_9
 apply pushBox b_5_9_9_10
 apply pushBox b_5_9_9_11
 apply pushBox b_5_9_9_12
 exact stopBox
theorem b_5_9_10_10 : Box4 [5, 9, 10, 10] 10 0 := smallProof [5, 9, 10, 10] [[33, 1, 32, 2, 31], [34, 6, 27, 5, 28, 4, 29, 3, 30], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_5_9_10_11 : Box4 [5, 9, 10, 11] 11 0 := smallProof [5, 9, 10, 11] [[34, 1, 33, 2, 32], [35, 6, 28, 5, 29, 4, 30, 3, 31], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_5_9_10_12 : Box4 [5, 9, 10, 12] 12 0 := smallProof [5, 9, 10, 12] [[36, 2, 31, 4, 34], [33, 5, 24, 11, 25, 10, 26, 9, 27], [35, 3, 29, 6, 30, 8, 28, 7, 32, 1], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_5_9_10 : Box4 [5, 9, 10] 10 1 := by
 apply pushBox b_5_9_10_10
 apply pushBox b_5_9_10_11
 apply pushBox b_5_9_10_12
 exact stopBox
theorem b_5_9_11_11 : Box4 [5, 9, 11, 11] 11 0 := smallProof [5, 9, 11, 11] [[35, 1, 34, 2, 33], [36, 6, 29, 5, 30, 4, 31, 3, 32], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_5_9_11_12 : Box4 [5, 9, 11, 12] 12 0 := smallProof [5, 9, 11, 12] [[35, 3, 31, 2, 36], [37, 1, 32, 7, 28, 8, 30, 4, 34], [33, 6, 29, 5, 24, 11, 25, 10, 26, 9, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_5_9_11 : Box4 [5, 9, 11] 11 1 := by
 apply pushBox b_5_9_11_11
 apply pushBox b_5_9_11_12
 exact stopBox
theorem b_5_9_12_12 : Box4 [5, 9, 12, 12] 12 0 := smallProof [5, 9, 12, 12] [[37, 1, 36, 2, 35], [38, 6, 31, 5, 32, 4, 33, 3, 34], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_5_9_12 : Box4 [5, 9, 12] 12 1 := by
 apply pushBox b_5_9_12_12
 exact stopBox
theorem b_5_9 : Box4 [5, 9] 9 2 := by
 apply pushBox b_5_9_9
 apply pushBox b_5_9_10
 apply pushBox b_5_9_11
 apply pushBox b_5_9_12
 exact stopBox
theorem b_11_11_11_11 : Box4 [11, 11, 11, 11] 11 0 := smallProof [11, 11, 11, 11] [[44, 1, 43, 2, 42, 3, 41, 4, 40, 5, 39], [33, 10, 34, 9, 35, 8, 36, 7, 37, 6, 38], [11, 32, 12, 31, 13, 30, 14, 29, 15, 28, 16], [22, 23, 21, 24, 20, 25, 19, 26, 18, 27, 17]] (by decide +kernel)
theorem b_11_11_11_12 : Box4 [11, 11, 11, 12] 12 0 := smallProof [11, 11, 11, 12] [[45, 1, 44, 2, 43, 3, 42, 4, 41, 5, 40], [34, 10, 35, 9, 36, 8, 37, 7, 38, 6, 39], [12, 33, 11, 31, 14, 32, 13, 29, 16, 30, 15], [23, 22, 24, 21, 25, 20, 26, 19, 27, 18, 28, 17]] (by decide +kernel)
theorem b_11_11_11 : Box4 [11, 11, 11] 11 1 := by
 apply pushBox b_11_11_11_11
 apply pushBox b_11_11_11_12
 exact stopBox
theorem b_11_11_12_12 : Box4 [11, 11, 12, 12] 12 0 := smallProof [11, 11, 12, 12] [[46, 1, 45, 2, 44, 3, 43, 4, 42, 5, 41], [35, 10, 36, 9, 37, 8, 38, 7, 39, 6, 40], [12, 34, 11, 32, 13, 33, 15, 31, 14, 29, 16, 30], [24, 22, 23, 20, 25, 21, 27, 19, 26, 17, 28, 18]] (by decide +kernel)
theorem b_11_11_12 : Box4 [11, 11, 12] 12 1 := by
 apply pushBox b_11_11_12_12
 exact stopBox
theorem b_11_11 : Box4 [11, 11] 11 2 := by
 apply pushBox b_11_11_11
 apply pushBox b_11_11_12
 exact stopBox
end Spider.Pack
