import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_3_6_6_6 : Box4 [3, 6, 6, 6] 6 0 := smallProof [3, 6, 6, 6] [[21, 1, 20], [18, 2, 19, 4, 17, 3], [6, 16, 5, 14, 7, 15], [12, 8, 13, 10, 11, 9]] (by decide +kernel)
theorem b_3_6_6_7 : Box4 [3, 6, 6, 7] 7 0 := smallProof [3, 6, 6, 7] [[22, 1, 21], [19, 2, 20, 4, 18, 3], [7, 15, 6, 16, 5, 17], [13, 8, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_6_6_8 : Box4 [3, 6, 6, 8] 8 0 := smallProof [3, 6, 6, 8] [[22, 1, 21], [19, 6, 18, 4, 20, 3], [23, 5, 16, 7, 17, 2], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_3_6_6_9 : Box4 [3, 6, 6, 9] 9 0 := smallProof [3, 6, 6, 9] [[23, 1, 22], [20, 6, 19, 4, 21, 3], [24, 5, 17, 7, 18, 2], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_6_6_10 : Box4 [3, 6, 6, 10] 10 0 := smallProof [3, 6, 6, 10] [[24, 1, 23], [21, 6, 20, 4, 22, 3], [25, 5, 18, 7, 19, 2], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_6_6_11 : Box4 [3, 6, 6, 11] 11 0 := smallProof [3, 6, 6, 11] [[25, 1, 24], [22, 6, 21, 4, 23, 3], [26, 5, 19, 7, 20, 2], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_6_6_12 : Box4 [3, 6, 6, 12] 12 0 := smallProof [3, 6, 6, 12] [[26, 1, 25], [23, 6, 22, 4, 24, 3], [27, 5, 20, 7, 21, 2], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_6_6 : Box4 [3, 6, 6] 6 1 := by
 apply pushBox b_3_6_6_6
 apply pushBox b_3_6_6_7
 apply pushBox b_3_6_6_8
 apply pushBox b_3_6_6_9
 apply pushBox b_3_6_6_10
 apply pushBox b_3_6_6_11
 apply pushBox b_3_6_6_12
 exact stopBox
theorem b_3_6_7_7 : Box4 [3, 6, 7, 7] 7 0 := smallProof [3, 6, 7, 7] [[23, 1, 22], [20, 2, 21, 4, 19, 3], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_6_7_8 : Box4 [3, 6, 7, 8] 8 0 := smallProof [3, 6, 7, 8] [[23, 3, 22], [24, 2, 20, 6, 18, 1], [21, 5, 16, 7, 17, 4, 19], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_3_6_7_9 : Box4 [3, 6, 7, 9] 9 0 := smallProof [3, 6, 7, 9] [[24, 3, 23], [25, 2, 21, 6, 19, 1], [22, 5, 17, 7, 18, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_6_7_10 : Box4 [3, 6, 7, 10] 10 0 := smallProof [3, 6, 7, 10] [[25, 3, 24], [26, 2, 22, 6, 20, 1], [23, 5, 18, 7, 19, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_6_7_11 : Box4 [3, 6, 7, 11] 11 0 := smallProof [3, 6, 7, 11] [[26, 3, 25], [27, 2, 23, 6, 21, 1], [24, 5, 19, 7, 20, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_6_7_12 : Box4 [3, 6, 7, 12] 12 0 := smallProof [3, 6, 7, 12] [[27, 3, 26], [28, 2, 24, 6, 22, 1], [25, 5, 20, 7, 21, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_6_7 : Box4 [3, 6, 7] 7 1 := by
 apply pushBox b_3_6_7_7
 apply pushBox b_3_6_7_8
 apply pushBox b_3_6_7_9
 apply pushBox b_3_6_7_10
 apply pushBox b_3_6_7_11
 apply pushBox b_3_6_7_12
 exact stopBox
theorem b_3_6_8_8 : Box4 [3, 6, 8, 8] 8 0 := smallProof [3, 6, 8, 8] [[25, 1, 24], [22, 2, 23, 4, 21, 3], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_3_6_8_9 : Box4 [3, 6, 8, 9] 9 0 := smallProof [3, 6, 8, 9] [[26, 2, 24], [23, 6, 22, 3, 21, 1], [25, 4, 18, 8, 19, 7, 20, 5], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_3_6_8_10 : Box4 [3, 6, 8, 10] 10 0 := smallProof [3, 6, 8, 10] [[27, 2, 25], [24, 6, 23, 3, 22, 1], [26, 4, 19, 8, 20, 7, 21, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_6_8_11 : Box4 [3, 6, 8, 11] 11 0 := smallProof [3, 6, 8, 11] [[28, 2, 26], [25, 6, 24, 3, 23, 1], [27, 4, 20, 8, 21, 7, 22, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_6_8_12 : Box4 [3, 6, 8, 12] 12 0 := smallProof [3, 6, 8, 12] [[29, 2, 27], [26, 6, 25, 3, 24, 1], [28, 4, 21, 8, 22, 7, 23, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_6_8 : Box4 [3, 6, 8] 8 1 := by
 apply pushBox b_3_6_8_8
 apply pushBox b_3_6_8_9
 apply pushBox b_3_6_8_10
 apply pushBox b_3_6_8_11
 apply pushBox b_3_6_8_12
 exact stopBox
theorem b_3_6_9_9 : Box4 [3, 6, 9, 9] 9 0 := smallProof [3, 6, 9, 9] [[27, 2, 25], [24, 6, 23, 3, 22, 1], [26, 4, 20, 5, 19, 7, 18, 8, 21], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_3_6_9_10 : Box4 [3, 6, 9, 10] 10 0 := smallProof [3, 6, 9, 10] [[28, 2, 26], [25, 6, 24, 3, 23, 1], [27, 4, 21, 5, 20, 7, 19, 8, 22], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_6_9_11 : Box4 [3, 6, 9, 11] 11 0 := smallProof [3, 6, 9, 11] [[29, 2, 27], [26, 6, 25, 3, 24, 1], [28, 4, 22, 5, 21, 7, 20, 8, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_6_9_12 : Box4 [3, 6, 9, 12] 12 0 := smallProof [3, 6, 9, 12] [[30, 2, 28], [27, 6, 26, 3, 25, 1], [29, 4, 23, 5, 22, 7, 21, 8, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_6_9 : Box4 [3, 6, 9] 9 1 := by
 apply pushBox b_3_6_9_9
 apply pushBox b_3_6_9_10
 apply pushBox b_3_6_9_11
 apply pushBox b_3_6_9_12
 exact stopBox
theorem b_3_6_10_10 : Box4 [3, 6, 10, 10] 10 0 := smallProof [3, 6, 10, 10] [[27, 2, 26], [29, 3, 25, 4, 24, 1], [28, 9, 20, 8, 21, 7, 22, 6, 23, 5], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_3_6_10_11 : Box4 [3, 6, 10, 11] 11 0 := smallProof [3, 6, 10, 11] [[28, 2, 27], [30, 3, 26, 4, 25, 1], [29, 9, 21, 8, 22, 7, 23, 6, 24, 5], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_6_10_12 : Box4 [3, 6, 10, 12] 12 0 := smallProof [3, 6, 10, 12] [[29, 2, 28], [31, 3, 27, 4, 26, 1], [30, 9, 22, 8, 23, 7, 24, 6, 25, 5], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_6_10 : Box4 [3, 6, 10] 10 1 := by
 apply pushBox b_3_6_10_10
 apply pushBox b_3_6_10_11
 apply pushBox b_3_6_10_12
 exact stopBox
theorem b_3_6_11_11 : Box4 [3, 6, 11, 11] 11 0 := smallProof [3, 6, 11, 11] [[29, 2, 30], [26, 5, 27, 4, 28, 3], [31, 1, 21, 9, 22, 8, 23, 7, 24, 6, 25], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_6_11_12 : Box4 [3, 6, 11, 12] 12 0 := smallProof [3, 6, 11, 12] [[30, 2, 31], [27, 5, 28, 4, 29, 3], [32, 1, 22, 9, 23, 8, 24, 7, 25, 6, 26], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_6_11 : Box4 [3, 6, 11] 11 1 := by
 apply pushBox b_3_6_11_11
 apply pushBox b_3_6_11_12
 exact stopBox
theorem b_3_6_12_12 : Box4 [3, 6, 12, 12] 12 0 := smallProof [3, 6, 12, 12] [[31, 2, 32], [28, 5, 29, 4, 30, 3], [33, 1, 23, 10, 24, 9, 25, 8, 26, 7, 27, 6], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_6_12 : Box4 [3, 6, 12] 12 1 := by
 apply pushBox b_3_6_12_12
 exact stopBox
theorem b_3_6 : Box4 [3, 6] 6 2 := by
 apply pushBox b_3_6_6
 apply pushBox b_3_6_7
 apply pushBox b_3_6_8
 apply pushBox b_3_6_9
 apply pushBox b_3_6_10
 apply pushBox b_3_6_11
 apply pushBox b_3_6_12
 exact stopBox
theorem b_6_7_7_7 : Box4 [6, 7, 7, 7] 7 0 := smallProof [6, 7, 7, 7] [[27, 1, 26, 2, 25, 3], [21, 6, 22, 5, 23, 4, 24], [7, 20, 8, 19, 9, 18, 10], [14, 15, 13, 16, 12, 17, 11]] (by decide +kernel)
theorem b_6_7_7_8 : Box4 [6, 7, 7, 8] 8 0 := smallProof [6, 7, 7, 8] [[28, 1, 27, 2, 26, 3], [22, 6, 23, 5, 24, 4, 25], [8, 21, 7, 19, 10, 20, 9], [15, 14, 16, 13, 17, 12, 18, 11]] (by decide +kernel)
theorem b_6_7_7_9 : Box4 [6, 7, 7, 9] 9 0 := smallProof [6, 7, 7, 9] [[29, 1, 28, 2, 27, 3], [23, 6, 24, 5, 25, 4, 26], [9, 20, 10, 22, 7, 21, 8], [16, 14, 15, 12, 17, 13, 19, 11, 18]] (by decide +kernel)
theorem b_6_7_7_10 : Box4 [6, 7, 7, 10] 10 0 := smallProof [6, 7, 7, 10] [[30, 2, 25, 6, 26, 1], [29, 3, 24, 7, 22, 4, 28], [27, 5, 21, 8, 20, 9, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_6_7_7_11 : Box4 [6, 7, 7, 11] 11 0 := smallProof [6, 7, 7, 11] [[31, 2, 26, 6, 27, 1], [30, 3, 25, 7, 23, 4, 29], [28, 5, 22, 8, 21, 9, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_6_7_7_12 : Box4 [6, 7, 7, 12] 12 0 := smallProof [6, 7, 7, 12] [[32, 2, 27, 6, 28, 1], [31, 3, 26, 7, 24, 4, 30], [29, 5, 23, 8, 22, 9, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_6_7_7 : Box4 [6, 7, 7] 7 1 := by
 apply pushBox b_6_7_7_7
 apply pushBox b_6_7_7_8
 apply pushBox b_6_7_7_9
 apply pushBox b_6_7_7_10
 apply pushBox b_6_7_7_11
 apply pushBox b_6_7_7_12
 exact stopBox
theorem b_6_7_8_8 : Box4 [6, 7, 8, 8] 8 0 := smallProof [6, 7, 8, 8] [[29, 1, 28, 2, 27, 3], [23, 6, 24, 5, 25, 4, 26], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12]] (by decide +kernel)
theorem b_6_7_8_9 : Box4 [6, 7, 8, 9] 9 0 := smallProof [6, 7, 8, 9] [[30, 1, 29, 2, 28, 3], [24, 6, 25, 5, 26, 4, 27], [9, 21, 10, 20, 7, 23, 8, 22], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_6_7_8_10 : Box4 [6, 7, 8, 10] 10 0 := smallProof [6, 7, 8, 10] [[31, 1, 30, 2, 29, 3], [25, 6, 26, 5, 27, 4, 28], [10, 21, 9, 22, 8, 23, 7, 24], [18, 12, 19, 11, 20, 15, 16, 14, 17, 13]] (by decide +kernel)
theorem b_6_7_8_11 : Box4 [6, 7, 8, 11] 11 0 := smallProof [6, 7, 8, 11] [[32, 2, 27, 6, 28, 1], [31, 3, 26, 8, 23, 4, 30], [29, 5, 25, 9, 22, 10, 24, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_6_7_8_12 : Box4 [6, 7, 8, 12] 12 0 := smallProof [6, 7, 8, 12] [[33, 2, 28, 6, 29, 1], [32, 3, 27, 8, 24, 4, 31], [30, 5, 26, 9, 23, 10, 25, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_6_7_8 : Box4 [6, 7, 8] 8 1 := by
 apply pushBox b_6_7_8_8
 apply pushBox b_6_7_8_9
 apply pushBox b_6_7_8_10
 apply pushBox b_6_7_8_11
 apply pushBox b_6_7_8_12
 exact stopBox
theorem b_6_7_9_9 : Box4 [6, 7, 9, 9] 9 0 := smallProof [6, 7, 9, 9] [[31, 1, 30, 2, 29, 3], [9, 23, 8, 21, 11, 22, 10], [25, 7, 24, 5, 26, 6, 28, 4, 27], [16, 17, 15, 18, 14, 19, 13, 20, 12]] (by decide +kernel)
theorem b_6_7_9_10 : Box4 [6, 7, 9, 10] 10 0 := smallProof [6, 7, 9, 10] [[32, 1, 31, 2, 30, 3], [26, 6, 27, 5, 28, 4, 29], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_6_7_9_11 : Box4 [6, 7, 9, 11] 11 0 := smallProof [6, 7, 9, 11] [[32, 3, 27, 6, 29, 1], [30, 5, 23, 9, 22, 10, 25], [33, 2, 28, 8, 24, 7, 26, 4, 31], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_6_7_9_12 : Box4 [6, 7, 9, 12] 12 0 := smallProof [6, 7, 9, 12] [[33, 3, 28, 6, 30, 1], [31, 5, 24, 9, 23, 10, 26], [34, 2, 29, 8, 25, 7, 27, 4, 32], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_6_7_9 : Box4 [6, 7, 9] 9 1 := by
 apply pushBox b_6_7_9_9
 apply pushBox b_6_7_9_10
 apply pushBox b_6_7_9_11
 apply pushBox b_6_7_9_12
 exact stopBox
theorem b_6_7_10_10 : Box4 [6, 7, 10, 10] 10 0 := smallProof [6, 7, 10, 10] [[33, 1, 32, 2, 31, 3], [27, 6, 28, 5, 29, 4, 30], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_6_7_10_11 : Box4 [6, 7, 10, 11] 11 0 := smallProof [6, 7, 10, 11] [[34, 1, 33, 2, 32, 3], [28, 6, 29, 5, 30, 4, 31], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_6_7_10_12 : Box4 [6, 7, 10, 12] 12 0 := smallProof [6, 7, 10, 12] [[35, 1, 31, 4, 29, 3], [33, 2, 30, 6, 28, 5, 34], [32, 11, 24, 10, 25, 9, 26, 8, 27, 7], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_7_10 : Box4 [6, 7, 10] 10 1 := by
 apply pushBox b_6_7_10_10
 apply pushBox b_6_7_10_11
 apply pushBox b_6_7_10_12
 exact stopBox
theorem b_6_7_11_11 : Box4 [6, 7, 11, 11] 11 0 := smallProof [6, 7, 11, 11] [[35, 1, 34, 2, 33, 3], [29, 6, 30, 5, 31, 4, 32], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_6_7_11_12 : Box4 [6, 7, 11, 12] 12 0 := smallProof [6, 7, 11, 12] [[36, 1, 31, 6, 27, 8], [34, 3, 29, 7, 30, 2, 35], [32, 5, 25, 9, 26, 11, 24, 10, 28, 4, 33], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_7_11 : Box4 [6, 7, 11] 11 1 := by
 apply pushBox b_6_7_11_11
 apply pushBox b_6_7_11_12
 exact stopBox
theorem b_6_7_12_12 : Box4 [6, 7, 12, 12] 12 0 := smallProof [6, 7, 12, 12] [[37, 1, 36, 2, 35, 3], [31, 6, 32, 5, 33, 4, 34], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_6_7_12 : Box4 [6, 7, 12] 12 1 := by
 apply pushBox b_6_7_12_12
 exact stopBox
theorem b_6_7 : Box4 [6, 7] 7 2 := by
 apply pushBox b_6_7_7
 apply pushBox b_6_7_8
 apply pushBox b_6_7_9
 apply pushBox b_6_7_10
 apply pushBox b_6_7_11
 apply pushBox b_6_7_12
 exact stopBox
theorem b_2_11_11_11 : Box4 [2, 11, 11, 11] 11 0 := smallProof [2, 11, 11, 11] [[35, 1], [33, 2, 34, 4, 31, 3, 32, 6, 29, 5, 30], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_2_11_11_12 : Box4 [2, 11, 11, 12] 12 0 := smallProof [2, 11, 11, 12] [[35, 1], [36, 3, 33, 2, 28, 7, 29, 6, 30, 5, 34], [32, 4, 31, 11, 24, 10, 25, 9, 26, 8, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_2_11_11 : Box4 [2, 11, 11] 11 1 := by
 apply pushBox b_2_11_11_11
 apply pushBox b_2_11_11_12
 exact stopBox
theorem b_2_11_12_12 : Box4 [2, 11, 12, 12] 12 0 := smallProof [2, 11, 12, 12] [[37, 1], [35, 2, 36, 4, 33, 3, 34, 6, 31, 5, 32], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_2_11_12 : Box4 [2, 11, 12] 12 1 := by
 apply pushBox b_2_11_12_12
 exact stopBox
theorem b_2_11 : Box4 [2, 11] 11 2 := by
 apply pushBox b_2_11_11
 apply pushBox b_2_11_12
 exact stopBox
theorem b_1_12_12_12 : Box4 [1, 12, 12, 12] 12 0 := smallProof [1, 12, 12, 12] [[37], [36, 1, 35, 2, 34, 3, 33, 4, 32, 5, 31, 6], [24, 13, 23, 14, 30, 7, 29, 8, 28, 9, 27, 10], [12, 25, 11, 26, 18, 19, 17, 20, 16, 21, 15, 22]] (by decide +kernel)
theorem b_1_12_12 : Box4 [1, 12, 12] 12 1 := by
 apply pushBox b_1_12_12_12
 exact stopBox
theorem b_1_12 : Box4 [1, 12] 12 2 := by
 apply pushBox b_1_12_12
 exact stopBox
theorem b_7_12_12_12 : Box4 [7, 12, 12, 12] 12 0 := smallProof [7, 12, 12, 12] [[43, 1, 42, 2, 41, 3, 40], [36, 8, 35, 9, 34, 5, 39, 4, 37, 7, 38, 6], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_7_12_12 : Box4 [7, 12, 12] 12 1 := by
 apply pushBox b_7_12_12_12
 exact stopBox
theorem b_7_12 : Box4 [7, 12] 12 2 := by
 apply pushBox b_7_12_12
 exact stopBox
end Spider.Pack
