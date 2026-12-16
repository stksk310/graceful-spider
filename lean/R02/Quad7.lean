import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_2_4_4_4 : Box4 [2, 4, 4, 4] 4 0 := smallProof [2, 4, 4, 4] [[14, 1], [4, 11, 5, 10], [8, 7, 9, 6], [12, 3, 13, 2]] (by decide +kernel)
theorem b_2_4_4_5 : Box4 [2, 4, 4, 5] 5 0 := smallProof [2, 4, 4, 5] [[14, 1], [4, 11, 5, 10], [8, 7, 9, 6], [15, 3, 12, 2, 13]] (by decide +kernel)
theorem b_2_4_4_6 : Box4 [2, 4, 4, 6] 6 0 := smallProof [2, 4, 4, 6] [[16, 1], [4, 13, 7, 10], [8, 9, 11, 6], [14, 3, 15, 2, 12, 5]] (by decide +kernel)
theorem b_2_4_4_7 : Box4 [2, 4, 4, 7] 7 0 := smallProof [2, 4, 4, 7] [[16, 1], [4, 13, 7, 10], [8, 9, 11, 6], [17, 3, 14, 2, 15, 5, 12]] (by decide +kernel)
theorem b_2_4_4_8 : Box4 [2, 4, 4, 8] 8 0 := smallProof [2, 4, 4, 8] [[18, 1], [16, 3, 17, 2], [12, 7, 13, 6], [8, 11, 9, 10, 14, 5, 15, 4]] (by decide +kernel)
theorem b_2_4_4_9 : Box4 [2, 4, 4, 9] 9 0 := smallProof [2, 4, 4, 9] [[18, 1], [16, 3, 17, 2], [12, 7, 13, 6], [19, 11, 8, 10, 9, 5, 14, 4, 15]] (by decide +kernel)
theorem b_2_4_4_10 : Box4 [2, 4, 4, 10] 10 0 := smallProof [2, 4, 4, 10] [[20, 1], [16, 5, 19, 2], [12, 9, 15, 6], [18, 3, 11, 10, 8, 13, 17, 4, 14, 7]] (by decide +kernel)
theorem b_2_4_4_11 : Box4 [2, 4, 4, 11] 11 0 := smallProof [2, 4, 4, 11] [[20, 1], [16, 5, 19, 2], [12, 9, 15, 6], [21, 3, 18, 10, 11, 13, 8, 4, 17, 7, 14]] (by decide +kernel)
theorem b_2_4_4_12 : Box4 [2, 4, 4, 12] 12 0 := smallProof [2, 4, 4, 12] [[22, 1], [20, 3, 21, 2], [16, 7, 17, 6], [12, 11, 13, 10, 18, 5, 19, 4, 8, 15, 9, 14]] (by decide +kernel)
theorem b_2_4_4 : Box4 [2, 4, 4] 4 1 := by
 apply pushBox b_2_4_4_4
 apply pushBox b_2_4_4_5
 apply pushBox b_2_4_4_6
 apply pushBox b_2_4_4_7
 apply pushBox b_2_4_4_8
 apply pushBox b_2_4_4_9
 apply pushBox b_2_4_4_10
 apply pushBox b_2_4_4_11
 apply pushBox b_2_4_4_12
 exact stopBox
