import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_3_4_4_4 : Box4 [3, 4, 4, 4] 4 0 := smallProof [3, 4, 4, 4] [[15, 1, 14], [12, 3, 13, 2], [8, 7, 9, 6], [4, 11, 5, 10]] (by decide +kernel)
theorem b_3_4_4_5 : Box4 [3, 4, 4, 5] 5 0 := smallProof [3, 4, 4, 5] [[16, 1, 15], [13, 3, 14, 2], [9, 8, 10, 7], [4, 12, 5, 11, 6]] (by decide +kernel)
theorem b_3_4_4_6 : Box4 [3, 4, 4, 6] 6 0 := smallProof [3, 4, 4, 6] [[17, 1, 16], [12, 5, 15, 2], [8, 9, 11, 6], [14, 3, 7, 10, 4, 13]] (by decide +kernel)
theorem b_3_4_4_7 : Box4 [3, 4, 4, 7] 7 0 := smallProof [3, 4, 4, 7] [[18, 1, 17], [15, 3, 16, 2], [11, 8, 10, 9], [4, 14, 5, 13, 6, 12, 7]] (by decide +kernel)
theorem b_3_4_4_8 : Box4 [3, 4, 4, 8] 8 0 := smallProof [3, 4, 4, 8] [[19, 1, 18], [16, 3, 17, 2], [12, 7, 13, 6], [8, 11, 9, 10, 14, 5, 15, 4]] (by decide +kernel)
theorem b_3_4_4_9 : Box4 [3, 4, 4, 9] 9 0 := smallProof [3, 4, 4, 9] [[18, 7, 17], [14, 5, 10, 9], [12, 4, 6, 13], [20, 1, 16, 3, 19, 2, 8, 11, 15]] (by decide +kernel)
theorem b_3_4_4_10 : Box4 [3, 4, 4, 10] 10 0 := smallProof [3, 4, 4, 10] [[21, 1, 20], [16, 5, 19, 2], [12, 9, 15, 6], [18, 3, 11, 10, 8, 13, 17, 4, 14, 7]] (by decide +kernel)
theorem b_3_4_4_11 : Box4 [3, 4, 4, 11] 11 0 := smallProof [3, 4, 4, 11] [[20, 7, 19], [16, 5, 12, 9], [14, 4, 8, 13], [22, 1, 18, 3, 21, 2, 10, 11, 17, 15, 6]] (by decide +kernel)
theorem b_3_4_4_12 : Box4 [3, 4, 4, 12] 12 0 := smallProof [3, 4, 4, 12] [[23, 1, 22], [20, 3, 21, 2], [16, 7, 17, 6], [12, 11, 13, 10, 18, 5, 19, 4, 8, 15, 9, 14]] (by decide +kernel)
theorem b_3_4_4 : Box4 [3, 4, 4] 4 1 := by
 apply pushBox b_3_4_4_4
 apply pushBox b_3_4_4_5
 apply pushBox b_3_4_4_6
 apply pushBox b_3_4_4_7
 apply pushBox b_3_4_4_8
 apply pushBox b_3_4_4_9
 apply pushBox b_3_4_4_10
 apply pushBox b_3_4_4_11
 apply pushBox b_3_4_4_12
 exact stopBox
