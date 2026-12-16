import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_4_4_4_4 : Box4 [4, 4, 4, 4] 4 0 := smallProof [4, 4, 4, 4] [[4, 13, 3, 14], [8, 9, 7, 10], [12, 5, 11, 6], [16, 1, 15, 2]] (by decide +kernel)
theorem b_4_4_4_5 : Box4 [4, 4, 4, 5] 5 0 := smallProof [4, 4, 4, 5] [[4, 13, 3, 14], [8, 9, 7, 10], [12, 5, 11, 6], [17, 1, 16, 2, 15]] (by decide +kernel)
theorem b_4_4_4_6 : Box4 [4, 4, 4, 6] 6 0 := smallProof [4, 4, 4, 6] [[4, 15, 5, 14], [8, 11, 9, 10], [12, 7, 13, 6], [18, 1, 17, 2, 16, 3]] (by decide +kernel)
theorem b_4_4_4_7 : Box4 [4, 4, 4, 7] 7 0 := smallProof [4, 4, 4, 7] [[4, 15, 5, 14], [8, 11, 9, 10], [12, 7, 13, 6], [19, 1, 18, 2, 17, 3, 16]] (by decide +kernel)
theorem b_4_4_4_8 : Box4 [4, 4, 4, 8] 8 0 := smallProof [4, 4, 4, 8] [[16, 5, 15, 6], [12, 9, 11, 10], [20, 1, 19, 2], [8, 13, 7, 14, 18, 3, 17, 4]] (by decide +kernel)
theorem b_4_4_4_9 : Box4 [4, 4, 4, 9] 9 0 := smallProof [4, 4, 4, 9] [[16, 5, 15, 6], [12, 9, 11, 10], [20, 1, 19, 2], [21, 13, 8, 14, 7, 3, 18, 4, 17]] (by decide +kernel)
theorem b_4_4_4_10 : Box4 [4, 4, 4, 10] 10 0 := smallProof [4, 4, 4, 10] [[16, 7, 17, 6], [12, 11, 13, 10], [20, 3, 21, 2], [22, 1, 9, 14, 8, 15, 19, 4, 18, 5]] (by decide +kernel)
theorem b_4_4_4_11 : Box4 [4, 4, 4, 11] 11 0 := smallProof [4, 4, 4, 11] [[16, 7, 17, 6], [12, 11, 13, 10], [20, 3, 21, 2], [23, 1, 22, 14, 9, 15, 8, 4, 19, 5, 18]] (by decide +kernel)
theorem b_4_4_4_12 : Box4 [4, 4, 4, 12] 12 0 := smallProof [4, 4, 4, 12] [[20, 5, 19, 6], [16, 9, 15, 10], [24, 1, 23, 2], [12, 13, 11, 14, 22, 3, 21, 4, 8, 17, 7, 18]] (by decide +kernel)
theorem b_4_4_4 : Box4 [4, 4, 4] 4 1 := by
 apply pushBox b_4_4_4_4
 apply pushBox b_4_4_4_5
 apply pushBox b_4_4_4_6
 apply pushBox b_4_4_4_7
 apply pushBox b_4_4_4_8
 apply pushBox b_4_4_4_9
 apply pushBox b_4_4_4_10
 apply pushBox b_4_4_4_11
 apply pushBox b_4_4_4_12
 exact stopBox
