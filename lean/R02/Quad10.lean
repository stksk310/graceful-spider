import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_1_5_5_5 : Box4 [1, 5, 5, 5] 5 0 := smallProof [1, 5, 5, 5] [[16], [15, 1, 14, 2, 13], [10, 4, 11, 3, 12], [5, 9, 6, 8, 7]] (by decide +kernel)
theorem b_1_5_5_6 : Box4 [1, 5, 5, 6] 6 0 := smallProof [1, 5, 5, 6] [[17], [16, 1, 15, 2, 14], [11, 4, 12, 3, 13], [6, 10, 5, 8, 7, 9]] (by decide +kernel)
theorem b_1_5_5_7 : Box4 [1, 5, 5, 7] 7 0 := smallProof [1, 5, 5, 7] [[18], [17, 1, 16, 2, 15], [12, 4, 13, 3, 14], [7, 9, 8, 11, 5, 10, 6]] (by decide +kernel)
theorem b_1_5_5_8 : Box4 [1, 5, 5, 8] 8 0 := smallProof [1, 5, 5, 8] [[19], [18, 1, 17, 2, 16], [13, 4, 14, 3, 15], [8, 9, 7, 10, 6, 11, 5, 12]] (by decide +kernel)
theorem b_1_5_5_9 : Box4 [1, 5, 5, 9] 9 0 := smallProof [1, 5, 5, 9] [[20], [19, 1, 18, 2, 17], [14, 4, 15, 3, 16], [9, 8, 10, 7, 11, 6, 12, 5, 13]] (by decide +kernel)
theorem b_1_5_5_10 : Box4 [1, 5, 5, 10] 10 0 := smallProof [1, 5, 5, 10] [[21], [20, 1, 19, 2, 18], [15, 4, 16, 3, 17], [10, 9, 11, 8, 12, 7, 13, 6, 14, 5]] (by decide +kernel)
theorem b_1_5_5_11 : Box4 [1, 5, 5, 11] 11 0 := smallProof [1, 5, 5, 11] [[22], [21, 1, 20, 2, 19], [16, 4, 17, 3, 18], [11, 9, 10, 7, 13, 8, 12, 5, 15, 6, 14]] (by decide +kernel)
theorem b_1_5_5_12 : Box4 [1, 5, 5, 12] 12 0 := smallProof [1, 5, 5, 12] [[23], [22, 1, 21, 2, 20], [17, 4, 18, 3, 19], [12, 10, 11, 8, 13, 9, 15, 7, 14, 5, 16, 6]] (by decide +kernel)
theorem b_1_5_5 : Box4 [1, 5, 5] 5 1 := by
 apply pushBox b_1_5_5_5
 apply pushBox b_1_5_5_6
 apply pushBox b_1_5_5_7
 apply pushBox b_1_5_5_8
 apply pushBox b_1_5_5_9
 apply pushBox b_1_5_5_10
 apply pushBox b_1_5_5_11
 apply pushBox b_1_5_5_12
 exact stopBox
