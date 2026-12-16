import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_4_5_5_5 : Box4 [4, 5, 5, 5] 5 0 := smallProof [4, 5, 5, 5] [[19, 1, 18, 2], [15, 4, 16, 3, 17], [5, 14, 6, 13, 7], [10, 11, 9, 12, 8]] (by decide +kernel)
theorem b_4_5_5_6 : Box4 [4, 5, 5, 6] 6 0 := smallProof [4, 5, 5, 6] [[20, 1, 19, 2], [16, 4, 17, 3, 18], [11, 8, 12, 10, 9], [5, 15, 6, 14, 7, 13]] (by decide +kernel)
theorem b_4_5_5_7 : Box4 [4, 5, 5, 7] 7 0 := smallProof [4, 5, 5, 7] [[21, 1, 20, 2], [15, 6, 14, 4, 18], [17, 5, 16, 3, 19], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_4_5_5_8 : Box4 [4, 5, 5, 8] 8 0 := smallProof [4, 5, 5, 8] [[22, 1, 21, 2], [16, 6, 15, 4, 19], [18, 5, 17, 3, 20], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_4_5_5_9 : Box4 [4, 5, 5, 9] 9 0 := smallProof [4, 5, 5, 9] [[23, 1, 22, 2], [17, 6, 16, 4, 20], [19, 5, 18, 3, 21], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_4_5_5_10 : Box4 [4, 5, 5, 10] 10 0 := smallProof [4, 5, 5, 10] [[24, 1, 23, 2], [18, 6, 17, 4, 21], [20, 5, 19, 3, 22], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_4_5_5_11 : Box4 [4, 5, 5, 11] 11 0 := smallProof [4, 5, 5, 11] [[25, 1, 24, 2], [19, 6, 18, 4, 22], [21, 5, 20, 3, 23], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_4_5_5_12 : Box4 [4, 5, 5, 12] 12 0 := smallProof [4, 5, 5, 12] [[26, 1, 25, 2], [20, 6, 19, 4, 23], [22, 5, 21, 3, 24], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_4_5_5 : Box4 [4, 5, 5] 5 1 := by
 apply pushBox b_4_5_5_5
 apply pushBox b_4_5_5_6
 apply pushBox b_4_5_5_7
 apply pushBox b_4_5_5_8
 apply pushBox b_4_5_5_9
 apply pushBox b_4_5_5_10
 apply pushBox b_4_5_5_11
 apply pushBox b_4_5_5_12
 exact stopBox
theorem b_4_5_6_6 : Box4 [4, 5, 6, 6] 6 0 := smallProof [4, 5, 6, 6] [[21, 1, 20, 2], [17, 4, 18, 3, 19], [6, 16, 5, 14, 7, 15], [12, 8, 13, 10, 11, 9]] (by decide +kernel)
theorem b_4_5_6_7 : Box4 [4, 5, 6, 7] 7 0 := smallProof [4, 5, 6, 7] [[22, 1, 21, 2], [18, 4, 19, 3, 20], [7, 15, 6, 16, 5, 17], [13, 8, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_4_5_6_8 : Box4 [4, 5, 6, 8] 8 0 := smallProof [4, 5, 6, 8] [[23, 1, 22, 2], [19, 4, 17, 5, 21], [18, 7, 16, 6, 20, 3], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_4_5_6_9 : Box4 [4, 5, 6, 9] 9 0 := smallProof [4, 5, 6, 9] [[24, 1, 23, 2], [20, 4, 18, 5, 22], [19, 7, 17, 6, 21, 3], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_4_5_6_10 : Box4 [4, 5, 6, 10] 10 0 := smallProof [4, 5, 6, 10] [[25, 1, 24, 2], [21, 4, 19, 5, 23], [20, 7, 18, 6, 22, 3], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_4_5_6_11 : Box4 [4, 5, 6, 11] 11 0 := smallProof [4, 5, 6, 11] [[26, 1, 25, 2], [22, 4, 20, 5, 24], [21, 7, 19, 6, 23, 3], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_4_5_6_12 : Box4 [4, 5, 6, 12] 12 0 := smallProof [4, 5, 6, 12] [[27, 1, 26, 2], [23, 4, 21, 5, 25], [22, 7, 20, 6, 24, 3], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_4_5_6 : Box4 [4, 5, 6] 6 1 := by
 apply pushBox b_4_5_6_6
 apply pushBox b_4_5_6_7
 apply pushBox b_4_5_6_8
 apply pushBox b_4_5_6_9
 apply pushBox b_4_5_6_10
 apply pushBox b_4_5_6_11
 apply pushBox b_4_5_6_12
 exact stopBox
theorem b_4_5_7_7 : Box4 [4, 5, 7, 7] 7 0 := smallProof [4, 5, 7, 7] [[23, 1, 22, 2], [19, 4, 20, 3, 21], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_4_5_7_8 : Box4 [4, 5, 7, 8] 8 0 := smallProof [4, 5, 7, 8] [[24, 2, 20, 1], [23, 3, 18, 6, 22], [21, 4, 17, 7, 16, 5, 19], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_4_5_7_9 : Box4 [4, 5, 7, 9] 9 0 := smallProof [4, 5, 7, 9] [[25, 2, 21, 1], [24, 3, 19, 6, 23], [22, 4, 18, 7, 17, 5, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_4_5_7_10 : Box4 [4, 5, 7, 10] 10 0 := smallProof [4, 5, 7, 10] [[26, 2, 22, 1], [25, 3, 20, 6, 24], [23, 4, 19, 7, 18, 5, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_4_5_7_11 : Box4 [4, 5, 7, 11] 11 0 := smallProof [4, 5, 7, 11] [[27, 2, 23, 1], [26, 3, 21, 6, 25], [24, 4, 20, 7, 19, 5, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_4_5_7_12 : Box4 [4, 5, 7, 12] 12 0 := smallProof [4, 5, 7, 12] [[28, 2, 24, 1], [27, 3, 22, 6, 26], [25, 4, 21, 7, 20, 5, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_4_5_7 : Box4 [4, 5, 7] 7 1 := by
 apply pushBox b_4_5_7_7
 apply pushBox b_4_5_7_8
 apply pushBox b_4_5_7_9
 apply pushBox b_4_5_7_10
 apply pushBox b_4_5_7_11
 apply pushBox b_4_5_7_12
 exact stopBox
theorem b_4_5_8_8 : Box4 [4, 5, 8, 8] 8 0 := smallProof [4, 5, 8, 8] [[25, 1, 24, 2], [21, 4, 22, 3, 23], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_4_5_8_9 : Box4 [4, 5, 8, 9] 9 0 := smallProof [4, 5, 8, 9] [[25, 4, 23, 1], [26, 3, 20, 5, 21], [24, 6, 19, 7, 18, 8, 22, 2], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_4_5_8_10 : Box4 [4, 5, 8, 10] 10 0 := smallProof [4, 5, 8, 10] [[26, 4, 24, 1], [27, 3, 21, 5, 22], [25, 6, 20, 7, 19, 8, 23, 2], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_4_5_8_11 : Box4 [4, 5, 8, 11] 11 0 := smallProof [4, 5, 8, 11] [[27, 4, 25, 1], [28, 3, 22, 5, 23], [26, 6, 21, 7, 20, 8, 24, 2], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_4_5_8_12 : Box4 [4, 5, 8, 12] 12 0 := smallProof [4, 5, 8, 12] [[28, 4, 26, 1], [29, 3, 23, 5, 24], [27, 6, 22, 7, 21, 8, 25, 2], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_4_5_8 : Box4 [4, 5, 8] 8 1 := by
 apply pushBox b_4_5_8_8
 apply pushBox b_4_5_8_9
 apply pushBox b_4_5_8_10
 apply pushBox b_4_5_8_11
 apply pushBox b_4_5_8_12
 exact stopBox
theorem b_4_5_9_9 : Box4 [4, 5, 9, 9] 9 0 := smallProof [4, 5, 9, 9] [[23, 6, 19, 5], [25, 3, 21, 2, 26], [27, 1, 22, 7, 18, 8, 20, 4, 24], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_4_5_9_10 : Box4 [4, 5, 9, 10] 10 0 := smallProof [4, 5, 9, 10] [[24, 6, 20, 5], [26, 3, 22, 2, 27], [28, 1, 23, 7, 19, 8, 21, 4, 25], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_4_5_9_11 : Box4 [4, 5, 9, 11] 11 0 := smallProof [4, 5, 9, 11] [[25, 6, 21, 5], [27, 3, 23, 2, 28], [29, 1, 24, 7, 20, 8, 22, 4, 26], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_4_5_9_12 : Box4 [4, 5, 9, 12] 12 0 := smallProof [4, 5, 9, 12] [[26, 6, 22, 5], [28, 3, 24, 2, 29], [30, 1, 25, 7, 21, 8, 23, 4, 27], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_4_5_9 : Box4 [4, 5, 9] 9 1 := by
 apply pushBox b_4_5_9_9
 apply pushBox b_4_5_9_10
 apply pushBox b_4_5_9_11
 apply pushBox b_4_5_9_12
 exact stopBox
theorem b_4_5_10_10 : Box4 [4, 5, 10, 10] 10 0 := smallProof [4, 5, 10, 10] [[29, 2, 27, 1], [24, 4, 25, 3, 26], [28, 9, 20, 8, 21, 7, 22, 6, 23, 5], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_4_5_10_11 : Box4 [4, 5, 10, 11] 11 0 := smallProof [4, 5, 10, 11] [[30, 2, 28, 1], [25, 4, 26, 3, 27], [29, 9, 21, 8, 22, 7, 23, 6, 24, 5], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_5_10_12 : Box4 [4, 5, 10, 12] 12 0 := smallProof [4, 5, 10, 12] [[31, 2, 29, 1], [26, 4, 27, 3, 28], [30, 9, 22, 8, 23, 7, 24, 6, 25, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_5_10 : Box4 [4, 5, 10] 10 1 := by
 apply pushBox b_4_5_10_10
 apply pushBox b_4_5_10_11
 apply pushBox b_4_5_10_12
 exact stopBox
theorem b_4_5_11_11 : Box4 [4, 5, 11, 11] 11 0 := smallProof [4, 5, 11, 11] [[30, 3, 27, 1], [28, 6, 23, 8, 24], [31, 2, 25, 5, 26, 7, 21, 9, 22, 4, 29], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_4_5_11_12 : Box4 [4, 5, 11, 12] 12 0 := smallProof [4, 5, 11, 12] [[31, 3, 28, 1], [29, 6, 24, 8, 25], [32, 2, 26, 5, 27, 7, 22, 9, 23, 4, 30], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_4_5_11 : Box4 [4, 5, 11] 11 1 := by
 apply pushBox b_4_5_11_11
 apply pushBox b_4_5_11_12
 exact stopBox
theorem b_4_5_12_12 : Box4 [4, 5, 12, 12] 12 0 := smallProof [4, 5, 12, 12] [[32, 3, 29, 1], [30, 6, 25, 4, 31], [33, 2, 27, 5, 28, 8, 26, 9, 24, 10, 23, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_4_5_12 : Box4 [4, 5, 12] 12 1 := by
 apply pushBox b_4_5_12_12
 exact stopBox
theorem b_4_5 : Box4 [4, 5] 5 2 := by
 apply pushBox b_4_5_5
 apply pushBox b_4_5_6
 apply pushBox b_4_5_7
 apply pushBox b_4_5_8
 apply pushBox b_4_5_9
 apply pushBox b_4_5_10
 apply pushBox b_4_5_11
 apply pushBox b_4_5_12
 exact stopBox
theorem b_1_9_9_9 : Box4 [1, 9, 9, 9] 9 0 := smallProof [1, 9, 9, 9] [[28], [27, 1, 26, 2, 25, 3, 24, 4, 23], [18, 8, 19, 7, 20, 6, 21, 5, 22], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_1_9_9_10 : Box4 [1, 9, 9, 10] 10 0 := smallProof [1, 9, 9, 10] [[29], [28, 1, 27, 2, 26, 3, 25, 4, 24], [19, 8, 20, 7, 21, 6, 22, 5, 23], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_1_9_9_11 : Box4 [1, 9, 9, 11] 11 0 := smallProof [1, 9, 9, 11] [[30], [29, 1, 28, 2, 27, 3, 26, 4, 25], [20, 8, 21, 7, 22, 6, 23, 5, 24], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_9_9_12 : Box4 [1, 9, 9, 12] 12 0 := smallProof [1, 9, 9, 12] [[31], [30, 1, 29, 2, 28, 3, 27, 4, 26], [21, 8, 22, 7, 23, 6, 24, 5, 25], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_9_9 : Box4 [1, 9, 9] 9 1 := by
 apply pushBox b_1_9_9_9
 apply pushBox b_1_9_9_10
 apply pushBox b_1_9_9_11
 apply pushBox b_1_9_9_12
 exact stopBox
theorem b_1_9_10_10 : Box4 [1, 9, 10, 10] 10 0 := smallProof [1, 9, 10, 10] [[30], [29, 1, 28, 2, 27, 3, 26, 4, 25], [20, 9, 21, 8, 22, 7, 23, 6, 24, 5], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_1_9_10_11 : Box4 [1, 9, 10, 11] 11 0 := smallProof [1, 9, 10, 11] [[31], [30, 1, 29, 2, 28, 3, 27, 4, 26], [21, 9, 22, 8, 23, 7, 24, 6, 25, 5], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_1_9_10_12 : Box4 [1, 9, 10, 12] 12 0 := smallProof [1, 9, 10, 12] [[32], [31, 1, 30, 2, 29, 3, 28, 4, 27], [22, 9, 23, 8, 24, 7, 25, 6, 26, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_9_10 : Box4 [1, 9, 10] 10 1 := by
 apply pushBox b_1_9_10_10
 apply pushBox b_1_9_10_11
 apply pushBox b_1_9_10_12
 exact stopBox
theorem b_1_9_11_11 : Box4 [1, 9, 11, 11] 11 0 := smallProof [1, 9, 11, 11] [[32], [31, 1, 30, 2, 29, 3, 28, 4, 27], [22, 9, 21, 7, 24, 8, 23, 5, 26, 6, 25], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_1_9_11_12 : Box4 [1, 9, 11, 12] 12 0 := smallProof [1, 9, 11, 12] [[33], [32, 1, 31, 2, 30, 3, 29, 4, 28], [23, 9, 22, 7, 25, 8, 24, 5, 27, 6, 26], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_9_11 : Box4 [1, 9, 11] 11 1 := by
 apply pushBox b_1_9_11_11
 apply pushBox b_1_9_11_12
 exact stopBox
theorem b_1_9_12_12 : Box4 [1, 9, 12, 12] 12 0 := smallProof [1, 9, 12, 12] [[34], [33, 1, 32, 2, 31, 3, 30, 4, 29], [24, 10, 23, 8, 25, 9, 27, 7, 26, 5, 28, 6], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_1_9_12 : Box4 [1, 9, 12] 12 1 := by
 apply pushBox b_1_9_12_12
 exact stopBox
theorem b_1_9 : Box4 [1, 9] 9 2 := by
 apply pushBox b_1_9_9
 apply pushBox b_1_9_10
 apply pushBox b_1_9_11
 apply pushBox b_1_9_12
 exact stopBox
theorem b_6_9_9_9 : Box4 [6, 9, 9, 9] 9 0 := smallProof [6, 9, 9, 9] [[33, 1, 32, 2, 31, 3], [27, 7, 26, 5, 28, 6, 30, 4, 29], [9, 25, 8, 23, 10, 24, 12, 22, 11], [18, 16, 17, 14, 19, 15, 21, 13, 20]] (by decide +kernel)
theorem b_6_9_9_10 : Box4 [6, 9, 9, 10] 10 0 := smallProof [6, 9, 9, 10] [[34, 1, 33, 2, 32, 3], [28, 7, 27, 5, 29, 6, 31, 4, 30], [19, 14, 20, 13, 21, 17, 16, 18, 15], [9, 26, 8, 24, 10, 25, 12, 22, 11, 23]] (by decide +kernel)
theorem b_6_9_9_11 : Box4 [6, 9, 9, 11] 11 0 := smallProof [6, 9, 9, 11] [[35, 1, 34, 2, 33, 3], [29, 7, 28, 5, 30, 6, 32, 4, 31], [11, 24, 12, 26, 10, 25, 8, 27, 9], [20, 16, 19, 17, 18, 13, 23, 14, 22, 15, 21]] (by decide +kernel)
theorem b_6_9_9_12 : Box4 [6, 9, 9, 12] 12 0 := smallProof [6, 9, 9, 12] [[36, 2, 31, 6, 32, 1], [35, 3, 30, 7, 29, 8, 28, 4, 34], [33, 5, 24, 11, 25, 10, 26, 9, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_9_9 : Box4 [6, 9, 9] 9 1 := by
 apply pushBox b_6_9_9_9
 apply pushBox b_6_9_9_10
 apply pushBox b_6_9_9_11
 apply pushBox b_6_9_9_12
 exact stopBox
theorem b_6_9_10_10 : Box4 [6, 9, 10, 10] 10 0 := smallProof [6, 9, 10, 10] [[35, 1, 34, 2, 33, 3], [29, 7, 28, 5, 30, 6, 32, 4, 31], [10, 26, 9, 27, 8, 23, 12, 24, 11, 25], [20, 14, 21, 13, 22, 17, 18, 16, 19, 15]] (by decide +kernel)
theorem b_6_9_10_11 : Box4 [6, 9, 10, 11] 11 0 := smallProof [6, 9, 10, 11] [[36, 1, 35, 2, 34, 3], [30, 7, 29, 5, 31, 6, 33, 4, 32], [11, 24, 12, 26, 10, 25, 8, 28, 9, 27], [21, 14, 22, 13, 23, 17, 18, 16, 19, 15, 20]] (by decide +kernel)
theorem b_6_9_10_12 : Box4 [6, 9, 10, 12] 12 0 := smallProof [6, 9, 10, 12] [[37, 1, 36, 2, 35, 3], [31, 7, 30, 5, 32, 6, 34, 4, 33], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29], [22, 14, 23, 13, 24, 17, 19, 18, 21, 15, 20, 16]] (by decide +kernel)
theorem b_6_9_10 : Box4 [6, 9, 10] 10 1 := by
 apply pushBox b_6_9_10_10
 apply pushBox b_6_9_10_11
 apply pushBox b_6_9_10_12
 exact stopBox
theorem b_6_9_11_11 : Box4 [6, 9, 11, 11] 11 0 := smallProof [6, 9, 11, 11] [[37, 1, 36, 2, 35, 3], [31, 7, 30, 5, 32, 6, 34, 4, 33], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_6_9_11_12 : Box4 [6, 9, 11, 12] 12 0 := smallProof [6, 9, 11, 12] [[38, 1, 37, 2, 36, 3], [32, 7, 31, 5, 33, 6, 35, 4, 34], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_6_9_11 : Box4 [6, 9, 11] 11 1 := by
 apply pushBox b_6_9_11_11
 apply pushBox b_6_9_11_12
 exact stopBox
theorem b_6_9_12_12 : Box4 [6, 9, 12, 12] 12 0 := smallProof [6, 9, 12, 12] [[39, 1, 38, 2, 37, 3], [33, 7, 32, 5, 34, 6, 36, 4, 35], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_6_9_12 : Box4 [6, 9, 12] 12 1 := by
 apply pushBox b_6_9_12_12
 exact stopBox
theorem b_6_9 : Box4 [6, 9] 9 2 := by
 apply pushBox b_6_9_9
 apply pushBox b_6_9_10
 apply pushBox b_6_9_11
 apply pushBox b_6_9_12
 exact stopBox
theorem b_5_12_12_12 : Box4 [5, 12, 12, 12] 12 0 := smallProof [5, 12, 12, 12] [[41, 1, 40, 2, 39], [36, 4, 37, 3, 38, 7, 33, 8, 35, 5, 34, 6], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_5_12_12 : Box4 [5, 12, 12] 12 1 := by
 apply pushBox b_5_12_12_12
 exact stopBox
theorem b_5_12 : Box4 [5, 12] 12 2 := by
 apply pushBox b_5_12_12
 exact stopBox
end Spider.Pack