theorem b_2_4_5_5 : Box4 [2, 4, 5, 5] 5 0 := smallProof [2, 4, 5, 5] [[15, 1], [5, 11, 4, 12], [16, 3, 13, 2, 14], [9, 6, 10, 8, 7]] (by decide +kernel)
theorem b_2_4_5_6 : Box4 [2, 4, 5, 6] 6 0 := smallProof [2, 4, 5, 6] [[17, 1], [13, 5, 12, 3], [15, 4, 14, 2, 16], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_2_4_5_7 : Box4 [2, 4, 5, 7] 7 0 := smallProof [2, 4, 5, 7] [[18, 1], [14, 5, 13, 3], [16, 4, 15, 2, 17], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_2_4_5_8 : Box4 [2, 4, 5, 8] 8 0 := smallProof [2, 4, 5, 8] [[19, 1], [15, 5, 14, 3], [17, 4, 16, 2, 18], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_2_4_5_9 : Box4 [2, 4, 5, 9] 9 0 := smallProof [2, 4, 5, 9] [[20, 1], [16, 5, 15, 3], [18, 4, 17, 2, 19], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_2_4_5_10 : Box4 [2, 4, 5, 10] 10 0 := smallProof [2, 4, 5, 10] [[21, 1], [17, 5, 16, 3], [19, 4, 18, 2, 20], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_2_4_5_11 : Box4 [2, 4, 5, 11] 11 0 := smallProof [2, 4, 5, 11] [[22, 1], [18, 5, 17, 3], [20, 4, 19, 2, 21], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_2_4_5_12 : Box4 [2, 4, 5, 12] 12 0 := smallProof [2, 4, 5, 12] [[23, 1], [19, 5, 18, 3], [21, 4, 20, 2, 22], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_2_4_5 : Box4 [2, 4, 5] 5 1 := by
 apply pushBox b_2_4_5_5
 apply pushBox b_2_4_5_6
 apply pushBox b_2_4_5_7
 apply pushBox b_2_4_5_8
 apply pushBox b_2_4_5_9
 apply pushBox b_2_4_5_10
 apply pushBox b_2_4_5_11
 apply pushBox b_2_4_5_12
 exact stopBox
theorem b_2_4_6_6 : Box4 [2, 4, 6, 6] 6 0 := smallProof [2, 4, 6, 6] [[18, 1], [16, 3, 17, 2], [6, 13, 5, 14, 4, 15], [12, 7, 11, 8, 10, 9]] (by decide +kernel)
theorem b_2_4_6_7 : Box4 [2, 4, 6, 7] 7 0 := smallProof [2, 4, 6, 7] [[19, 1], [15, 4, 18, 2], [17, 5, 14, 6, 16, 3], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_2_4_6_8 : Box4 [2, 4, 6, 8] 8 0 := smallProof [2, 4, 6, 8] [[20, 1], [16, 4, 19, 2], [18, 5, 15, 6, 17, 3], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_4_6_9 : Box4 [2, 4, 6, 9] 9 0 := smallProof [2, 4, 6, 9] [[21, 1], [17, 4, 20, 2], [19, 5, 16, 6, 18, 3], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_4_6_10 : Box4 [2, 4, 6, 10] 10 0 := smallProof [2, 4, 6, 10] [[22, 1], [18, 4, 21, 2], [20, 5, 17, 6, 19, 3], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_4_6_11 : Box4 [2, 4, 6, 11] 11 0 := smallProof [2, 4, 6, 11] [[23, 1], [19, 4, 22, 2], [21, 5, 18, 6, 20, 3], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_4_6_12 : Box4 [2, 4, 6, 12] 12 0 := smallProof [2, 4, 6, 12] [[24, 1], [20, 4, 23, 2], [22, 5, 19, 6, 21, 3], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_4_6 : Box4 [2, 4, 6] 6 1 := by
 apply pushBox b_2_4_6_6
 apply pushBox b_2_4_6_7
 apply pushBox b_2_4_6_8
 apply pushBox b_2_4_6_9
 apply pushBox b_2_4_6_10
 apply pushBox b_2_4_6_11
 apply pushBox b_2_4_6_12
 exact stopBox
theorem b_2_4_7_7 : Box4 [2, 4, 7, 7] 7 0 := smallProof [2, 4, 7, 7] [[19, 1], [20, 3, 18, 2], [14, 6, 15, 5, 16, 4, 17], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_2_4_7_8 : Box4 [2, 4, 7, 8] 8 0 := smallProof [2, 4, 7, 8] [[20, 1], [21, 3, 19, 2], [15, 6, 16, 5, 17, 4, 18], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_2_4_7_9 : Box4 [2, 4, 7, 9] 9 0 := smallProof [2, 4, 7, 9] [[21, 1], [22, 3, 20, 2], [16, 6, 17, 5, 18, 4, 19], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_2_4_7_10 : Box4 [2, 4, 7, 10] 10 0 := smallProof [2, 4, 7, 10] [[22, 1], [23, 3, 21, 2], [17, 6, 18, 5, 19, 4, 20], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_2_4_7_11 : Box4 [2, 4, 7, 11] 11 0 := smallProof [2, 4, 7, 11] [[23, 1], [24, 3, 22, 2], [18, 6, 19, 5, 20, 4, 21], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_2_4_7_12 : Box4 [2, 4, 7, 12] 12 0 := smallProof [2, 4, 7, 12] [[24, 1], [25, 3, 23, 2], [19, 6, 20, 5, 21, 4, 22], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_2_4_7 : Box4 [2, 4, 7] 7 1 := by
 apply pushBox b_2_4_7_7
 apply pushBox b_2_4_7_8
 apply pushBox b_2_4_7_9
 apply pushBox b_2_4_7_10
 apply pushBox b_2_4_7_11
 apply pushBox b_2_4_7_12
 exact stopBox
theorem b_2_4_8_8 : Box4 [2, 4, 8, 8] 8 0 := smallProof [2, 4, 8, 8] [[21, 1], [22, 3, 20, 2], [16, 7, 17, 6, 18, 5, 19, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_2_4_8_9 : Box4 [2, 4, 8, 9] 9 0 := smallProof [2, 4, 8, 9] [[22, 1], [23, 3, 21, 2], [17, 7, 18, 6, 19, 5, 20, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_4_8_10 : Box4 [2, 4, 8, 10] 10 0 := smallProof [2, 4, 8, 10] [[23, 1], [24, 3, 22, 2], [18, 7, 19, 6, 20, 5, 21, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_4_8_11 : Box4 [2, 4, 8, 11] 11 0 := smallProof [2, 4, 8, 11] [[24, 1], [25, 3, 23, 2], [19, 7, 20, 6, 21, 5, 22, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_4_8_12 : Box4 [2, 4, 8, 12] 12 0 := smallProof [2, 4, 8, 12] [[25, 1], [26, 3, 24, 2], [20, 7, 21, 6, 22, 5, 23, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_4_8 : Box4 [2, 4, 8] 8 1 := by
 apply pushBox b_2_4_8_8
 apply pushBox b_2_4_8_9
 apply pushBox b_2_4_8_10
 apply pushBox b_2_4_8_11
 apply pushBox b_2_4_8_12
 exact stopBox
theorem b_2_4_9_9 : Box4 [2, 4, 9, 9] 9 0 := smallProof [2, 4, 9, 9] [[23, 1], [24, 3, 22, 2], [18, 7, 17, 5, 19, 6, 21, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_2_4_9_10 : Box4 [2, 4, 9, 10] 10 0 := smallProof [2, 4, 9, 10] [[24, 1], [25, 3, 23, 2], [19, 7, 18, 5, 20, 6, 22, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_2_4_9_11 : Box4 [2, 4, 9, 11] 11 0 := smallProof [2, 4, 9, 11] [[25, 1], [26, 3, 24, 2], [20, 7, 19, 5, 21, 6, 23, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_2_4_9_12 : Box4 [2, 4, 9, 12] 12 0 := smallProof [2, 4, 9, 12] [[26, 1], [27, 3, 25, 2], [21, 7, 20, 5, 22, 6, 24, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_2_4_9 : Box4 [2, 4, 9] 9 1 := by
 apply pushBox b_2_4_9_9
 apply pushBox b_2_4_9_10
 apply pushBox b_2_4_9_11
 apply pushBox b_2_4_9_12
 exact stopBox
theorem b_2_4_10_10 : Box4 [2, 4, 10, 10] 10 0 := smallProof [2, 4, 10, 10] [[25, 1], [26, 3, 24, 2], [20, 8, 19, 6, 21, 7, 23, 4, 22, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_2_4_10_11 : Box4 [2, 4, 10, 11] 11 0 := smallProof [2, 4, 10, 11] [[26, 1], [27, 3, 25, 2], [21, 8, 20, 6, 22, 7, 24, 4, 23, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_4_10_12 : Box4 [2, 4, 10, 12] 12 0 := smallProof [2, 4, 10, 12] [[27, 1], [28, 3, 26, 2], [22, 8, 21, 6, 23, 7, 25, 4, 24, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_4_10 : Box4 [2, 4, 10] 10 1 := by
 apply pushBox b_2_4_10_10
 apply pushBox b_2_4_10_11
 apply pushBox b_2_4_10_12
 exact stopBox
theorem b_2_4_11_11 : Box4 [2, 4, 11, 11] 11 0 := smallProof [2, 4, 11, 11] [[27, 1], [28, 3, 26, 2], [22, 7, 21, 8, 20, 4, 25, 5, 24, 6, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_2_4_11_12 : Box4 [2, 4, 11, 12] 12 0 := smallProof [2, 4, 11, 12] [[28, 1], [29, 3, 27, 2], [23, 7, 22, 8, 21, 4, 26, 5, 25, 6, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_2_4_11 : Box4 [2, 4, 11] 11 1 := by
 apply pushBox b_2_4_11_11
 apply pushBox b_2_4_11_12
 exact stopBox
theorem b_2_4_12_12 : Box4 [2, 4, 12, 12] 12 0 := smallProof [2, 4, 12, 12] [[29, 1], [30, 3, 28, 2], [24, 8, 23, 9, 22, 5, 27, 4, 25, 7, 26, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_2_4_12 : Box4 [2, 4, 12] 12 1 := by
 apply pushBox b_2_4_12_12
 exact stopBox
theorem b_2_4 : Box4 [2, 4] 4 2 := by
 apply pushBox b_2_4_4
 apply pushBox b_2_4_5
 apply pushBox b_2_4_6
 apply pushBox b_2_4_7
 apply pushBox b_2_4_8
 apply pushBox b_2_4_9
 apply pushBox b_2_4_10
 apply pushBox b_2_4_11
 apply pushBox b_2_4_12
 exact stopBox
theorem b_3_8_8_8 : Box4 [3, 8, 8, 8] 8 0 := smallProof [3, 8, 8, 8] [[27, 1, 26], [24, 3, 25, 2, 22, 5, 23, 4], [8, 19, 9, 18, 6, 21, 7, 20], [16, 11, 17, 10, 14, 13, 15, 12]] (by decide +kernel)
theorem b_3_8_8_9 : Box4 [3, 8, 8, 9] 9 0 := smallProof [3, 8, 8, 9] [[28, 1, 27], [25, 3, 26, 2, 23, 5, 24, 4], [9, 19, 8, 20, 7, 21, 6, 22], [17, 10, 18, 12, 16, 11, 14, 13, 15]] (by decide +kernel)
theorem b_3_8_8_10 : Box4 [3, 8, 8, 10] 10 0 := smallProof [3, 8, 8, 10] [[29, 2, 27], [28, 4, 25, 3, 23, 5, 24, 1], [26, 9, 20, 8, 21, 7, 22, 6], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_3_8_8_11 : Box4 [3, 8, 8, 11] 11 0 := smallProof [3, 8, 8, 11] [[30, 2, 28], [29, 4, 26, 3, 24, 5, 25, 1], [27, 9, 21, 8, 22, 7, 23, 6], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_8_8_12 : Box4 [3, 8, 8, 12] 12 0 := smallProof [3, 8, 8, 12] [[31, 2, 29], [30, 4, 27, 3, 25, 5, 26, 1], [28, 9, 22, 8, 23, 7, 24, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_8_8 : Box4 [3, 8, 8] 8 1 := by
 apply pushBox b_3_8_8_8
 apply pushBox b_3_8_8_9
 apply pushBox b_3_8_8_10
 apply pushBox b_3_8_8_11
 apply pushBox b_3_8_8_12
 exact stopBox
theorem b_3_8_9_9 : Box4 [3, 8, 9, 9] 9 0 := smallProof [3, 8, 9, 9] [[29, 1, 28], [26, 3, 27, 2, 24, 5, 25, 4], [9, 20, 10, 22, 8, 21, 6, 23, 7], [18, 11, 19, 13, 17, 12, 15, 14, 16]] (by decide +kernel)
theorem b_3_8_9_10 : Box4 [3, 8, 9, 10] 10 0 := smallProof [3, 8, 9, 10] [[30, 2, 28], [29, 4, 26, 3, 24, 5, 25, 1], [27, 9, 20, 8, 21, 7, 22, 6, 23], [10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] (by decide +kernel)
theorem b_3_8_9_11 : Box4 [3, 8, 9, 11] 11 0 := smallProof [3, 8, 9, 11] [[31, 2, 29], [30, 4, 27, 3, 25, 5, 26, 1], [28, 9, 21, 8, 22, 7, 23, 6, 24], [11, 20, 10, 18, 13, 19, 12, 16, 15, 17, 14]] (by decide +kernel)
theorem b_3_8_9_12 : Box4 [3, 8, 9, 12] 12 0 := smallProof [3, 8, 9, 12] [[32, 2, 30], [31, 4, 28, 3, 26, 5, 27, 1], [29, 9, 22, 8, 23, 7, 24, 6, 25], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_8_9 : Box4 [3, 8, 9] 9 1 := by
 apply pushBox b_3_8_9_9
 apply pushBox b_3_8_9_10
 apply pushBox b_3_8_9_11
 apply pushBox b_3_8_9_12
 exact stopBox
theorem b_3_8_10_10 : Box4 [3, 8, 10, 10] 10 0 := smallProof [3, 8, 10, 10] [[31, 1, 30], [28, 3, 29, 2, 26, 5, 27, 4], [10, 21, 9, 22, 8, 23, 7, 24, 6, 25], [20, 11, 19, 12, 18, 13, 17, 14, 16, 15]] (by decide +kernel)
theorem b_3_8_10_11 : Box4 [3, 8, 10, 11] 11 0 := smallProof [3, 8, 10, 11] [[32, 2, 30], [31, 4, 28, 3, 26, 5, 27, 1], [29, 9, 22, 10, 24, 8, 23, 6, 25, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_3_8_10_12 : Box4 [3, 8, 10, 12] 12 0 := smallProof [3, 8, 10, 12] [[33, 2, 31], [32, 4, 29, 3, 27, 5, 28, 1], [30, 9, 23, 10, 25, 8, 24, 6, 26, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_8_10 : Box4 [3, 8, 10] 10 1 := by
 apply pushBox b_3_8_10_10
 apply pushBox b_3_8_10_11
 apply pushBox b_3_8_10_12
 exact stopBox
theorem b_3_8_11_11 : Box4 [3, 8, 11, 11] 11 0 := smallProof [3, 8, 11, 11] [[33, 2, 31], [32, 4, 29, 3, 27, 5, 28, 1], [30, 9, 22, 10, 24, 8, 23, 6, 26, 7, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_3_8_11_12 : Box4 [3, 8, 11, 12] 12 0 := smallProof [3, 8, 11, 12] [[34, 2, 32], [33, 4, 30, 3, 28, 5, 29, 1], [31, 9, 23, 10, 25, 8, 24, 6, 27, 7, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_3_8_11 : Box4 [3, 8, 11] 11 1 := by
 apply pushBox b_3_8_11_11
 apply pushBox b_3_8_11_12
 exact stopBox
theorem b_3_8_12_12 : Box4 [3, 8, 12, 12] 12 0 := smallProof [3, 8, 12, 12] [[35, 2, 33], [34, 4, 31, 3, 29, 5, 30, 1], [32, 9, 25, 10, 24, 11, 28, 6, 27, 7, 26, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_3_8_12 : Box4 [3, 8, 12] 12 1 := by
 apply pushBox b_3_8_12_12
 exact stopBox
theorem b_3_8 : Box4 [3, 8] 8 2 := by
 apply pushBox b_3_8_8
 apply pushBox b_3_8_9
 apply pushBox b_3_8_10
 apply pushBox b_3_8_11
 apply pushBox b_3_8_12
 exact stopBox
theorem b_2_10_10_10 : Box4 [2, 10, 10, 10] 10 0 := smallProof [2, 10, 10, 10] [[32, 1], [30, 2, 31, 4, 29, 3, 27, 6, 28, 5], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_2_10_10_11 : Box4 [2, 10, 10, 11] 11 0 := smallProof [2, 10, 10, 11] [[33, 1], [31, 2, 32, 4, 30, 3, 28, 6, 29, 5], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_2_10_10_12 : Box4 [2, 10, 10, 12] 12 0 := smallProof [2, 10, 10, 12] [[33, 1], [34, 6, 29, 5, 27, 7, 28, 3, 32, 2], [31, 4, 30, 11, 24, 10, 25, 9, 26, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_2_10_10 : Box4 [2, 10, 10] 10 1 := by
 apply pushBox b_2_10_10_10
 apply pushBox b_2_10_10_11
 apply pushBox b_2_10_10_12
 exact stopBox
theorem b_2_10_11_11 : Box4 [2, 10, 11, 11] 11 0 := smallProof [2, 10, 11, 11] [[34, 1], [32, 2, 33, 4, 31, 3, 29, 6, 30, 5], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_2_10_11_12 : Box4 [2, 10, 11, 12] 12 0 := smallProof [2, 10, 11, 12] [[34, 1], [35, 6, 30, 5, 28, 7, 29, 3, 33, 2], [32, 4, 31, 11, 24, 10, 25, 9, 26, 8, 27], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_2_10_11 : Box4 [2, 10, 11] 11 1 := by
 apply pushBox b_2_10_11_11
 apply pushBox b_2_10_11_12
 exact stopBox
theorem b_2_10_12_12 : Box4 [2, 10, 12, 12] 12 0 := smallProof [2, 10, 12, 12] [[36, 1], [34, 2, 35, 4, 33, 3, 31, 6, 32, 5], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_2_10_12 : Box4 [2, 10, 12] 12 1 := by
 apply pushBox b_2_10_12_12
 exact stopBox
theorem b_2_10 : Box4 [2, 10] 10 2 := by
 apply pushBox b_2_10_10
 apply pushBox b_2_10_11
 apply pushBox b_2_10_12
 exact stopBox
theorem b_6_11_11_11 : Box4 [6, 11, 11, 11] 11 0 := smallProof [6, 11, 11, 11] [[39, 1, 38, 2, 37, 3], [33, 7, 32, 8, 31, 4, 36, 5, 35, 6, 34], [11, 29, 10, 30, 9, 26, 14, 27, 13, 28, 12], [22, 18, 21, 19, 20, 15, 25, 16, 24, 17, 23]] (by decide +kernel)
theorem b_6_11_11_12 : Box4 [6, 11, 11, 12] 12 0 := smallProof [6, 11, 11, 12] [[40, 1, 39, 2, 38, 3], [34, 7, 33, 8, 32, 4, 37, 5, 36, 6, 35], [12, 28, 13, 27, 14, 31, 9, 30, 10, 29, 11], [23, 19, 22, 20, 21, 16, 26, 15, 24, 18, 25, 17]] (by decide +kernel)
theorem b_6_11_11 : Box4 [6, 11, 11] 11 1 := by
 apply pushBox b_6_11_11_11
 apply pushBox b_6_11_11_12
 exact stopBox
theorem b_6_11_12_12 : Box4 [6, 11, 12, 12] 12 0 := smallProof [6, 11, 12, 12] [[41, 1, 40, 2, 39, 3], [35, 7, 34, 8, 33, 4, 38, 5, 37, 6, 36], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_6_11_12 : Box4 [6, 11, 12] 12 1 := by
 apply pushBox b_6_11_12_12
 exact stopBox
theorem b_6_11 : Box4 [6, 11] 11 2 := by
 apply pushBox b_6_11_11
 apply pushBox b_6_11_12
 exact stopBox
end Spider.Pack