theorem b_4_4_5_5 : Box4 [4, 4, 5, 5] 5 0 := smallProof [4, 4, 5, 5] [[17, 4, 15, 3], [18, 2, 16, 1], [10, 11, 9, 12, 8], [5, 14, 6, 13, 7]] (by decide +kernel)
theorem b_4_4_5_6 : Box4 [4, 4, 5, 6] 6 0 := smallProof [4, 4, 5, 6] [[18, 4, 16, 3], [19, 2, 17, 1], [11, 8, 12, 10, 9], [5, 15, 6, 14, 7, 13]] (by decide +kernel)
theorem b_4_4_5_7 : Box4 [4, 4, 5, 7] 7 0 := smallProof [4, 4, 5, 7] [[19, 4, 17, 3], [20, 2, 18, 1], [12, 9, 13, 11, 10], [5, 16, 6, 15, 7, 14, 8]] (by decide +kernel)
theorem b_4_4_5_8 : Box4 [4, 4, 5, 8] 8 0 := smallProof [4, 4, 5, 8] [[20, 4, 18, 3], [21, 2, 19, 1], [13, 9, 12, 10, 11], [5, 17, 6, 16, 7, 15, 8, 14]] (by decide +kernel)
theorem b_4_4_5_9 : Box4 [4, 4, 5, 9] 9 0 := smallProof [4, 4, 5, 9] [[21, 4, 19, 3], [22, 2, 20, 1], [14, 10, 13, 11, 12], [5, 18, 6, 17, 7, 16, 8, 15, 9]] (by decide +kernel)
theorem b_4_4_5_10 : Box4 [4, 4, 5, 10] 10 0 := smallProof [4, 4, 5, 10] [[12, 11, 13, 10], [16, 7, 17, 6], [23, 3, 20, 2, 21], [22, 1, 9, 14, 8, 15, 19, 4, 18, 5]] (by decide +kernel)
theorem b_4_4_5_11 : Box4 [4, 4, 5, 11] 11 0 := smallProof [4, 4, 5, 11] [[14, 9, 10, 13], [23, 3, 21, 11], [24, 7, 16, 4, 12], [22, 1, 20, 5, 18, 2, 8, 15, 19, 17, 6]] (by decide +kernel)
theorem b_4_4_5_12 : Box4 [4, 4, 5, 12] 12 0 := smallProof [4, 4, 5, 12] [[16, 9, 15, 10], [20, 5, 19, 6], [25, 1, 24, 2, 23], [12, 13, 11, 14, 22, 3, 21, 4, 8, 17, 7, 18]] (by decide +kernel)
theorem b_4_4_5 : Box4 [4, 4, 5] 5 1 := by
 apply pushBox b_4_4_5_5
 apply pushBox b_4_4_5_6
 apply pushBox b_4_4_5_7
 apply pushBox b_4_4_5_8
 apply pushBox b_4_4_5_9
 apply pushBox b_4_4_5_10
 apply pushBox b_4_4_5_11
 apply pushBox b_4_4_5_12
 exact stopBox
theorem b_4_4_6_6 : Box4 [4, 4, 6, 6] 6 0 := smallProof [4, 4, 6, 6] [[6, 15, 5, 16], [12, 9, 17, 4], [20, 1, 19, 2, 18, 3], [14, 7, 11, 10, 8, 13]] (by decide +kernel)
theorem b_4_4_6_7 : Box4 [4, 4, 6, 7] 7 0 := smallProof [4, 4, 6, 7] [[6, 15, 5, 16], [12, 9, 17, 4], [20, 1, 19, 2, 18, 3], [21, 7, 14, 10, 11, 13, 8]] (by decide +kernel)
theorem b_4_4_6_8 : Box4 [4, 4, 6, 8] 8 0 := smallProof [4, 4, 6, 8] [[16, 7, 17, 6], [12, 11, 13, 10], [22, 1, 21, 2, 20, 3], [8, 15, 9, 14, 18, 5, 19, 4]] (by decide +kernel)
theorem b_4_4_6_9 : Box4 [4, 4, 6, 9] 9 0 := smallProof [4, 4, 6, 9] [[16, 7, 17, 6], [12, 11, 13, 10], [22, 1, 21, 2, 20, 3], [23, 15, 8, 14, 9, 5, 18, 4, 19]] (by decide +kernel)
theorem b_4_4_6_10 : Box4 [4, 4, 6, 10] 10 0 := smallProof [4, 4, 6, 10] [[24, 1, 15, 10], [12, 13, 21, 4], [22, 3, 23, 2, 20, 5], [16, 9, 19, 6, 8, 17, 11, 14, 18, 7]] (by decide +kernel)
theorem b_4_4_6_11 : Box4 [4, 4, 6, 11] 11 0 := smallProof [4, 4, 6, 11] [[24, 1, 15, 10], [12, 13, 21, 4], [22, 3, 23, 2, 20, 5], [25, 9, 16, 6, 19, 17, 8, 14, 11, 7, 18]] (by decide +kernel)
theorem b_4_4_6_12 : Box4 [4, 4, 6, 12] 12 0 := smallProof [4, 4, 6, 12] [[20, 7, 21, 6], [16, 11, 17, 10], [26, 1, 25, 2, 24, 3], [12, 15, 13, 14, 22, 5, 23, 4, 8, 19, 9, 18]] (by decide +kernel)
theorem b_4_4_6 : Box4 [4, 4, 6] 6 1 := by
 apply pushBox b_4_4_6_6
 apply pushBox b_4_4_6_7
 apply pushBox b_4_4_6_8
 apply pushBox b_4_4_6_9
 apply pushBox b_4_4_6_10
 apply pushBox b_4_4_6_11
 apply pushBox b_4_4_6_12
 exact stopBox
