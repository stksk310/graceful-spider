import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_6_6_6 : Box4 [1, 6, 6, 6] 6 0 := smallProof [1, 6, 6, 6] [[19], [18, 1, 17, 2, 16, 3], [12, 7, 15, 4, 14, 5], [6, 13, 9, 10, 8, 11]] (by decide +kernel)
theorem b_1_6_6_7 : Box4 [1, 6, 6, 7] 7 0 := smallProof [1, 6, 6, 7] [[20], [18, 1, 17, 2, 16, 3], [12, 7, 15, 4, 14, 5], [19, 13, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_1_6_6_8 : Box4 [1, 6, 6, 8] 8 0 := smallProof [1, 6, 6, 8] [[21], [20, 1, 19, 2, 18, 3], [14, 7, 17, 4, 16, 5], [8, 13, 11, 10, 6, 15, 9, 12]] (by decide +kernel)
theorem b_1_6_6_9 : Box4 [1, 6, 6, 9] 9 0 := smallProof [1, 6, 6, 9] [[22], [20, 1, 19, 2, 18, 3], [14, 7, 17, 4, 16, 5], [21, 13, 8, 10, 11, 15, 6, 12, 9]] (by decide +kernel)
theorem b_1_6_6_10 : Box4 [1, 6, 6, 10] 10 0 := smallProof [1, 6, 6, 10] [[23], [22, 1, 21, 2, 20, 3], [16, 7, 19, 4, 18, 5], [10, 13, 15, 8, 12, 11, 17, 6, 14, 9]] (by decide +kernel)
theorem b_1_6_6_11 : Box4 [1, 6, 6, 11] 11 0 := smallProof [1, 6, 6, 11] [[24], [22, 1, 21, 2, 20, 3], [16, 7, 19, 4, 18, 5], [23, 13, 10, 8, 15, 11, 12, 6, 17, 9, 14]] (by decide +kernel)
theorem b_1_6_6_12 : Box4 [1, 6, 6, 12] 12 0 := smallProof [1, 6, 6, 12] [[25], [24, 1, 23, 2, 22, 3], [18, 7, 21, 4, 20, 5], [12, 13, 15, 10, 14, 11, 17, 8, 16, 9, 19, 6]] (by decide +kernel)
theorem b_1_6_6 : Box4 [1, 6, 6] 6 1 := by
 apply pushBox b_1_6_6_6
 apply pushBox b_1_6_6_7
 apply pushBox b_1_6_6_8
 apply pushBox b_1_6_6_9
 apply pushBox b_1_6_6_10
 apply pushBox b_1_6_6_11
 apply pushBox b_1_6_6_12
 exact stopBox
theorem b_1_6_7_7 : Box4 [1, 6, 7, 7] 7 0 := smallProof [1, 6, 7, 7] [[21], [20, 1, 19, 2, 18, 3], [14, 6, 15, 5, 16, 4, 17], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_1_6_7_8 : Box4 [1, 6, 7, 8] 8 0 := smallProof [1, 6, 7, 8] [[22], [21, 1, 20, 2, 19, 3], [15, 6, 16, 5, 17, 4, 18], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_1_6_7_9 : Box4 [1, 6, 7, 9] 9 0 := smallProof [1, 6, 7, 9] [[23], [22, 1, 21, 2, 20, 3], [16, 6, 17, 5, 18, 4, 19], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_6_7_10 : Box4 [1, 6, 7, 10] 10 0 := smallProof [1, 6, 7, 10] [[24], [23, 1, 22, 2, 21, 3], [17, 6, 18, 5, 19, 4, 20], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_6_7_11 : Box4 [1, 6, 7, 11] 11 0 := smallProof [1, 6, 7, 11] [[25], [24, 1, 23, 2, 22, 3], [18, 6, 19, 5, 20, 4, 21], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_6_7_12 : Box4 [1, 6, 7, 12] 12 0 := smallProof [1, 6, 7, 12] [[26], [25, 1, 24, 2, 23, 3], [19, 6, 20, 5, 21, 4, 22], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_6_7 : Box4 [1, 6, 7] 7 1 := by
 apply pushBox b_1_6_7_7
 apply pushBox b_1_6_7_8
 apply pushBox b_1_6_7_9
 apply pushBox b_1_6_7_10
 apply pushBox b_1_6_7_11
 apply pushBox b_1_6_7_12
 exact stopBox
theorem b_1_6_8_8 : Box4 [1, 6, 8, 8] 8 0 := smallProof [1, 6, 8, 8] [[23], [22, 1, 21, 2, 20, 3], [16, 7, 17, 6, 18, 5, 19, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_1_6_8_9 : Box4 [1, 6, 8, 9] 9 0 := smallProof [1, 6, 8, 9] [[24], [23, 1, 22, 2, 21, 3], [17, 7, 18, 6, 19, 5, 20, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_1_6_8_10 : Box4 [1, 6, 8, 10] 10 0 := smallProof [1, 6, 8, 10] [[25], [24, 1, 23, 2, 22, 3], [18, 7, 19, 6, 20, 5, 21, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_6_8_11 : Box4 [1, 6, 8, 11] 11 0 := smallProof [1, 6, 8, 11] [[26], [25, 1, 24, 2, 23, 3], [19, 7, 20, 6, 21, 5, 22, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_6_8_12 : Box4 [1, 6, 8, 12] 12 0 := smallProof [1, 6, 8, 12] [[27], [26, 1, 25, 2, 24, 3], [20, 7, 21, 6, 22, 5, 23, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_6_8 : Box4 [1, 6, 8] 8 1 := by
 apply pushBox b_1_6_8_8
 apply pushBox b_1_6_8_9
 apply pushBox b_1_6_8_10
 apply pushBox b_1_6_8_11
 apply pushBox b_1_6_8_12
 exact stopBox
theorem b_1_6_9_9 : Box4 [1, 6, 9, 9] 9 0 := smallProof [1, 6, 9, 9] [[25], [24, 1, 23, 2, 22, 3], [18, 7, 17, 5, 19, 6, 21, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_1_6_9_10 : Box4 [1, 6, 9, 10] 10 0 := smallProof [1, 6, 9, 10] [[26], [25, 1, 24, 2, 23, 3], [19, 7, 18, 5, 20, 6, 22, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_6_9_11 : Box4 [1, 6, 9, 11] 11 0 := smallProof [1, 6, 9, 11] [[27], [26, 1, 25, 2, 24, 3], [20, 7, 19, 5, 21, 6, 23, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_6_9_12 : Box4 [1, 6, 9, 12] 12 0 := smallProof [1, 6, 9, 12] [[28], [27, 1, 26, 2, 25, 3], [21, 7, 20, 5, 22, 6, 24, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_6_9 : Box4 [1, 6, 9] 9 1 := by
 apply pushBox b_1_6_9_9
 apply pushBox b_1_6_9_10
 apply pushBox b_1_6_9_11
 apply pushBox b_1_6_9_12
 exact stopBox
theorem b_1_6_10_10 : Box4 [1, 6, 10, 10] 10 0 := smallProof [1, 6, 10, 10] [[27], [26, 1, 25, 2, 24, 3], [20, 8, 19, 6, 21, 7, 23, 4, 22, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_1_6_10_11 : Box4 [1, 6, 10, 11] 11 0 := smallProof [1, 6, 10, 11] [[28], [27, 1, 26, 2, 25, 3], [21, 8, 20, 6, 22, 7, 24, 4, 23, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_6_10_12 : Box4 [1, 6, 10, 12] 12 0 := smallProof [1, 6, 10, 12] [[29], [28, 1, 27, 2, 26, 3], [22, 8, 21, 6, 23, 7, 25, 4, 24, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_6_10 : Box4 [1, 6, 10] 10 1 := by
 apply pushBox b_1_6_10_10
 apply pushBox b_1_6_10_11
 apply pushBox b_1_6_10_12
 exact stopBox
theorem b_1_6_11_11 : Box4 [1, 6, 11, 11] 11 0 := smallProof [1, 6, 11, 11] [[29], [28, 1, 27, 2, 26, 3], [22, 7, 21, 8, 20, 4, 25, 5, 24, 6, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_1_6_11_12 : Box4 [1, 6, 11, 12] 12 0 := smallProof [1, 6, 11, 12] [[30], [29, 1, 28, 2, 27, 3], [23, 7, 22, 8, 21, 4, 26, 5, 25, 6, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_6_11 : Box4 [1, 6, 11] 11 1 := by
 apply pushBox b_1_6_11_11
 apply pushBox b_1_6_11_12
 exact stopBox
theorem b_1_6_12_12 : Box4 [1, 6, 12, 12] 12 0 := smallProof [1, 6, 12, 12] [[31], [30, 1, 29, 2, 28, 3], [24, 8, 23, 9, 22, 5, 27, 4, 25, 7, 26, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_1_6_12 : Box4 [1, 6, 12] 12 1 := by
 apply pushBox b_1_6_12_12
 exact stopBox
theorem b_1_6 : Box4 [1, 6] 6 2 := by
 apply pushBox b_1_6_6
 apply pushBox b_1_6_7
 apply pushBox b_1_6_8
 apply pushBox b_1_6_9
 apply pushBox b_1_6_10
 apply pushBox b_1_6_11
 apply pushBox b_1_6_12
 exact stopBox
theorem b_6_6_6_6 : Box4 [6, 6, 6, 6] 6 0 := smallProof [6, 6, 6, 6] [[6, 19, 5, 20, 4, 21], [12, 13, 11, 14, 10, 15], [18, 7, 17, 8, 16, 9], [24, 1, 23, 2, 22, 3]] (by decide +kernel)
theorem b_6_6_6_7 : Box4 [6, 6, 6, 7] 7 0 := smallProof [6, 6, 6, 7] [[22, 5, 21, 6, 20, 2], [25, 1, 24, 3, 23, 4], [7, 19, 8, 18, 9, 17], [13, 14, 12, 15, 11, 16, 10]] (by decide +kernel)
theorem b_6_6_6_8 : Box4 [6, 6, 6, 8] 8 0 := smallProof [6, 6, 6, 8] [[23, 5, 22, 6, 21, 2], [26, 1, 25, 3, 24, 4], [8, 20, 7, 18, 9, 19], [14, 13, 15, 12, 16, 11, 17, 10]] (by decide +kernel)
theorem b_6_6_6_9 : Box4 [6, 6, 6, 9] 9 0 := smallProof [6, 6, 6, 9] [[24, 5, 23, 6, 22, 2], [27, 1, 26, 3, 25, 4], [9, 19, 8, 20, 7, 21], [15, 13, 14, 11, 16, 12, 18, 10, 17]] (by decide +kernel)
theorem b_6_6_6_10 : Box4 [6, 6, 6, 10] 10 0 := smallProof [6, 6, 6, 10] [[23, 7, 21, 6, 24, 4], [25, 8, 20, 9, 22, 3], [28, 1, 27, 5, 26, 2], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_6_6_6_11 : Box4 [6, 6, 6, 11] 11 0 := smallProof [6, 6, 6, 11] [[24, 7, 22, 6, 25, 4], [26, 8, 21, 9, 23, 3], [29, 1, 28, 5, 27, 2], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_6_6_6_12 : Box4 [6, 6, 6, 12] 12 0 := smallProof [6, 6, 6, 12] [[25, 7, 23, 6, 26, 4], [27, 8, 22, 9, 24, 3], [30, 1, 29, 5, 28, 2], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_6_6_6 : Box4 [6, 6, 6] 6 1 := by
 apply pushBox b_6_6_6_6
 apply pushBox b_6_6_6_7
 apply pushBox b_6_6_6_8
 apply pushBox b_6_6_6_9
 apply pushBox b_6_6_6_10
 apply pushBox b_6_6_6_11
 apply pushBox b_6_6_6_12
 exact stopBox
theorem b_6_6_7_7 : Box4 [6, 6, 7, 7] 7 0 := smallProof [6, 6, 7, 7] [[23, 5, 22, 6, 21, 2], [26, 1, 25, 3, 24, 4], [7, 20, 8, 19, 9, 18, 10], [14, 15, 13, 16, 12, 17, 11]] (by decide +kernel)
theorem b_6_6_7_8 : Box4 [6, 6, 7, 8] 8 0 := smallProof [6, 6, 7, 8] [[24, 5, 23, 6, 22, 2], [27, 1, 26, 3, 25, 4], [8, 21, 7, 19, 10, 20, 9], [15, 14, 16, 13, 17, 12, 18, 11]] (by decide +kernel)
theorem b_6_6_7_9 : Box4 [6, 6, 7, 9] 9 0 := smallProof [6, 6, 7, 9] [[25, 5, 24, 6, 23, 2], [28, 1, 27, 3, 26, 4], [9, 20, 10, 22, 7, 21, 8], [16, 14, 15, 12, 17, 13, 19, 11, 18]] (by decide +kernel)
theorem b_6_6_7_10 : Box4 [6, 6, 7, 10] 10 0 := smallProof [6, 6, 7, 10] [[29, 4, 24, 8, 22, 3], [28, 1, 27, 5, 26, 2], [23, 6, 21, 9, 20, 7, 25], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_6_6_7_11 : Box4 [6, 6, 7, 11] 11 0 := smallProof [6, 6, 7, 11] [[30, 4, 25, 8, 23, 3], [29, 1, 28, 5, 27, 2], [24, 6, 22, 9, 21, 7, 26], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_6_6_7_12 : Box4 [6, 6, 7, 12] 12 0 := smallProof [6, 6, 7, 12] [[31, 4, 26, 8, 24, 3], [30, 1, 29, 5, 28, 2], [25, 6, 23, 9, 22, 7, 27], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_6_6_7 : Box4 [6, 6, 7] 7 1 := by
 apply pushBox b_6_6_7_7
 apply pushBox b_6_6_7_8
 apply pushBox b_6_6_7_9
 apply pushBox b_6_6_7_10
 apply pushBox b_6_6_7_11
 apply pushBox b_6_6_7_12
 exact stopBox
theorem b_6_6_8_8 : Box4 [6, 6, 8, 8] 8 0 := smallProof [6, 6, 8, 8] [[25, 5, 24, 6, 23, 2], [28, 1, 27, 3, 26, 4], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12]] (by decide +kernel)
theorem b_6_6_8_9 : Box4 [6, 6, 8, 9] 9 0 := smallProof [6, 6, 8, 9] [[26, 5, 25, 6, 24, 2], [29, 1, 28, 3, 27, 4], [9, 21, 10, 20, 7, 23, 8, 22], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_6_6_8_10 : Box4 [6, 6, 8, 10] 10 0 := smallProof [6, 6, 8, 10] [[27, 5, 26, 6, 25, 2], [30, 1, 29, 3, 28, 4], [10, 21, 9, 22, 8, 23, 7, 24], [18, 12, 19, 11, 20, 15, 16, 14, 17, 13]] (by decide +kernel)
theorem b_6_6_8_11 : Box4 [6, 6, 8, 11] 11 0 := smallProof [6, 6, 8, 11] [[29, 5, 23, 8, 27, 2], [31, 3, 26, 6, 28, 1], [30, 4, 25, 9, 22, 10, 24, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_6_6_8_12 : Box4 [6, 6, 8, 12] 12 0 := smallProof [6, 6, 8, 12] [[30, 5, 24, 8, 28, 2], [32, 3, 27, 6, 29, 1], [31, 4, 26, 9, 23, 10, 25, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_6_6_8 : Box4 [6, 6, 8] 8 1 := by
 apply pushBox b_6_6_8_8
 apply pushBox b_6_6_8_9
 apply pushBox b_6_6_8_10
 apply pushBox b_6_6_8_11
 apply pushBox b_6_6_8_12
 exact stopBox
theorem b_6_6_9_9 : Box4 [6, 6, 9, 9] 9 0 := smallProof [6, 6, 9, 9] [[30, 1, 29, 2, 28, 3], [9, 22, 8, 20, 10, 21], [24, 7, 23, 5, 25, 6, 27, 4, 26], [15, 16, 14, 17, 13, 18, 12, 19, 11]] (by decide +kernel)
theorem b_6_6_9_10 : Box4 [6, 6, 9, 10] 10 0 := smallProof [6, 6, 9, 10] [[28, 5, 27, 6, 26, 2], [31, 1, 30, 3, 29, 4], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_6_6_9_11 : Box4 [6, 6, 9, 11] 11 0 := smallProof [6, 6, 9, 11] [[30, 5, 24, 6, 29, 1], [32, 3, 27, 7, 28, 2], [31, 4, 26, 10, 22, 9, 23, 8, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_6_6_9_12 : Box4 [6, 6, 9, 12] 12 0 := smallProof [6, 6, 9, 12] [[31, 5, 25, 6, 30, 1], [33, 3, 28, 7, 29, 2], [32, 4, 27, 10, 23, 9, 24, 8, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_6_6_9 : Box4 [6, 6, 9] 9 1 := by
 apply pushBox b_6_6_9_9
 apply pushBox b_6_6_9_10
 apply pushBox b_6_6_9_11
 apply pushBox b_6_6_9_12
 exact stopBox
theorem b_6_6_10_10 : Box4 [6, 6, 10, 10] 10 0 := smallProof [6, 6, 10, 10] [[29, 5, 28, 6, 27, 2], [32, 1, 31, 3, 30, 4], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_6_6_10_11 : Box4 [6, 6, 10, 11] 11 0 := smallProof [6, 6, 10, 11] [[30, 5, 29, 6, 28, 2], [33, 1, 32, 3, 31, 4], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_6_6_10_12 : Box4 [6, 6, 10, 12] 12 0 := smallProof [6, 6, 10, 12] [[32, 5, 26, 6, 31, 1], [34, 3, 29, 7, 30, 2], [33, 4, 28, 9, 27, 10, 25, 11, 24, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_6_10 : Box4 [6, 6, 10] 10 1 := by
 apply pushBox b_6_6_10_10
 apply pushBox b_6_6_10_11
 apply pushBox b_6_6_10_12
 exact stopBox
theorem b_6_6_11_11 : Box4 [6, 6, 11, 11] 11 0 := smallProof [6, 6, 11, 11] [[31, 5, 30, 6, 29, 2], [34, 1, 33, 3, 32, 4], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_6_6_11_12 : Box4 [6, 6, 11, 12] 12 0 := smallProof [6, 6, 11, 12] [[35, 3, 33, 4, 29, 5], [27, 8, 28, 7, 30, 2], [34, 1, 32, 6, 24, 11, 25, 10, 26, 9, 31], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_6_6_11 : Box4 [6, 6, 11] 11 1 := by
 apply pushBox b_6_6_11_11
 apply pushBox b_6_6_11_12
 exact stopBox
theorem b_6_6_12_12 : Box4 [6, 6, 12, 12] 12 0 := smallProof [6, 6, 12, 12] [[33, 5, 32, 6, 31, 2], [36, 1, 35, 3, 34, 4], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_6_6_12 : Box4 [6, 6, 12] 12 1 := by
 apply pushBox b_6_6_12_12
 exact stopBox
theorem b_6_6 : Box4 [6, 6] 6 2 := by
 apply pushBox b_6_6_6
 apply pushBox b_6_6_7
 apply pushBox b_6_6_8
 apply pushBox b_6_6_9
 apply pushBox b_6_6_10
 apply pushBox b_6_6_11
 apply pushBox b_6_6_12
 exact stopBox
theorem b_4_11_11_11 : Box4 [4, 11, 11, 11] 11 0 := smallProof [4, 11, 11, 11] [[37, 1, 36, 2], [33, 4, 34, 3, 35, 7, 30, 6, 31, 5, 32], [11, 26, 12, 25, 13, 29, 8, 28, 9, 27, 10], [22, 15, 23, 14, 24, 18, 19, 17, 20, 16, 21]] (by decide +kernel)
theorem b_4_11_11_12 : Box4 [4, 11, 11, 12] 12 0 := smallProof [4, 11, 11, 12] [[38, 1, 37, 2], [34, 4, 35, 3, 36, 7, 31, 6, 32, 5, 33], [12, 26, 13, 28, 10, 27, 11, 30, 8, 29, 9], [23, 15, 24, 14, 25, 18, 20, 19, 22, 16, 21, 17]] (by decide +kernel)
theorem b_4_11_11 : Box4 [4, 11, 11] 11 1 := by
 apply pushBox b_4_11_11_11
 apply pushBox b_4_11_11_12
 exact stopBox
theorem b_4_11_12_12 : Box4 [4, 11, 12, 12] 12 0 := smallProof [4, 11, 12, 12] [[39, 1, 38, 2], [35, 4, 36, 3, 37, 7, 32, 6, 33, 5, 34], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_4_11_12 : Box4 [4, 11, 12] 12 1 := by
 apply pushBox b_4_11_12_12
 exact stopBox
theorem b_4_11 : Box4 [4, 11] 11 2 := by
 apply pushBox b_4_11_11
 apply pushBox b_4_11_12
 exact stopBox
theorem b_6_12_12_12 : Box4 [6, 12, 12, 12] 12 0 := smallProof [6, 12, 12, 12] [[42, 1, 41, 2, 40, 3], [36, 8, 35, 9, 34, 5, 39, 4, 37, 7, 38, 6], [12, 32, 11, 33, 10, 29, 15, 28, 13, 31, 14, 30], [24, 20, 23, 21, 22, 17, 27, 16, 25, 19, 26, 18]] (by decide +kernel)
theorem b_6_12_12 : Box4 [6, 12, 12] 12 1 := by
 apply pushBox b_6_12_12_12
 exact stopBox
theorem b_6_12 : Box4 [6, 12] 12 2 := by
 apply pushBox b_6_12_12
 exact stopBox
end Spider.Pack
