import Boxes
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 8000
theorem b_3_5_5_5 : Box4 [3, 5, 5, 5] 5 0 := smallProof [3, 5, 5, 5] [[18, 1, 17], [15, 2, 16, 4, 13], [5, 12, 6, 14, 3], [10, 7, 11, 9, 8]] (by decide +kernel)
theorem b_3_5_5_6 : Box4 [3, 5, 5, 6] 6 0 := smallProof [3, 5, 5, 6] [[19, 1, 18], [15, 2, 13, 3, 17], [16, 4, 12, 5, 14], [6, 11, 7, 10, 8, 9]] (by decide +kernel)
theorem b_3_5_5_7 : Box4 [3, 5, 5, 7] 7 0 := smallProof [3, 5, 5, 7] [[20, 1, 19], [16, 2, 14, 3, 18], [17, 4, 13, 5, 15], [7, 12, 6, 10, 9, 11, 8]] (by decide +kernel)
theorem b_3_5_5_8 : Box4 [3, 5, 5, 8] 8 0 := smallProof [3, 5, 5, 8] [[21, 1, 20], [17, 2, 15, 3, 19], [18, 4, 14, 5, 16], [8, 11, 9, 10, 6, 13, 7, 12]] (by decide +kernel)
theorem b_3_5_5_9 : Box4 [3, 5, 5, 9] 9 0 := smallProof [3, 5, 5, 9] [[22, 1, 21], [18, 2, 16, 3, 20], [19, 4, 15, 5, 17], [9, 11, 10, 13, 8, 12, 6, 14, 7]] (by decide +kernel)
theorem b_3_5_5_10 : Box4 [3, 5, 5, 10] 10 0 := smallProof [3, 5, 5, 10] [[23, 1, 22], [19, 2, 17, 3, 21], [20, 4, 16, 5, 18], [10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] (by decide +kernel)
theorem b_3_5_5_11 : Box4 [3, 5, 5, 11] 11 0 := smallProof [3, 5, 5, 11] [[24, 1, 23], [20, 2, 18, 3, 22], [21, 4, 17, 5, 19], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6, 16]] (by decide +kernel)
theorem b_3_5_5_12 : Box4 [3, 5, 5, 12] 12 0 := smallProof [3, 5, 5, 12] [[25, 1, 24], [21, 2, 19, 3, 23], [22, 4, 18, 5, 20], [12, 11, 13, 10, 14, 9, 15, 8, 16, 7, 17, 6]] (by decide +kernel)
theorem b_3_5_5 : Box4 [3, 5, 5] 5 1 := by
 apply pushBox b_3_5_5_5
 apply pushBox b_3_5_5_6
 apply pushBox b_3_5_5_7
 apply pushBox b_3_5_5_8
 apply pushBox b_3_5_5_9
 apply pushBox b_3_5_5_10
 apply pushBox b_3_5_5_11
 apply pushBox b_3_5_5_12
 exact stopBox