theorem b_4_4_7_7 : Box4 [4, 4, 7, 7] 7 0 := smallProof [4, 4, 7, 7] [[21, 4, 19, 3], [22, 2, 20, 1], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_4_4_7_8 : Box4 [4, 4, 7, 8] 8 0 := smallProof [4, 4, 7, 8] [[23, 2, 19, 1], [22, 3, 18, 4], [20, 7, 16, 6, 17, 5, 21], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_4_4_7_9 : Box4 [4, 4, 7, 9] 9 0 := smallProof [4, 4, 7, 9] [[24, 2, 20, 1], [23, 3, 19, 4], [21, 7, 17, 6, 18, 5, 22], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_4_4_7_10 : Box4 [4, 4, 7, 10] 10 0 := smallProof [4, 4, 7, 10] [[25, 2, 21, 1], [24, 3, 20, 4], [22, 7, 18, 6, 19, 5, 23], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_4_4_7_11 : Box4 [4, 4, 7, 11] 11 0 := smallProof [4, 4, 7, 11] [[26, 2, 22, 1], [25, 3, 21, 4], [23, 7, 19, 6, 20, 5, 24], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_4_4_7_12 : Box4 [4, 4, 7, 12] 12 0 := smallProof [4, 4, 7, 12] [[27, 2, 23, 1], [26, 3, 22, 4], [24, 7, 20, 6, 21, 5, 25], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_4_4_7 : Box4 [4, 4, 7] 7 1 := by
 apply pushBox b_4_4_7_7
 apply pushBox b_4_4_7_8
 apply pushBox b_4_4_7_9
 apply pushBox b_4_4_7_10
 apply pushBox b_4_4_7_11
 apply pushBox b_4_4_7_12
 exact stopBox
theorem b_4_4_8_8 : Box4 [4, 4, 8, 8] 8 0 := smallProof [4, 4, 8, 8] [[23, 4, 21, 3], [24, 2, 22, 1], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_4_4_8_9 : Box4 [4, 4, 8, 9] 9 0 := smallProof [4, 4, 8, 9] [[23, 6, 22, 1], [25, 3, 21, 2], [24, 4, 18, 8, 19, 7, 20, 5], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_4_4_8_10 : Box4 [4, 4, 8, 10] 10 0 := smallProof [4, 4, 8, 10] [[24, 6, 23, 1], [26, 3, 22, 2], [25, 4, 19, 8, 20, 7, 21, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_4_4_8_11 : Box4 [4, 4, 8, 11] 11 0 := smallProof [4, 4, 8, 11] [[25, 6, 24, 1], [27, 3, 23, 2], [26, 4, 20, 8, 21, 7, 22, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_4_4_8_12 : Box4 [4, 4, 8, 12] 12 0 := smallProof [4, 4, 8, 12] [[26, 6, 25, 1], [28, 3, 24, 2], [27, 4, 21, 8, 22, 7, 23, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_4_4_8 : Box4 [4, 4, 8] 8 1 := by
 apply pushBox b_4_4_8_8
 apply pushBox b_4_4_8_9
 apply pushBox b_4_4_8_10
 apply pushBox b_4_4_8_11
 apply pushBox b_4_4_8_12
 exact stopBox
theorem b_4_4_9_9 : Box4 [4, 4, 9, 9] 9 0 := smallProof [4, 4, 9, 9] [[24, 6, 23, 1], [26, 3, 22, 2], [25, 4, 20, 5, 19, 7, 18, 8, 21], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_4_4_9_10 : Box4 [4, 4, 9, 10] 10 0 := smallProof [4, 4, 9, 10] [[25, 6, 24, 1], [27, 3, 23, 2], [26, 4, 21, 5, 20, 7, 19, 8, 22], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_4_4_9_11 : Box4 [4, 4, 9, 11] 11 0 := smallProof [4, 4, 9, 11] [[26, 6, 25, 1], [28, 3, 24, 2], [27, 4, 22, 5, 21, 7, 20, 8, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_4_4_9_12 : Box4 [4, 4, 9, 12] 12 0 := smallProof [4, 4, 9, 12] [[27, 6, 26, 1], [29, 3, 25, 2], [28, 4, 23, 5, 22, 7, 21, 8, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_4_4_9 : Box4 [4, 4, 9] 9 1 := by
 apply pushBox b_4_4_9_9
 apply pushBox b_4_4_9_10
 apply pushBox b_4_4_9_11
 apply pushBox b_4_4_9_12
 exact stopBox
theorem b_4_4_10_10 : Box4 [4, 4, 10, 10] 10 0 := smallProof [4, 4, 10, 10] [[27, 2, 25, 1], [26, 4, 24, 3], [28, 9, 20, 8, 21, 7, 22, 6, 23, 5], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_4_4_10_11 : Box4 [4, 4, 10, 11] 11 0 := smallProof [4, 4, 10, 11] [[28, 2, 26, 1], [27, 4, 25, 3], [29, 9, 21, 8, 22, 7, 23, 6, 24, 5], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_4_10_12 : Box4 [4, 4, 10, 12] 12 0 := smallProof [4, 4, 10, 12] [[29, 2, 27, 1], [28, 4, 26, 3], [30, 9, 22, 8, 23, 7, 24, 6, 25, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_4_10 : Box4 [4, 4, 10] 10 1 := by
 apply pushBox b_4_4_10_10
 apply pushBox b_4_4_10_11
 apply pushBox b_4_4_10_12
 exact stopBox
theorem b_4_4_11_11 : Box4 [4, 4, 11, 11] 11 0 := smallProof [4, 4, 11, 11] [[29, 2, 27, 1], [28, 4, 26, 3], [30, 9, 21, 8, 22, 7, 23, 6, 24, 5, 25], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_4_11_12 : Box4 [4, 4, 11, 12] 12 0 := smallProof [4, 4, 11, 12] [[30, 2, 28, 1], [29, 4, 27, 3], [31, 9, 22, 8, 23, 7, 24, 6, 25, 5, 26], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_4_11 : Box4 [4, 4, 11] 11 1 := by
 apply pushBox b_4_4_11_11
 apply pushBox b_4_4_11_12
 exact stopBox
theorem b_4_4_12_12 : Box4 [4, 4, 12, 12] 12 0 := smallProof [4, 4, 12, 12] [[31, 2, 29, 1], [30, 4, 28, 3], [32, 9, 23, 10, 25, 7, 24, 8, 27, 5, 26, 6], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_4_12 : Box4 [4, 4, 12] 12 1 := by
 apply pushBox b_4_4_12_12
 exact stopBox
theorem b_4_4 : Box4 [4, 4] 4 2 := by
 apply pushBox b_4_4_4
 apply pushBox b_4_4_5
 apply pushBox b_4_4_6
 apply pushBox b_4_4_7
 apply pushBox b_4_4_8
 apply pushBox b_4_4_9
 apply pushBox b_4_4_10
 apply pushBox b_4_4_11
 apply pushBox b_4_4_12
 exact stopBox
theorem b_3_9_9_9 : Box4 [3, 9, 9, 9] 9 0 := smallProof [3, 9, 9, 9] [[30, 1, 29], [27, 2, 28, 4, 26, 3, 24, 5, 25], [9, 20, 10, 22, 8, 21, 6, 23, 7], [18, 11, 19, 13, 17, 12, 15, 14, 16]] (by decide +kernel)
theorem b_3_9_9_10 : Box4 [3, 9, 9, 10] 10 0 := smallProof [3, 9, 9, 10] [[27, 4, 28], [31, 1, 26, 5, 25, 7, 24, 2, 30], [29, 3, 22, 6, 21, 8, 20, 9, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_3_9_9_11 : Box4 [3, 9, 9, 11] 11 0 := smallProof [3, 9, 9, 11] [[28, 4, 29], [32, 1, 27, 5, 26, 7, 25, 2, 31], [30, 3, 23, 6, 22, 8, 21, 9, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_9_9_12 : Box4 [3, 9, 9, 12] 12 0 := smallProof [3, 9, 9, 12] [[29, 4, 30], [33, 1, 28, 5, 27, 7, 26, 2, 32], [31, 3, 24, 6, 23, 8, 22, 9, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_9_9 : Box4 [3, 9, 9] 9 1 := by
 apply pushBox b_3_9_9_9
 apply pushBox b_3_9_9_10
 apply pushBox b_3_9_9_11
 apply pushBox b_3_9_9_12
 exact stopBox
theorem b_3_9_10_10 : Box4 [3, 9, 10, 10] 10 0 := smallProof [3, 9, 10, 10] [[32, 1, 31], [29, 2, 30, 4, 28, 3, 26, 5, 27], [10, 21, 9, 22, 8, 23, 7, 24, 6, 25], [20, 11, 19, 12, 18, 13, 17, 14, 16, 15]] (by decide +kernel)
theorem b_3_9_10_11 : Box4 [3, 9, 10, 11] 11 0 := smallProof [3, 9, 10, 11] [[33, 2, 31], [32, 4, 26, 10, 22, 9, 23, 8, 25], [30, 5, 24, 6, 29, 3, 27, 7, 28, 1], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_3_9_10_12 : Box4 [3, 9, 10, 12] 12 0 := smallProof [3, 9, 10, 12] [[34, 2, 32], [33, 4, 27, 10, 23, 9, 24, 8, 26], [31, 5, 25, 6, 30, 3, 28, 7, 29, 1], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_9_10 : Box4 [3, 9, 10] 10 1 := by
 apply pushBox b_3_9_10_10
 apply pushBox b_3_9_10_11
 apply pushBox b_3_9_10_12
 exact stopBox
theorem b_3_9_11_11 : Box4 [3, 9, 11, 11] 11 0 := smallProof [3, 9, 11, 11] [[34, 1, 31], [29, 6, 24, 7, 23, 9, 22, 10, 25], [32, 4, 26, 5, 30, 3, 27, 8, 28, 2, 33], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_3_9_11_12 : Box4 [3, 9, 11, 12] 12 0 := smallProof [3, 9, 11, 12] [[35, 1, 32], [30, 6, 25, 7, 24, 9, 23, 10, 26], [33, 4, 27, 5, 31, 3, 28, 8, 29, 2, 34], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_9_11 : Box4 [3, 9, 11] 11 1 := by
 apply pushBox b_3_9_11_11
 apply pushBox b_3_9_11_12
 exact stopBox
theorem b_3_9_12_12 : Box4 [3, 9, 12, 12] 12 0 := smallProof [3, 9, 12, 12] [[36, 1, 33], [31, 3, 32, 5, 27, 7, 28, 2, 35], [34, 4, 29, 6, 30, 11, 24, 10, 25, 9, 26, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_3_9_12 : Box4 [3, 9, 12] 12 1 := by
 apply pushBox b_3_9_12_12
 exact stopBox
theorem b_3_9 : Box4 [3, 9] 9 2 := by
 apply pushBox b_3_9_9
 apply pushBox b_3_9_10
 apply pushBox b_3_9_11
 apply pushBox b_3_9_12
 exact stopBox
theorem b_4_10_10_10 : Box4 [4, 10, 10, 10] 10 0 := smallProof [4, 10, 10, 10] [[34, 1, 33, 2], [30, 4, 31, 3, 32, 7, 28, 6, 29, 5], [10, 26, 9, 27, 8, 23, 12, 24, 11, 25], [20, 14, 21, 13, 22, 17, 18, 16, 19, 15]] (by decide +kernel)
theorem b_4_10_10_11 : Box4 [4, 10, 10, 11] 11 0 := smallProof [4, 10, 10, 11] [[35, 1, 34, 2], [31, 4, 32, 3, 33, 7, 29, 6, 30, 5], [11, 24, 12, 26, 10, 25, 8, 28, 9, 27], [21, 14, 22, 13, 23, 17, 18, 16, 19, 15, 20]] (by decide +kernel)
theorem b_4_10_10_12 : Box4 [4, 10, 10, 12] 12 0 := smallProof [4, 10, 10, 12] [[36, 1, 35, 2], [32, 4, 33, 3, 34, 7, 30, 6, 31, 5], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29], [22, 14, 23, 13, 24, 17, 19, 18, 21, 15, 20, 16]] (by decide +kernel)
theorem b_4_10_10 : Box4 [4, 10, 10] 10 1 := by
 apply pushBox b_4_10_10_10
 apply pushBox b_4_10_10_11
 apply pushBox b_4_10_10_12
 exact stopBox
theorem b_4_10_11_11 : Box4 [4, 10, 11, 11] 11 0 := smallProof [4, 10, 11, 11] [[36, 1, 35, 2], [32, 4, 33, 3, 34, 7, 30, 6, 31, 5], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_4_10_11_12 : Box4 [4, 10, 11, 12] 12 0 := smallProof [4, 10, 11, 12] [[37, 1, 36, 2], [33, 4, 34, 3, 35, 7, 31, 6, 32, 5], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_4_10_11 : Box4 [4, 10, 11] 11 1 := by
 apply pushBox b_4_10_11_11
 apply pushBox b_4_10_11_12
 exact stopBox
theorem b_4_10_12_12 : Box4 [4, 10, 12, 12] 12 0 := smallProof [4, 10, 12, 12] [[38, 1, 37, 2], [34, 4, 35, 3, 36, 7, 32, 6, 33, 5], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_4_10_12 : Box4 [4, 10, 12] 12 1 := by
 apply pushBox b_4_10_12_12
 exact stopBox
theorem b_4_10 : Box4 [4, 10] 10 2 := by
 apply pushBox b_4_10_10
 apply pushBox b_4_10_11
 apply pushBox b_4_10_12
 exact stopBox
theorem b_9_11_11_11 : Box4 [9, 11, 11, 11] 11 0 := smallProof [9, 11, 11, 11] [[42, 1, 41, 2, 40, 3, 39, 4, 38], [33, 9, 32, 7, 35, 8, 34, 5, 37, 6, 36], [11, 31, 10, 29, 13, 30, 12, 27, 15, 28, 14], [22, 20, 21, 18, 24, 19, 23, 16, 26, 17, 25]] (by decide +kernel)
theorem b_9_11_11_12 : Box4 [9, 11, 11, 12] 12 0 := smallProof [9, 11, 11, 12] [[43, 1, 42, 2, 41, 3, 40, 4, 39], [34, 9, 33, 7, 36, 8, 35, 5, 38, 6, 37], [12, 31, 11, 32, 10, 28, 15, 29, 14, 30, 13], [23, 21, 22, 19, 24, 20, 26, 18, 25, 16, 27, 17]] (by decide +kernel)
theorem b_9_11_11 : Box4 [9, 11, 11] 11 1 := by
 apply pushBox b_9_11_11_11
 apply pushBox b_9_11_11_12
 exact stopBox
theorem b_9_11_12_12 : Box4 [9, 11, 12, 12] 12 0 := smallProof [9, 11, 12, 12] [[44, 1, 43, 2, 42, 3, 41, 4, 40], [35, 9, 34, 7, 37, 8, 36, 5, 39, 6, 38], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_9_11_12 : Box4 [9, 11, 12] 12 1 := by
 apply pushBox b_9_11_12_12
 exact stopBox
theorem b_9_11 : Box4 [9, 11] 11 2 := by
 apply pushBox b_9_11_11
 apply pushBox b_9_11_12
 exact stopBox
end Spider.Pack