theorem b_3_4_5_5 : Box4 [3, 4, 5, 5] 5 0 := smallProof [3, 4, 5, 5] [[17, 1, 14], [5, 11, 4, 12], [15, 3, 13, 2, 16], [9, 6, 10, 8, 7]] (by decide +kernel)
theorem b_3_4_5_6 : Box4 [3, 4, 5, 6] 6 0 := smallProof [3, 4, 5, 6] [[18, 1, 17], [13, 5, 12, 3], [15, 4, 14, 2, 16], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_3_4_5_7 : Box4 [3, 4, 5, 7] 7 0 := smallProof [3, 4, 5, 7] [[19, 1, 18], [14, 5, 13, 3], [16, 4, 15, 2, 17], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_3_4_5_8 : Box4 [3, 4, 5, 8] 8 0 := smallProof [3, 4, 5, 8] [[20, 1, 19], [15, 5, 14, 3], [17, 4, 16, 2, 18], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_3_4_5_9 : Box4 [3, 4, 5, 9] 9 0 := smallProof [3, 4, 5, 9] [[21, 1, 20], [16, 5, 15, 3], [18, 4, 17, 2, 19], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_3_4_5_10 : Box4 [3, 4, 5, 10] 10 0 := smallProof [3, 4, 5, 10] [[22, 1, 21], [17, 5, 16, 3], [19, 4, 18, 2, 20], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_3_4_5_11 : Box4 [3, 4, 5, 11] 11 0 := smallProof [3, 4, 5, 11] [[23, 1, 22], [18, 5, 17, 3], [20, 4, 19, 2, 21], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_3_4_5_12 : Box4 [3, 4, 5, 12] 12 0 := smallProof [3, 4, 5, 12] [[24, 1, 23], [19, 5, 18, 3], [21, 4, 20, 2, 22], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_3_4_5 : Box4 [3, 4, 5] 5 1 := by
 apply pushBox b_3_4_5_5
 apply pushBox b_3_4_5_6
 apply pushBox b_3_4_5_7
 apply pushBox b_3_4_5_8
 apply pushBox b_3_4_5_9
 apply pushBox b_3_4_5_10
 apply pushBox b_3_4_5_11
 apply pushBox b_3_4_5_12
 exact stopBox
theorem b_3_4_6_6 : Box4 [3, 4, 6, 6] 6 0 := smallProof [3, 4, 6, 6] [[19, 1, 18], [16, 3, 17, 2], [6, 13, 5, 14, 4, 15], [12, 7, 11, 8, 10, 9]] (by decide +kernel)
theorem b_3_4_6_7 : Box4 [3, 4, 6, 7] 7 0 := smallProof [3, 4, 6, 7] [[20, 1, 19], [17, 4, 18, 3], [16, 5, 15, 6, 14, 2], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_3_4_6_8 : Box4 [3, 4, 6, 8] 8 0 := smallProof [3, 4, 6, 8] [[21, 1, 20], [18, 4, 19, 3], [17, 5, 16, 6, 15, 2], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_4_6_9 : Box4 [3, 4, 6, 9] 9 0 := smallProof [3, 4, 6, 9] [[22, 1, 21], [19, 4, 20, 3], [18, 5, 17, 6, 16, 2], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_4_6_10 : Box4 [3, 4, 6, 10] 10 0 := smallProof [3, 4, 6, 10] [[23, 1, 22], [20, 4, 21, 3], [19, 5, 18, 6, 17, 2], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_4_6_11 : Box4 [3, 4, 6, 11] 11 0 := smallProof [3, 4, 6, 11] [[24, 1, 23], [21, 4, 22, 3], [20, 5, 19, 6, 18, 2], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_4_6_12 : Box4 [3, 4, 6, 12] 12 0 := smallProof [3, 4, 6, 12] [[25, 1, 24], [22, 4, 23, 3], [21, 5, 20, 6, 19, 2], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_4_6 : Box4 [3, 4, 6] 6 1 := by
 apply pushBox b_3_4_6_6
 apply pushBox b_3_4_6_7
 apply pushBox b_3_4_6_8
 apply pushBox b_3_4_6_9
 apply pushBox b_3_4_6_10
 apply pushBox b_3_4_6_11
 apply pushBox b_3_4_6_12
 exact stopBox
theorem b_3_4_7_7 : Box4 [3, 4, 7, 7] 7 0 := smallProof [3, 4, 7, 7] [[19, 2, 20], [21, 1, 17, 3], [15, 4, 16, 6, 14, 5, 18], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_3_4_7_8 : Box4 [3, 4, 7, 8] 8 0 := smallProof [3, 4, 7, 8] [[20, 2, 21], [22, 1, 18, 3], [16, 4, 17, 6, 15, 5, 19], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_4_7_9 : Box4 [3, 4, 7, 9] 9 0 := smallProof [3, 4, 7, 9] [[21, 2, 22], [23, 1, 19, 3], [17, 4, 18, 6, 16, 5, 20], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_4_7_10 : Box4 [3, 4, 7, 10] 10 0 := smallProof [3, 4, 7, 10] [[22, 2, 23], [24, 1, 20, 3], [18, 4, 19, 6, 17, 5, 21], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_4_7_11 : Box4 [3, 4, 7, 11] 11 0 := smallProof [3, 4, 7, 11] [[23, 2, 24], [25, 1, 21, 3], [19, 4, 20, 6, 18, 5, 22], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_4_7_12 : Box4 [3, 4, 7, 12] 12 0 := smallProof [3, 4, 7, 12] [[24, 2, 25], [26, 1, 22, 3], [20, 4, 21, 6, 19, 5, 23], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_4_7 : Box4 [3, 4, 7] 7 1 := by
 apply pushBox b_3_4_7_7
 apply pushBox b_3_4_7_8
 apply pushBox b_3_4_7_9
 apply pushBox b_3_4_7_10
 apply pushBox b_3_4_7_11
 apply pushBox b_3_4_7_12
 exact stopBox
theorem b_3_4_8_8 : Box4 [3, 4, 8, 8] 8 0 := smallProof [3, 4, 8, 8] [[20, 5, 21], [23, 2, 19, 1], [22, 3, 16, 7, 17, 6, 18, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_3_4_8_9 : Box4 [3, 4, 8, 9] 9 0 := smallProof [3, 4, 8, 9] [[21, 5, 22], [24, 2, 20, 1], [23, 3, 17, 7, 18, 6, 19, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_4_8_10 : Box4 [3, 4, 8, 10] 10 0 := smallProof [3, 4, 8, 10] [[22, 5, 23], [25, 2, 21, 1], [24, 3, 18, 7, 19, 6, 20, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_4_8_11 : Box4 [3, 4, 8, 11] 11 0 := smallProof [3, 4, 8, 11] [[23, 5, 24], [26, 2, 22, 1], [25, 3, 19, 7, 20, 6, 21, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_4_8_12 : Box4 [3, 4, 8, 12] 12 0 := smallProof [3, 4, 8, 12] [[24, 5, 25], [27, 2, 23, 1], [26, 3, 20, 7, 21, 6, 22, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_4_8 : Box4 [3, 4, 8] 8 1 := by
 apply pushBox b_3_4_8_8
 apply pushBox b_3_4_8_9
 apply pushBox b_3_4_8_10
 apply pushBox b_3_4_8_11
 apply pushBox b_3_4_8_12
 exact stopBox
theorem b_3_4_9_9 : Box4 [3, 4, 9, 9] 9 0 := smallProof [3, 4, 9, 9] [[22, 5, 23], [25, 2, 21, 1], [24, 3, 19, 4, 18, 6, 17, 7, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_4_9_10 : Box4 [3, 4, 9, 10] 10 0 := smallProof [3, 4, 9, 10] [[23, 5, 24], [26, 2, 22, 1], [25, 3, 20, 4, 19, 6, 18, 7, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_4_9_11 : Box4 [3, 4, 9, 11] 11 0 := smallProof [3, 4, 9, 11] [[24, 5, 25], [27, 2, 23, 1], [26, 3, 21, 4, 20, 6, 19, 7, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_4_9_12 : Box4 [3, 4, 9, 12] 12 0 := smallProof [3, 4, 9, 12] [[25, 5, 26], [28, 2, 24, 1], [27, 3, 22, 4, 21, 6, 20, 7, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_4_9 : Box4 [3, 4, 9] 9 1 := by
 apply pushBox b_3_4_9_9
 apply pushBox b_3_4_9_10
 apply pushBox b_3_4_9_11
 apply pushBox b_3_4_9_12
 exact stopBox
theorem b_3_4_10_10 : Box4 [3, 4, 10, 10] 10 0 := smallProof [3, 4, 10, 10] [[26, 4, 22], [27, 3, 23, 2], [25, 6, 21, 5, 19, 8, 20, 7, 24, 1], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_4_10_11 : Box4 [3, 4, 10, 11] 11 0 := smallProof [3, 4, 10, 11] [[27, 4, 23], [28, 3, 24, 2], [26, 6, 22, 5, 20, 8, 21, 7, 25, 1], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_4_10_12 : Box4 [3, 4, 10, 12] 12 0 := smallProof [3, 4, 10, 12] [[28, 4, 24], [29, 3, 25, 2], [27, 6, 23, 5, 21, 8, 22, 7, 26, 1], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_4_10 : Box4 [3, 4, 10] 10 1 := by
 apply pushBox b_3_4_10_10
 apply pushBox b_3_4_10_11
 apply pushBox b_3_4_10_12
 exact stopBox
theorem b_3_4_11_11 : Box4 [3, 4, 11, 11] 11 0 := smallProof [3, 4, 11, 11] [[29, 2, 27], [26, 6, 24, 1], [28, 4, 25, 3, 22, 5, 21, 7, 20, 8, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_4_11_12 : Box4 [3, 4, 11, 12] 12 0 := smallProof [3, 4, 11, 12] [[30, 2, 28], [27, 6, 25, 1], [29, 4, 26, 3, 23, 5, 22, 7, 21, 8, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_4_11 : Box4 [3, 4, 11] 11 1 := by
 apply pushBox b_3_4_11_11
 apply pushBox b_3_4_11_12
 exact stopBox
theorem b_3_4_12_12 : Box4 [3, 4, 12, 12] 12 0 := smallProof [3, 4, 12, 12] [[29, 3, 30], [28, 4, 27, 2], [31, 1, 23, 9, 22, 7, 24, 8, 26, 5, 25, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_4_12 : Box4 [3, 4, 12] 12 1 := by
 apply pushBox b_3_4_12_12
 exact stopBox
theorem b_3_4 : Box4 [3, 4] 4 2 := by
 apply pushBox b_3_4_4
 apply pushBox b_3_4_5
 apply pushBox b_3_4_6
 apply pushBox b_3_4_7
 apply pushBox b_3_4_8
 apply pushBox b_3_4_9
 apply pushBox b_3_4_10
 apply pushBox b_3_4_11
 apply pushBox b_3_4_12
 exact stopBox
theorem b_8_8_8_8 : Box4 [8, 8, 8, 8] 8 0 := smallProof [8, 8, 8, 8] [[8, 25, 7, 26, 6, 27, 5, 28], [16, 17, 15, 18, 14, 19, 13, 20], [24, 9, 23, 10, 22, 11, 21, 12], [32, 1, 31, 2, 30, 3, 29, 4]] (by decide +kernel)
theorem b_8_8_8_9 : Box4 [8, 8, 8, 9] 9 0 := smallProof [8, 8, 8, 9] [[32, 8, 26, 7, 27, 6, 28, 5], [33, 2, 31, 1, 29, 4, 30, 3], [9, 25, 10, 24, 11, 23, 12, 22], [17, 18, 16, 19, 15, 20, 14, 21, 13]] (by decide +kernel)
theorem b_8_8_8_10 : Box4 [8, 8, 8, 10] 10 0 := smallProof [8, 8, 8, 10] [[33, 8, 27, 7, 28, 6, 29, 5], [34, 2, 32, 1, 30, 4, 31, 3], [10, 25, 9, 26, 12, 23, 11, 24], [18, 17, 19, 16, 20, 15, 21, 14, 22, 13]] (by decide +kernel)
theorem b_8_8_8_11 : Box4 [8, 8, 8, 11] 11 0 := smallProof [8, 8, 8, 11] [[34, 8, 28, 7, 29, 6, 30, 5], [35, 2, 33, 1, 31, 4, 32, 3], [11, 25, 12, 24, 9, 27, 10, 26], [19, 17, 18, 15, 21, 16, 20, 13, 23, 14, 22]] (by decide +kernel)
theorem b_8_8_8_12 : Box4 [8, 8, 8, 12] 12 0 := smallProof [8, 8, 8, 12] [[35, 8, 29, 7, 30, 6, 31, 5], [36, 2, 34, 1, 32, 4, 33, 3], [12, 25, 11, 26, 10, 27, 9, 28], [20, 18, 19, 16, 21, 17, 23, 15, 22, 13, 24, 14]] (by decide +kernel)
theorem b_8_8_8 : Box4 [8, 8, 8] 8 1 := by
 apply pushBox b_8_8_8_8
 apply pushBox b_8_8_8_9
 apply pushBox b_8_8_8_10
 apply pushBox b_8_8_8_11
 apply pushBox b_8_8_8_12
 exact stopBox
theorem b_8_8_9_9 : Box4 [8, 8, 9, 9] 9 0 := smallProof [8, 8, 9, 9] [[33, 8, 27, 7, 28, 6, 29, 5], [34, 2, 32, 1, 30, 4, 31, 3], [9, 26, 10, 25, 11, 24, 12, 23, 13], [18, 19, 17, 20, 16, 21, 15, 22, 14]] (by decide +kernel)
theorem b_8_8_9_10 : Box4 [8, 8, 9, 10] 10 0 := smallProof [8, 8, 9, 10] [[34, 8, 28, 7, 29, 6, 30, 5], [35, 2, 33, 1, 31, 4, 32, 3], [10, 27, 9, 25, 11, 26, 13, 24, 12], [19, 18, 20, 17, 21, 16, 22, 15, 23, 14]] (by decide +kernel)
theorem b_8_8_9_11 : Box4 [8, 8, 9, 11] 11 0 := smallProof [8, 8, 9, 11] [[35, 8, 29, 7, 30, 6, 31, 5], [36, 2, 34, 1, 32, 4, 33, 3], [20, 18, 19, 16, 21, 17, 23, 15, 22], [9, 28, 10, 27, 11, 26, 12, 25, 13, 24, 14]] (by decide +kernel)
theorem b_8_8_9_12 : Box4 [8, 8, 9, 12] 12 0 := smallProof [8, 8, 9, 12] [[36, 8, 30, 7, 31, 6, 32, 5], [37, 2, 35, 1, 33, 4, 34, 3], [12, 26, 13, 28, 11, 27, 9, 29, 10], [21, 19, 20, 17, 22, 18, 24, 16, 23, 14, 25, 15]] (by decide +kernel)
theorem b_8_8_9 : Box4 [8, 8, 9] 9 1 := by
 apply pushBox b_8_8_9_9
 apply pushBox b_8_8_9_10
 apply pushBox b_8_8_9_11
 apply pushBox b_8_8_9_12
 exact stopBox
theorem b_8_8_10_10 : Box4 [8, 8, 10, 10] 10 0 := smallProof [8, 8, 10, 10] [[35, 8, 29, 7, 30, 6, 31, 5], [36, 2, 34, 1, 32, 4, 33, 3], [10, 28, 9, 26, 11, 27, 13, 24, 12, 25], [20, 18, 19, 16, 21, 17, 23, 14, 22, 15]] (by decide +kernel)
theorem b_8_8_10_11 : Box4 [8, 8, 10, 11] 11 0 := smallProof [8, 8, 10, 11] [[36, 8, 30, 7, 31, 6, 32, 5], [37, 2, 35, 1, 33, 4, 34, 3], [11, 28, 10, 29, 9, 25, 13, 26, 12, 27], [21, 17, 20, 18, 19, 14, 24, 15, 23, 16, 22]] (by decide +kernel)
theorem b_8_8_10_12 : Box4 [8, 8, 10, 12] 12 0 := smallProof [8, 8, 10, 12] [[37, 8, 31, 7, 32, 6, 33, 5], [38, 2, 36, 1, 34, 4, 35, 3], [12, 26, 13, 28, 11, 27, 9, 30, 10, 29], [22, 18, 21, 19, 20, 15, 25, 14, 23, 17, 24, 16]] (by decide +kernel)
theorem b_8_8_10 : Box4 [8, 8, 10] 10 1 := by
 apply pushBox b_8_8_10_10
 apply pushBox b_8_8_10_11
 apply pushBox b_8_8_10_12
 exact stopBox
theorem b_8_8_11_11 : Box4 [8, 8, 11, 11] 11 0 := smallProof [8, 8, 11, 11] [[37, 8, 31, 7, 32, 6, 33, 5], [38, 2, 36, 1, 34, 4, 35, 3], [11, 29, 10, 30, 9, 26, 14, 27, 13, 28, 12], [22, 18, 21, 19, 20, 15, 25, 16, 24, 17, 23]] (by decide +kernel)
theorem b_8_8_11_12 : Box4 [8, 8, 11, 12] 12 0 := smallProof [8, 8, 11, 12] [[38, 8, 32, 7, 33, 6, 34, 5], [39, 2, 37, 1, 35, 4, 36, 3], [12, 28, 13, 27, 14, 31, 9, 30, 10, 29, 11], [23, 19, 22, 20, 21, 16, 26, 15, 24, 18, 25, 17]] (by decide +kernel)
theorem b_8_8_11 : Box4 [8, 8, 11] 11 1 := by
 apply pushBox b_8_8_11_11
 apply pushBox b_8_8_11_12
 exact stopBox
theorem b_8_8_12_12 : Box4 [8, 8, 12, 12] 12 0 := smallProof [8, 8, 12, 12] [[39, 8, 33, 7, 34, 6, 35, 5], [40, 2, 38, 1, 36, 4, 37, 3], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_8_8_12 : Box4 [8, 8, 12] 12 1 := by
 apply pushBox b_8_8_12_12
 exact stopBox
theorem b_8_8 : Box4 [8, 8] 8 2 := by
 apply pushBox b_8_8_8
 apply pushBox b_8_8_9
 apply pushBox b_8_8_10
 apply pushBox b_8_8_11
 apply pushBox b_8_8_12
 exact stopBox
theorem b_7_11_11_11 : Box4 [7, 11, 11, 11] 11 0 := smallProof [7, 11, 11, 11] [[40, 1, 39, 2, 38, 3, 37], [33, 7, 32, 8, 31, 4, 36, 5, 35, 6, 34], [11, 29, 10, 30, 9, 26, 14, 27, 13, 28, 12], [22, 18, 21, 19, 20, 15, 25, 16, 24, 17, 23]] (by decide +kernel)
theorem b_7_11_11_12 : Box4 [7, 11, 11, 12] 12 0 := smallProof [7, 11, 11, 12] [[41, 1, 40, 2, 39, 3, 38], [34, 7, 33, 8, 32, 4, 37, 5, 36, 6, 35], [12, 28, 13, 27, 14, 31, 9, 30, 10, 29, 11], [23, 19, 22, 20, 21, 16, 26, 15, 24, 18, 25, 17]] (by decide +kernel)
theorem b_7_11_11 : Box4 [7, 11, 11] 11 1 := by
 apply pushBox b_7_11_11_11
 apply pushBox b_7_11_11_12
 exact stopBox
theorem b_7_11_12_12 : Box4 [7, 11, 12, 12] 12 0 := smallProof [7, 11, 12, 12] [[42, 1, 41, 2, 40, 3, 39], [35, 7, 34, 8, 33, 4, 38, 5, 37, 6, 36], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_7_11_12 : Box4 [7, 11, 12] 12 1 := by
 apply pushBox b_7_11_12_12
 exact stopBox
theorem b_7_11 : Box4 [7, 11] 11 2 := by
 apply pushBox b_7_11_11
 apply pushBox b_7_11_12
 exact stopBox
end Spider.Pack