theorem b_1_5_6_6 : Box4 [1, 5, 6, 6] 6 0 := smallProof [1, 5, 6, 6] [[18], [17, 1, 16, 2, 15], [12, 5, 13, 4, 14, 3], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_1_5_6_7 : Box4 [1, 5, 6, 7] 7 0 := smallProof [1, 5, 6, 7] [[19], [18, 1, 17, 2, 16], [13, 5, 14, 4, 15, 3], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_1_5_6_8 : Box4 [1, 5, 6, 8] 8 0 := smallProof [1, 5, 6, 8] [[20], [19, 1, 18, 2, 17], [14, 5, 15, 4, 16, 3], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_5_6_9 : Box4 [1, 5, 6, 9] 9 0 := smallProof [1, 5, 6, 9] [[21], [20, 1, 19, 2, 18], [15, 5, 16, 4, 17, 3], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_5_6_10 : Box4 [1, 5, 6, 10] 10 0 := smallProof [1, 5, 6, 10] [[22], [21, 1, 20, 2, 19], [16, 5, 17, 4, 18, 3], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_5_6_11 : Box4 [1, 5, 6, 11] 11 0 := smallProof [1, 5, 6, 11] [[23], [22, 1, 21, 2, 20], [17, 5, 18, 4, 19, 3], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_5_6_12 : Box4 [1, 5, 6, 12] 12 0 := smallProof [1, 5, 6, 12] [[24], [23, 1, 22, 2, 21], [18, 5, 19, 4, 20, 3], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_5_6 : Box4 [1, 5, 6] 6 1 := by
 apply pushBox b_1_5_6_6
 apply pushBox b_1_5_6_7
 apply pushBox b_1_5_6_8
 apply pushBox b_1_5_6_9
 apply pushBox b_1_5_6_10
 apply pushBox b_1_5_6_11
 apply pushBox b_1_5_6_12
 exact stopBox
theorem b_1_5_7_7 : Box4 [1, 5, 7, 7] 7 0 := smallProof [1, 5, 7, 7] [[20], [19, 1, 18, 2, 17], [14, 5, 13, 3, 16, 4, 15], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_1_5_7_8 : Box4 [1, 5, 7, 8] 8 0 := smallProof [1, 5, 7, 8] [[21], [20, 1, 19, 2, 18], [15, 5, 14, 3, 17, 4, 16], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_1_5_7_9 : Box4 [1, 5, 7, 9] 9 0 := smallProof [1, 5, 7, 9] [[22], [21, 1, 20, 2, 19], [16, 5, 15, 3, 18, 4, 17], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_1_5_7_10 : Box4 [1, 5, 7, 10] 10 0 := smallProof [1, 5, 7, 10] [[23], [22, 1, 21, 2, 20], [17, 5, 16, 3, 19, 4, 18], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_1_5_7_11 : Box4 [1, 5, 7, 11] 11 0 := smallProof [1, 5, 7, 11] [[24], [23, 1, 22, 2, 21], [18, 5, 17, 3, 20, 4, 19], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_1_5_7_12 : Box4 [1, 5, 7, 12] 12 0 := smallProof [1, 5, 7, 12] [[25], [24, 1, 23, 2, 22], [19, 5, 18, 3, 21, 4, 20], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_1_5_7 : Box4 [1, 5, 7] 7 1 := by
 apply pushBox b_1_5_7_7
 apply pushBox b_1_5_7_8
 apply pushBox b_1_5_7_9
 apply pushBox b_1_5_7_10
 apply pushBox b_1_5_7_11
 apply pushBox b_1_5_7_12
 exact stopBox
theorem b_1_5_8_8 : Box4 [1, 5, 8, 8] 8 0 := smallProof [1, 5, 8, 8] [[22], [21, 1, 20, 2, 19], [16, 5, 15, 6, 18, 3, 17, 4], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_1_5_8_9 : Box4 [1, 5, 8, 9] 9 0 := smallProof [1, 5, 8, 9] [[23], [22, 1, 21, 2, 20], [17, 5, 16, 6, 19, 3, 18, 4], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_5_8_10 : Box4 [1, 5, 8, 10] 10 0 := smallProof [1, 5, 8, 10] [[24], [23, 1, 22, 2, 21], [18, 5, 17, 6, 20, 3, 19, 4], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_5_8_11 : Box4 [1, 5, 8, 11] 11 0 := smallProof [1, 5, 8, 11] [[25], [24, 1, 23, 2, 22], [19, 5, 18, 6, 21, 3, 20, 4], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_5_8_12 : Box4 [1, 5, 8, 12] 12 0 := smallProof [1, 5, 8, 12] [[26], [25, 1, 24, 2, 23], [20, 5, 19, 6, 22, 3, 21, 4], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_5_8 : Box4 [1, 5, 8] 8 1 := by
 apply pushBox b_1_5_8_8
 apply pushBox b_1_5_8_9
 apply pushBox b_1_5_8_10
 apply pushBox b_1_5_8_11
 apply pushBox b_1_5_8_12
 exact stopBox
theorem b_1_5_9_9 : Box4 [1, 5, 9, 9] 9 0 := smallProof [1, 5, 9, 9] [[24], [22, 1, 21, 2, 20], [23, 6, 16, 5, 17, 4, 18, 3, 19], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_1_5_9_10 : Box4 [1, 5, 9, 10] 10 0 := smallProof [1, 5, 9, 10] [[25], [23, 1, 22, 2, 21], [24, 6, 17, 5, 18, 4, 19, 3, 20], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_1_5_9_11 : Box4 [1, 5, 9, 11] 11 0 := smallProof [1, 5, 9, 11] [[26], [24, 1, 23, 2, 22], [25, 6, 18, 5, 19, 4, 20, 3, 21], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_1_5_9_12 : Box4 [1, 5, 9, 12] 12 0 := smallProof [1, 5, 9, 12] [[27], [25, 1, 24, 2, 23], [26, 6, 19, 5, 20, 4, 21, 3, 22], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_1_5_9 : Box4 [1, 5, 9] 9 1 := by
 apply pushBox b_1_5_9_9
 apply pushBox b_1_5_9_10
 apply pushBox b_1_5_9_11
 apply pushBox b_1_5_9_12
 exact stopBox
theorem b_1_5_10_10 : Box4 [1, 5, 10, 10] 10 0 := smallProof [1, 5, 10, 10] [[26], [25, 1, 24, 2, 23], [20, 4, 21, 3, 22, 7, 18, 6, 19, 5], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_1_5_10_11 : Box4 [1, 5, 10, 11] 11 0 := smallProof [1, 5, 10, 11] [[27], [26, 1, 25, 2, 24], [21, 4, 22, 3, 23, 7, 19, 6, 20, 5], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_5_10_12 : Box4 [1, 5, 10, 12] 12 0 := smallProof [1, 5, 10, 12] [[28], [27, 1, 26, 2, 25], [22, 4, 23, 3, 24, 7, 20, 6, 21, 5], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_5_10 : Box4 [1, 5, 10] 10 1 := by
 apply pushBox b_1_5_10_10
 apply pushBox b_1_5_10_11
 apply pushBox b_1_5_10_12
 exact stopBox
theorem b_1_5_11_11 : Box4 [1, 5, 11, 11] 11 0 := smallProof [1, 5, 11, 11] [[28], [27, 1, 26, 2, 25], [22, 4, 23, 3, 24, 7, 19, 6, 20, 5, 21], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_1_5_11_12 : Box4 [1, 5, 11, 12] 12 0 := smallProof [1, 5, 11, 12] [[29], [28, 1, 27, 2, 26], [23, 4, 24, 3, 25, 7, 20, 6, 21, 5, 22], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_1_5_11 : Box4 [1, 5, 11] 11 1 := by
 apply pushBox b_1_5_11_11
 apply pushBox b_1_5_11_12
 exact stopBox
theorem b_1_5_12_12 : Box4 [1, 5, 12, 12] 12 0 := smallProof [1, 5, 12, 12] [[30], [29, 1, 28, 2, 27], [24, 4, 25, 3, 26, 7, 21, 8, 23, 5, 22, 6], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_1_5_12 : Box4 [1, 5, 12] 12 1 := by
 apply pushBox b_1_5_12_12
 exact stopBox
theorem b_1_5 : Box4 [1, 5] 5 2 := by
 apply pushBox b_1_5_5
 apply pushBox b_1_5_6
 apply pushBox b_1_5_7
 apply pushBox b_1_5_8
 apply pushBox b_1_5_9
 apply pushBox b_1_5_10
 apply pushBox b_1_5_11
 apply pushBox b_1_5_12
 exact stopBox
theorem b_2_7_7_7 : Box4 [2, 7, 7, 7] 7 0 := smallProof [2, 7, 7, 7] [[23, 1], [21, 2, 22, 4, 19, 3, 20], [7, 16, 8, 18, 5, 17, 6], [14, 9, 15, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_7_7_8 : Box4 [2, 7, 7, 8] 8 0 := smallProof [2, 7, 7, 8] [[23, 1], [24, 3, 21, 2, 18, 5, 22], [20, 6, 17, 7, 16, 4, 19], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_2_7_7_9 : Box4 [2, 7, 7, 9] 9 0 := smallProof [2, 7, 7, 9] [[24, 1], [25, 3, 22, 2, 19, 5, 23], [21, 6, 18, 7, 17, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_7_7_10 : Box4 [2, 7, 7, 10] 10 0 := smallProof [2, 7, 7, 10] [[25, 1], [26, 3, 23, 2, 20, 5, 24], [22, 6, 19, 7, 18, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_7_7_11 : Box4 [2, 7, 7, 11] 11 0 := smallProof [2, 7, 7, 11] [[26, 1], [27, 3, 24, 2, 21, 5, 25], [23, 6, 20, 7, 19, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_7_7_12 : Box4 [2, 7, 7, 12] 12 0 := smallProof [2, 7, 7, 12] [[27, 1], [28, 3, 25, 2, 22, 5, 26], [24, 6, 21, 7, 20, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_7_7 : Box4 [2, 7, 7] 7 1 := by
 apply pushBox b_2_7_7_7
 apply pushBox b_2_7_7_8
 apply pushBox b_2_7_7_9
 apply pushBox b_2_7_7_10
 apply pushBox b_2_7_7_11
 apply pushBox b_2_7_7_12
 exact stopBox
theorem b_2_7_8_8 : Box4 [2, 7, 8, 8] 8 0 := smallProof [2, 7, 8, 8] [[25, 1], [23, 2, 24, 4, 21, 3, 22], [8, 17, 7, 18, 6, 19, 5, 20], [16, 9, 15, 10, 14, 11, 13, 12]] (by decide +kernel)
theorem b_2_7_8_9 : Box4 [2, 7, 8, 9] 9 0 := smallProof [2, 7, 8, 9] [[26, 1], [24, 2, 21, 5, 22, 4, 25], [23, 3, 18, 8, 19, 7, 20, 6], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_2_7_8_10 : Box4 [2, 7, 8, 10] 10 0 := smallProof [2, 7, 8, 10] [[27, 1], [25, 2, 22, 5, 23, 4, 26], [24, 3, 19, 8, 20, 7, 21, 6], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_7_8_11 : Box4 [2, 7, 8, 11] 11 0 := smallProof [2, 7, 8, 11] [[28, 1], [26, 2, 23, 5, 24, 4, 27], [25, 3, 20, 8, 21, 7, 22, 6], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_7_8_12 : Box4 [2, 7, 8, 12] 12 0 := smallProof [2, 7, 8, 12] [[29, 1], [27, 2, 24, 5, 25, 4, 28], [26, 3, 21, 8, 22, 7, 23, 6], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_7_8 : Box4 [2, 7, 8] 8 1 := by
 apply pushBox b_2_7_8_8
 apply pushBox b_2_7_8_9
 apply pushBox b_2_7_8_10
 apply pushBox b_2_7_8_11
 apply pushBox b_2_7_8_12
 exact stopBox
theorem b_2_7_9_9 : Box4 [2, 7, 9, 9] 9 0 := smallProof [2, 7, 9, 9] [[23, 5], [25, 3, 20, 7, 21, 2, 26], [27, 1, 22, 6, 18, 8, 19, 4, 24], [9, 17, 10, 16, 11, 15, 12, 14, 13]] (by decide +kernel)
theorem b_2_7_9_10 : Box4 [2, 7, 9, 10] 10 0 := smallProof [2, 7, 9, 10] [[24, 5], [26, 3, 21, 7, 22, 2, 27], [28, 1, 23, 6, 19, 8, 20, 4, 25], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_7_9_11 : Box4 [2, 7, 9, 11] 11 0 := smallProof [2, 7, 9, 11] [[25, 5], [27, 3, 22, 7, 23, 2, 28], [29, 1, 24, 6, 20, 8, 21, 4, 26], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_7_9_12 : Box4 [2, 7, 9, 12] 12 0 := smallProof [2, 7, 9, 12] [[26, 5], [28, 3, 23, 7, 24, 2, 29], [30, 1, 25, 6, 21, 8, 22, 4, 27], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_7_9 : Box4 [2, 7, 9] 9 1 := by
 apply pushBox b_2_7_9_9
 apply pushBox b_2_7_9_10
 apply pushBox b_2_7_9_11
 apply pushBox b_2_7_9_12
 exact stopBox
theorem b_2_7_10_10 : Box4 [2, 7, 10, 10] 10 0 := smallProof [2, 7, 10, 10] [[26, 1], [28, 5, 24, 4, 25, 3, 27], [29, 2, 20, 9, 21, 8, 22, 7, 23, 6], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_2_7_10_11 : Box4 [2, 7, 10, 11] 11 0 := smallProof [2, 7, 10, 11] [[27, 1], [29, 5, 25, 4, 26, 3, 28], [30, 2, 21, 9, 22, 8, 23, 7, 24, 6], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_2_7_10_12 : Box4 [2, 7, 10, 12] 12 0 := smallProof [2, 7, 10, 12] [[28, 1], [30, 5, 26, 4, 27, 3, 29], [31, 2, 22, 9, 23, 8, 24, 7, 25, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_7_10 : Box4 [2, 7, 10] 10 1 := by
 apply pushBox b_2_7_10_10
 apply pushBox b_2_7_10_11
 apply pushBox b_2_7_10_12
 exact stopBox
theorem b_2_7_11_11 : Box4 [2, 7, 11, 11] 11 0 := smallProof [2, 7, 11, 11] [[30, 1], [27, 6, 23, 9, 21, 8, 24], [31, 3, 25, 5, 28, 2, 26, 7, 22, 4, 29], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_2_7_11_12 : Box4 [2, 7, 11, 12] 12 0 := smallProof [2, 7, 11, 12] [[31, 1], [28, 6, 24, 9, 22, 8, 25], [32, 3, 26, 5, 29, 2, 27, 7, 23, 4, 30], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_7_11 : Box4 [2, 7, 11] 11 1 := by
 apply pushBox b_2_7_11_11
 apply pushBox b_2_7_11_12
 exact stopBox
theorem b_2_7_12_12 : Box4 [2, 7, 12, 12] 12 0 := smallProof [2, 7, 12, 12] [[32, 1], [33, 4, 27, 7, 25, 9, 26], [30, 6, 28, 3, 31, 5, 24, 10, 23, 8, 29, 2], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_2_7_12 : Box4 [2, 7, 12] 12 1 := by
 apply pushBox b_2_7_12_12
 exact stopBox
theorem b_2_7 : Box4 [2, 7] 7 2 := by
 apply pushBox b_2_7_7
 apply pushBox b_2_7_8
 apply pushBox b_2_7_9
 apply pushBox b_2_7_10
 apply pushBox b_2_7_11
 apply pushBox b_2_7_12
 exact stopBox
theorem b_1_10_10_10 : Box4 [1, 10, 10, 10] 10 0 := smallProof [1, 10, 10, 10] [[31], [30, 1, 29, 2, 28, 3, 27, 4, 26, 5], [20, 11, 23, 8, 22, 9, 25, 6, 24, 7], [10, 21, 13, 18, 12, 19, 15, 16, 14, 17]] (by decide +kernel)
theorem b_1_10_10_11 : Box4 [1, 10, 10, 11] 11 0 := smallProof [1, 10, 10, 11] [[32], [30, 1, 29, 2, 28, 3, 27, 4, 26, 5], [20, 11, 23, 8, 22, 9, 25, 6, 24, 7], [31, 21, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_1_10_10_12 : Box4 [1, 10, 10, 12] 12 0 := smallProof [1, 10, 10, 12] [[33], [32, 1, 31, 2, 30, 3, 29, 4, 28, 5], [22, 11, 25, 8, 24, 9, 27, 6, 26, 7], [12, 21, 13, 20, 10, 23, 17, 16, 14, 19, 15, 18]] (by decide +kernel)
theorem b_1_10_10 : Box4 [1, 10, 10] 10 1 := by
 apply pushBox b_1_10_10_10
 apply pushBox b_1_10_10_11
 apply pushBox b_1_10_10_12
 exact stopBox
theorem b_1_10_11_11 : Box4 [1, 10, 11, 11] 11 0 := smallProof [1, 10, 11, 11] [[33], [32, 1, 31, 2, 30, 3, 29, 4, 28, 5], [22, 10, 23, 9, 24, 8, 25, 7, 26, 6, 27], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_1_10_11_12 : Box4 [1, 10, 11, 12] 12 0 := smallProof [1, 10, 11, 12] [[34], [33, 1, 32, 2, 31, 3, 30, 4, 29, 5], [23, 10, 24, 9, 25, 8, 26, 7, 27, 6, 28], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_1_10_11 : Box4 [1, 10, 11] 11 1 := by
 apply pushBox b_1_10_11_11
 apply pushBox b_1_10_11_12
 exact stopBox
theorem b_1_10_12_12 : Box4 [1, 10, 12, 12] 12 0 := smallProof [1, 10, 12, 12] [[35], [34, 1, 33, 2, 32, 3, 31, 4, 30, 5], [24, 11, 25, 10, 26, 9, 27, 8, 28, 7, 29, 6], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_1_10_12 : Box4 [1, 10, 12] 12 1 := by
 apply pushBox b_1_10_12_12
 exact stopBox
theorem b_1_10 : Box4 [1, 10] 10 2 := by
 apply pushBox b_1_10_10
 apply pushBox b_1_10_11
 apply pushBox b_1_10_12
 exact stopBox
theorem b_3_11_11_11 : Box4 [3, 11, 11, 11] 11 0 := smallProof [3, 11, 11, 11] [[36, 1, 35], [33, 2, 34, 4, 31, 3, 32, 6, 29, 5, 30], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_3_11_11_12 : Box4 [3, 11, 11, 12] 12 0 := smallProof [3, 11, 11, 12] [[35, 2, 36], [37, 1, 29, 6, 30, 5, 31, 4, 33, 3, 34], [32, 10, 24, 11, 26, 9, 25, 7, 28, 8, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_3_11_11 : Box4 [3, 11, 11] 11 1 := by
 apply pushBox b_3_11_11_11
 apply pushBox b_3_11_11_12
 exact stopBox
theorem b_3_11_12_12 : Box4 [3, 11, 12, 12] 12 0 := smallProof [3, 11, 12, 12] [[38, 1, 37], [35, 2, 36, 4, 33, 3, 34, 6, 31, 5, 32], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_3_11_12 : Box4 [3, 11, 12] 12 1 := by
 apply pushBox b_3_11_12_12
 exact stopBox
theorem b_3_11 : Box4 [3, 11] 11 2 := by
 apply pushBox b_3_11_11
 apply pushBox b_3_11_12
 exact stopBox
theorem b_3_12_12_12 : Box4 [3, 12, 12, 12] 12 0 := smallProof [3, 12, 12, 12] [[39, 1, 38], [36, 2, 37, 4, 35, 3, 33, 5, 34, 7, 32, 6], [12, 26, 13, 28, 11, 27, 9, 29, 10, 31, 8, 30], [24, 14, 25, 16, 23, 15, 21, 17, 22, 19, 20, 18]] (by decide +kernel)
theorem b_3_12_12 : Box4 [3, 12, 12] 12 1 := by
 apply pushBox b_3_12_12_12
 exact stopBox
theorem b_3_12 : Box4 [3, 12] 12 2 := by
 apply pushBox b_3_12_12
 exact stopBox
theorem b_9_12_12_12 : Box4 [9, 12, 12, 12] 12 0 := smallProof [9, 12, 12, 12] [[45, 1, 44, 2, 43, 3, 42, 4, 41], [36, 10, 35, 8, 37, 9, 39, 7, 38, 5, 40, 6], [12, 34, 11, 32, 13, 33, 15, 31, 14, 29, 16, 30], [24, 22, 23, 20, 25, 21, 27, 19, 26, 17, 28, 18]] (by decide +kernel)
theorem b_9_12_12 : Box4 [9, 12, 12] 12 1 := by
 apply pushBox b_9_12_12_12
 exact stopBox
theorem b_9_12 : Box4 [9, 12] 12 2 := by
 apply pushBox b_9_12_12
 exact stopBox
end Spider.Pack