theorem b_3_5_6_6 : Box4 [3, 5, 6, 6] 6 0 := smallProof [3, 5, 6, 6] [[20, 1, 17], [18, 3, 16, 2, 19], [6, 13, 5, 14, 4, 15], [12, 7, 11, 8, 10, 9]] (by decide +kernel)
theorem b_3_5_6_7 : Box4 [3, 5, 6, 7] 7 0 := smallProof [3, 5, 6, 7] [[20, 1, 18], [21, 3, 17, 4, 19], [16, 5, 15, 6, 14, 2], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_3_5_6_8 : Box4 [3, 5, 6, 8] 8 0 := smallProof [3, 5, 6, 8] [[21, 1, 19], [22, 3, 18, 4, 20], [17, 5, 16, 6, 15, 2], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_5_6_9 : Box4 [3, 5, 6, 9] 9 0 := smallProof [3, 5, 6, 9] [[22, 1, 20], [23, 3, 19, 4, 21], [18, 5, 17, 6, 16, 2], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_5_6_10 : Box4 [3, 5, 6, 10] 10 0 := smallProof [3, 5, 6, 10] [[23, 1, 21], [24, 3, 20, 4, 22], [19, 5, 18, 6, 17, 2], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_5_6_11 : Box4 [3, 5, 6, 11] 11 0 := smallProof [3, 5, 6, 11] [[24, 1, 22], [25, 3, 21, 4, 23], [20, 5, 19, 6, 18, 2], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_5_6_12 : Box4 [3, 5, 6, 12] 12 0 := smallProof [3, 5, 6, 12] [[25, 1, 23], [26, 3, 22, 4, 24], [21, 5, 20, 6, 19, 2], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_5_6 : Box4 [3, 5, 6] 6 1 := by
 apply pushBox b_3_5_6_6
 apply pushBox b_3_5_6_7
 apply pushBox b_3_5_6_8
 apply pushBox b_3_5_6_9
 apply pushBox b_3_5_6_10
 apply pushBox b_3_5_6_11
 apply pushBox b_3_5_6_12
 exact stopBox
theorem b_3_5_7_7 : Box4 [3, 5, 7, 7] 7 0 := smallProof [3, 5, 7, 7] [[20, 2, 21], [22, 1, 18, 3, 19], [14, 6, 15, 5, 16, 4, 17], [7, 13, 8, 12, 9, 11, 10]] (by decide +kernel)
theorem b_3_5_7_8 : Box4 [3, 5, 7, 8] 8 0 := smallProof [3, 5, 7, 8] [[21, 2, 22], [23, 1, 19, 3, 20], [15, 6, 16, 5, 17, 4, 18], [8, 13, 7, 14, 10, 11, 9, 12]] (by decide +kernel)
theorem b_3_5_7_9 : Box4 [3, 5, 7, 9] 9 0 := smallProof [3, 5, 7, 9] [[22, 2, 23], [24, 1, 20, 3, 21], [16, 6, 17, 5, 18, 4, 19], [9, 14, 8, 15, 7, 11, 12, 10, 13]] (by decide +kernel)
theorem b_3_5_7_10 : Box4 [3, 5, 7, 10] 10 0 := smallProof [3, 5, 7, 10] [[23, 2, 24], [25, 1, 21, 3, 22], [17, 6, 18, 5, 19, 4, 20], [10, 12, 11, 14, 9, 13, 7, 16, 8, 15]] (by decide +kernel)
theorem b_3_5_7_11 : Box4 [3, 5, 7, 11] 11 0 := smallProof [3, 5, 7, 11] [[24, 2, 25], [26, 1, 22, 3, 23], [18, 6, 19, 5, 20, 4, 21], [11, 13, 12, 15, 9, 14, 10, 17, 7, 16, 8]] (by decide +kernel)
theorem b_3_5_7_12 : Box4 [3, 5, 7, 12] 12 0 := smallProof [3, 5, 7, 12] [[25, 2, 26], [27, 1, 23, 3, 24], [19, 6, 20, 5, 21, 4, 22], [12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] (by decide +kernel)
theorem b_3_5_7 : Box4 [3, 5, 7] 7 1 := by
 apply pushBox b_3_5_7_7
 apply pushBox b_3_5_7_8
 apply pushBox b_3_5_7_9
 apply pushBox b_3_5_7_10
 apply pushBox b_3_5_7_11
 apply pushBox b_3_5_7_12
 exact stopBox
theorem b_3_5_8_8 : Box4 [3, 5, 8, 8] 8 0 := smallProof [3, 5, 8, 8] [[22, 2, 23], [24, 1, 20, 3, 21], [16, 7, 17, 6, 18, 5, 19, 4], [8, 15, 9, 14, 10, 13, 11, 12]] (by decide +kernel)
theorem b_3_5_8_9 : Box4 [3, 5, 8, 9] 9 0 := smallProof [3, 5, 8, 9] [[23, 2, 24], [25, 1, 21, 3, 22], [17, 7, 18, 6, 19, 5, 20, 4], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_5_8_10 : Box4 [3, 5, 8, 10] 10 0 := smallProof [3, 5, 8, 10] [[24, 2, 25], [26, 1, 22, 3, 23], [18, 7, 19, 6, 20, 5, 21, 4], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_5_8_11 : Box4 [3, 5, 8, 11] 11 0 := smallProof [3, 5, 8, 11] [[25, 2, 26], [27, 1, 23, 3, 24], [19, 7, 20, 6, 21, 5, 22, 4], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_5_8_12 : Box4 [3, 5, 8, 12] 12 0 := smallProof [3, 5, 8, 12] [[26, 2, 27], [28, 1, 24, 3, 25], [20, 7, 21, 6, 22, 5, 23, 4], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_5_8 : Box4 [3, 5, 8] 8 1 := by
 apply pushBox b_3_5_8_8
 apply pushBox b_3_5_8_9
 apply pushBox b_3_5_8_10
 apply pushBox b_3_5_8_11
 apply pushBox b_3_5_8_12
 exact stopBox
theorem b_3_5_9_9 : Box4 [3, 5, 9, 9] 9 0 := smallProof [3, 5, 9, 9] [[24, 2, 25], [26, 1, 22, 3, 23], [18, 7, 17, 5, 19, 6, 21, 4, 20], [9, 16, 8, 14, 10, 15, 12, 13, 11]] (by decide +kernel)
theorem b_3_5_9_10 : Box4 [3, 5, 9, 10] 10 0 := smallProof [3, 5, 9, 10] [[25, 2, 26], [27, 1, 23, 3, 24], [19, 7, 18, 5, 20, 6, 22, 4, 21], [10, 16, 9, 17, 8, 13, 12, 14, 11, 15]] (by decide +kernel)
theorem b_3_5_9_11 : Box4 [3, 5, 9, 11] 11 0 := smallProof [3, 5, 9, 11] [[26, 2, 27], [28, 1, 24, 3, 25], [20, 7, 19, 5, 21, 6, 23, 4, 22], [11, 15, 12, 14, 13, 18, 8, 17, 9, 16, 10]] (by decide +kernel)
theorem b_3_5_9_12 : Box4 [3, 5, 9, 12] 12 0 := smallProof [3, 5, 9, 12] [[27, 2, 28], [29, 1, 25, 3, 26], [21, 7, 20, 5, 22, 6, 24, 4, 23], [12, 14, 13, 16, 11, 15, 9, 17, 10, 19, 8, 18]] (by decide +kernel)
theorem b_3_5_9 : Box4 [3, 5, 9] 9 1 := by
 apply pushBox b_3_5_9_9
 apply pushBox b_3_5_9_10
 apply pushBox b_3_5_9_11
 apply pushBox b_3_5_9_12
 exact stopBox
theorem b_3_5_10_10 : Box4 [3, 5, 10, 10] 10 0 := smallProof [3, 5, 10, 10] [[26, 2, 27], [28, 1, 24, 3, 25], [20, 8, 19, 6, 21, 7, 23, 4, 22, 5], [10, 18, 9, 16, 11, 17, 13, 14, 12, 15]] (by decide +kernel)
theorem b_3_5_10_11 : Box4 [3, 5, 10, 11] 11 0 := smallProof [3, 5, 10, 11] [[27, 2, 28], [29, 1, 25, 3, 26], [21, 8, 20, 6, 22, 7, 24, 4, 23, 5], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_5_10_12 : Box4 [3, 5, 10, 12] 12 0 := smallProof [3, 5, 10, 12] [[28, 2, 29], [30, 1, 26, 3, 27], [22, 8, 21, 6, 23, 7, 25, 4, 24, 5], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_5_10 : Box4 [3, 5, 10] 10 1 := by
 apply pushBox b_3_5_10_10
 apply pushBox b_3_5_10_11
 apply pushBox b_3_5_10_12
 exact stopBox
theorem b_3_5_11_11 : Box4 [3, 5, 11, 11] 11 0 := smallProof [3, 5, 11, 11] [[28, 2, 29], [30, 1, 26, 3, 27], [22, 7, 21, 8, 20, 4, 25, 5, 24, 6, 23], [11, 18, 10, 19, 9, 15, 14, 16, 13, 17, 12]] (by decide +kernel)
theorem b_3_5_11_12 : Box4 [3, 5, 11, 12] 12 0 := smallProof [3, 5, 11, 12] [[29, 2, 30], [31, 1, 27, 3, 28], [23, 7, 22, 8, 21, 4, 26, 5, 25, 6, 24], [12, 16, 13, 15, 14, 19, 9, 20, 11, 17, 10, 18]] (by decide +kernel)
theorem b_3_5_11 : Box4 [3, 5, 11] 11 1 := by
 apply pushBox b_3_5_11_11
 apply pushBox b_3_5_11_12
 exact stopBox
theorem b_3_5_12_12 : Box4 [3, 5, 12, 12] 12 0 := smallProof [3, 5, 12, 12] [[30, 2, 31], [32, 1, 28, 3, 29], [24, 8, 23, 9, 22, 5, 27, 4, 25, 7, 26, 6], [12, 20, 11, 21, 10, 17, 15, 16, 13, 19, 14, 18]] (by decide +kernel)
theorem b_3_5_12 : Box4 [3, 5, 12] 12 1 := by
 apply pushBox b_3_5_12_12
 exact stopBox
theorem b_3_5 : Box4 [3, 5] 5 2 := by
 apply pushBox b_3_5_5
 apply pushBox b_3_5_6
 apply pushBox b_3_5_7
 apply pushBox b_3_5_8
 apply pushBox b_3_5_9
 apply pushBox b_3_5_10
 apply pushBox b_3_5_11
 apply pushBox b_3_5_12
 exact stopBox
theorem b_5_8_8_8 : Box4 [5, 8, 8, 8] 8 0 := smallProof [5, 8, 8, 8] [[29, 1, 28, 2, 27], [24, 5, 23, 6, 26, 3, 25, 4], [8, 21, 7, 22, 10, 19, 9, 20], [16, 13, 15, 14, 18, 11, 17, 12]] (by decide +kernel)
theorem b_5_8_8_9 : Box4 [5, 8, 8, 9] 9 0 := smallProof [5, 8, 8, 9] [[30, 1, 29, 2, 28], [25, 5, 24, 6, 27, 3, 26, 4], [9, 21, 10, 20, 7, 23, 8, 22], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_5_8_8_10 : Box4 [5, 8, 8, 10] 10 0 := smallProof [5, 8, 8, 10] [[31, 1, 30, 2, 29], [26, 5, 25, 6, 28, 3, 27, 4], [10, 21, 9, 22, 8, 23, 7, 24], [18, 12, 19, 11, 20, 15, 16, 14, 17, 13]] (by decide +kernel)
theorem b_5_8_8_11 : Box4 [5, 8, 8, 11] 11 0 := smallProof [5, 8, 8, 11] [[31, 3, 26, 4, 30], [32, 2, 27, 6, 23, 8, 28, 1], [29, 5, 24, 10, 22, 9, 25, 7], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_5_8_8_12 : Box4 [5, 8, 8, 12] 12 0 := smallProof [5, 8, 8, 12] [[32, 3, 27, 4, 31], [33, 2, 28, 6, 24, 8, 29, 1], [30, 5, 25, 10, 23, 9, 26, 7], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_5_8_8 : Box4 [5, 8, 8] 8 1 := by
 apply pushBox b_5_8_8_8
 apply pushBox b_5_8_8_9
 apply pushBox b_5_8_8_10
 apply pushBox b_5_8_8_11
 apply pushBox b_5_8_8_12
 exact stopBox
theorem b_5_8_9_9 : Box4 [5, 8, 9, 9] 9 0 := smallProof [5, 8, 9, 9] [[30, 1, 29, 2, 28], [9, 21, 10, 20, 7, 23, 8, 22], [31, 6, 24, 5, 25, 4, 26, 3, 27], [17, 12, 18, 11, 19, 15, 14, 16, 13]] (by decide +kernel)
theorem b_5_8_9_10 : Box4 [5, 8, 9, 10] 10 0 := smallProof [5, 8, 9, 10] [[32, 1, 31, 2, 30], [27, 5, 26, 6, 29, 3, 28, 4], [10, 22, 11, 24, 9, 23, 7, 25, 8], [19, 13, 20, 12, 21, 16, 17, 15, 18, 14]] (by decide +kernel)
theorem b_5_8_9_11 : Box4 [5, 8, 9, 11] 11 0 := smallProof [5, 8, 9, 11] [[33, 2, 28, 4, 31], [30, 5, 24, 6, 27, 7, 29, 1], [32, 3, 26, 10, 22, 9, 23, 8, 25], [11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] (by decide +kernel)
theorem b_5_8_9_12 : Box4 [5, 8, 9, 12] 12 0 := smallProof [5, 8, 9, 12] [[34, 2, 29, 4, 32], [31, 5, 25, 6, 28, 7, 30, 1], [33, 3, 27, 10, 23, 9, 24, 8, 26], [12, 22, 11, 20, 13, 21, 15, 19, 14, 17, 16, 18]] (by decide +kernel)
theorem b_5_8_9 : Box4 [5, 8, 9] 9 1 := by
 apply pushBox b_5_8_9_9
 apply pushBox b_5_8_9_10
 apply pushBox b_5_8_9_11
 apply pushBox b_5_8_9_12
 exact stopBox
theorem b_5_8_10_10 : Box4 [5, 8, 10, 10] 10 0 := smallProof [5, 8, 10, 10] [[33, 1, 32, 2, 31], [28, 5, 27, 6, 30, 3, 29, 4], [10, 22, 11, 24, 9, 23, 7, 26, 8, 25], [20, 12, 21, 14, 19, 13, 17, 16, 18, 15]] (by decide +kernel)
theorem b_5_8_10_11 : Box4 [5, 8, 10, 11] 11 0 := smallProof [5, 8, 10, 11] [[34, 1, 33, 2, 32], [29, 5, 28, 6, 31, 3, 30, 4], [11, 23, 10, 24, 9, 25, 8, 26, 7, 27], [21, 12, 22, 14, 19, 13, 20, 16, 17, 15, 18]] (by decide +kernel)
theorem b_5_8_10_12 : Box4 [5, 8, 10, 12] 12 0 := smallProof [5, 8, 10, 12] [[35, 2, 30, 4, 33], [32, 5, 26, 6, 29, 7, 31, 1], [34, 3, 28, 9, 27, 10, 25, 11, 24, 8], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_5_8_10 : Box4 [5, 8, 10] 10 1 := by
 apply pushBox b_5_8_10_10
 apply pushBox b_5_8_10_11
 apply pushBox b_5_8_10_12
 exact stopBox
theorem b_5_8_11_11 : Box4 [5, 8, 11, 11] 11 0 := smallProof [5, 8, 11, 11] [[35, 1, 34, 2, 33], [30, 5, 29, 6, 32, 3, 31, 4], [11, 24, 12, 26, 9, 25, 10, 28, 7, 27, 8], [22, 13, 23, 15, 20, 14, 21, 17, 18, 16, 19]] (by decide +kernel)
theorem b_5_8_11_12 : Box4 [5, 8, 11, 12] 12 0 := smallProof [5, 8, 11, 12] [[36, 1, 31, 4, 33], [32, 6, 27, 10, 24, 11, 26, 8], [34, 3, 28, 9, 25, 5, 29, 7, 30, 2, 35], [12, 23, 13, 22, 14, 21, 15, 20, 16, 19, 17, 18]] (by decide +kernel)
theorem b_5_8_11 : Box4 [5, 8, 11] 11 1 := by
 apply pushBox b_5_8_11_11
 apply pushBox b_5_8_11_12
 exact stopBox
theorem b_5_8_12_12 : Box4 [5, 8, 12, 12] 12 0 := smallProof [5, 8, 12, 12] [[37, 1, 36, 2, 35], [32, 5, 31, 6, 34, 3, 33, 4], [12, 25, 11, 26, 10, 27, 9, 28, 8, 29, 7, 30], [24, 13, 23, 14, 22, 15, 21, 16, 20, 17, 19, 18]] (by decide +kernel)
theorem b_5_8_12 : Box4 [5, 8, 12] 12 1 := by
 apply pushBox b_5_8_12_12
 exact stopBox
theorem b_5_8 : Box4 [5, 8] 8 2 := by
 apply pushBox b_5_8_8
 apply pushBox b_5_8_9
 apply pushBox b_5_8_10
 apply pushBox b_5_8_11
 apply pushBox b_5_8_12
 exact stopBox
theorem b_7_10_10_10 : Box4 [7, 10, 10, 10] 10 0 := smallProof [7, 10, 10, 10] [[37, 1, 36, 2, 35, 3, 34], [30, 8, 29, 6, 31, 7, 33, 4, 32, 5], [10, 28, 9, 26, 11, 27, 13, 24, 12, 25], [20, 18, 19, 16, 21, 17, 23, 14, 22, 15]] (by decide +kernel)
theorem b_7_10_10_11 : Box4 [7, 10, 10, 11] 11 0 := smallProof [7, 10, 10, 11] [[38, 1, 37, 2, 36, 3, 35], [31, 8, 30, 6, 32, 7, 34, 4, 33, 5], [11, 28, 10, 29, 9, 25, 13, 26, 12, 27], [21, 17, 20, 18, 19, 14, 24, 15, 23, 16, 22]] (by decide +kernel)
theorem b_7_10_10_12 : Box4 [7, 10, 10, 12] 12 0 := smallProof [7, 10, 10, 12] [[39, 1, 38, 2, 37, 3, 36], [32, 8, 31, 6, 33, 7, 35, 4, 34, 5], [12, 26, 13, 28, 11, 27, 9, 30, 10, 29], [22, 18, 21, 19, 20, 15, 25, 14, 23, 17, 24, 16]] (by decide +kernel)
theorem b_7_10_10 : Box4 [7, 10, 10] 10 1 := by
 apply pushBox b_7_10_10_10
 apply pushBox b_7_10_10_11
 apply pushBox b_7_10_10_12
 exact stopBox
theorem b_7_10_11_11 : Box4 [7, 10, 11, 11] 11 0 := smallProof [7, 10, 11, 11] [[39, 1, 38, 2, 37, 3, 36], [32, 8, 31, 6, 33, 7, 35, 4, 34, 5], [11, 29, 10, 30, 9, 26, 14, 27, 13, 28, 12], [22, 18, 21, 19, 20, 15, 25, 16, 24, 17, 23]] (by decide +kernel)
theorem b_7_10_11_12 : Box4 [7, 10, 11, 12] 12 0 := smallProof [7, 10, 11, 12] [[40, 1, 39, 2, 38, 3, 37], [33, 8, 32, 6, 34, 7, 36, 4, 35, 5], [12, 28, 13, 27, 14, 31, 9, 30, 10, 29, 11], [23, 19, 22, 20, 21, 16, 26, 15, 24, 18, 25, 17]] (by decide +kernel)
theorem b_7_10_11 : Box4 [7, 10, 11] 11 1 := by
 apply pushBox b_7_10_11_11
 apply pushBox b_7_10_11_12
 exact stopBox
theorem b_7_10_12_12 : Box4 [7, 10, 12, 12] 12 0 := smallProof [7, 10, 12, 12] [[41, 1, 40, 2, 39, 3, 38], [34, 8, 33, 6, 35, 7, 37, 4, 36, 5], [12, 28, 13, 27, 14, 31, 9, 32, 11, 29, 10, 30], [24, 16, 25, 15, 26, 19, 21, 20, 23, 17, 22, 18]] (by decide +kernel)
theorem b_7_10_12 : Box4 [7, 10, 12] 12 1 := by
 apply pushBox b_7_10_12_12
 exact stopBox
theorem b_7_10 : Box4 [7, 10] 10 2 := by
 apply pushBox b_7_10_10
 apply pushBox b_7_10_11
 apply pushBox b_7_10_12
 exact stopBox
theorem b_12_12_12_12 : Box4 [12, 12, 12, 12] 12 0 := smallProof [12, 12, 12, 12] [[12, 37, 11, 38, 10, 39, 9, 40, 8, 41, 7, 42], [24, 25, 23, 26, 22, 27, 21, 28, 20, 29, 19, 30], [36, 13, 35, 14, 34, 15, 33, 16, 32, 17, 31, 18], [48, 1, 47, 2, 46, 3, 45, 4, 44, 5, 43, 6]] (by decide +kernel)
theorem b_12_12_12 : Box4 [12, 12, 12] 12 1 := by
 apply pushBox b_12_12_12_12
 exact stopBox
theorem b_12_12 : Box4 [12, 12] 12 2 := by
 apply pushBox b_12_12_12
 exact stopBox
end Spider.Pack
