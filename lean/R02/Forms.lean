import Basics
namespace Cover
open Test E
set_option maxHeartbeats 5000000

-- R=3021 d=+-+0 u=----
def F6_1_0 := start false false (v 2) (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1))
def F6_1_0P := start false false (v 2) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)))
def F6_1_1 := start false false (v 3) (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2)))
def F6_1_1P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5)))
def F6_1_2 := start false true (v 4) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (v 5))
def F6_1_2P := start false false (v 4) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3))))
def F6_1_3 := start true true (v 5) (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (half (v 4)))
def F6_1_3P := start true false (v 5) (sub (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3)))) (ceilE (v 4))))
def F6_1 := both (alpha 0 2) (allT [F6_1_0,F6_1_1,F6_1_2,F6_1_3])
def F6_1P := both (alpha 0 2) (allT [F6_1_0P,F6_1_1P,F6_1_2P,F6_1_3P])

-- R=201 d=+-0 u=---
def F6_2_0 := start false false (v 3) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (v 5)) (c 1))
def F6_2_0P := start false false (v 3) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)))
def F6_2_1 := start false false (v 4) (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (half (v 3)))
def F6_2_1P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)))
def F6_2_2 := start true true (v 5) (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (ceilE (v 4)))
def F6_2_2P := start true false (v 5) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3)))) (half (v 4))))
def F6_2 := both (alpha 0 3) (allT [F6_2_0,F6_2_1,F6_2_2])
def F6_2P := both (alpha 0 3) (allT [F6_2_0P,F6_2_1P,F6_2_2P])

-- R=3012 d=+--0 u=----
def F6_3_0 := start false false (v 2) (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1))
def F6_3_0P := start false false (v 2) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)))
def F6_3_1 := start false false (v 3) (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2)))
def F6_3_1P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5)))
def F6_3_2 := start false false (v 4) (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (ceilE (v 3)))
def F6_3_2P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)))
def F6_3_3 := start true true (v 5) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4)))
def F6_3_3P := start true false (v 5) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (half (v 3)))) (half (v 4))))
def F6_3 := both (alpha 0 2) (allT [F6_3_0,F6_3_1,F6_3_2,F6_3_3])
def F6_3P := both (alpha 0 2) (allT [F6_3_0P,F6_3_1P,F6_3_2P,F6_3_3P])

-- R=210 d=++0 u=--0
def F6_4_0 := start false false (v 3) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (v 5)) (c 2))
def F6_4_0P := start false false (v 3) (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)))
def F6_4_1 := start false true (v 4) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (v 5)) (c 1))
def F6_4_1P := start false false (v 4) (sub (plus (plus (c 0) (v 4)) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3))))
def F6_4_2 := start true false (sub (v 5) (c 1)) (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4)))
def F6_4_2P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (ceilE (v 3)))) (ceilE (v 4))))
def F6_4 := both (alpha 0 3) (allT [F6_4_0,F6_4_1,F6_4_2])
def F6_4P := both (alpha 0 3) (allT [F6_4_0P,F6_4_1P,F6_4_2P])

-- R=40132 d=++--0 u=-1-0-
def F6_5_0 := start false false (v 1) (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1))
def F6_5_0P := start false false (v 1) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)))
def F6_5_1 := start false false (sub (v 2) (c 1)) (plus (sub (plus (c 0) (plus (c 0) (ceilE (v 0)))) (ceilE (v 1))) (c 1))
def F6_5_1P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))))
def F6_5_2 := start false false (v 3) (plus (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1))
def F6_5_2P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5)))
def F6_5_3 := start false true (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5)) (c 1))
def F6_5_3P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))))
def F6_5_4 := start true true (v 5) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (half (v 4)))
def F6_5_4P := start true false (v 5) (sub (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3)))) (half (sub (v 4) (c 1)))))
def F6_5 := both (alpha 0 1) (allT [F6_5_0,F6_5_1,F6_5_2,F6_5_3,F6_5_4])
def F6_5P := both (alpha 0 1) (allT [F6_5_0P,F6_5_1P,F6_5_2P,F6_5_3P,F6_5_4P])

-- R=40123 d=----0 u=0----
def F6_6_0 := start false false (sub (v 1) (c 1)) (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 1))
def F6_6_0P := start false false (sub (v 1) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5))) (plus (c 0) (v 5))))
def F6_6_1 := start false false (v 2) (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1)))
def F6_6_1P := start false false (v 2) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (v 5)))
def F6_6_2 := start false false (v 3) (sub (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1))
def F6_6_2P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5)))
def F6_6_3 := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1))
def F6_6_3P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)))
def F6_6_4 := start true true (v 5) (sub (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))
def F6_6_4P := start true false (v 5) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3)))) (half (v 4))))
def F6_6 := both (alpha 0 1) (allT [F6_6_0,F6_6_1,F6_6_2,F6_6_3,F6_6_4])
def F6_6P := both (alpha 0 1) (allT [F6_6_0P,F6_6_1P,F6_6_2P,F6_6_3P,F6_6_4P])

-- R=3120 d=---0 u=2310
def F6_7_0 := start false false (sub (v 2) (c 1)) (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 4))
def F6_7_0P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_7_1 := start false true (sub (v 3) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 5))
def F6_7_1P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_7_2 := start false true (sub (v 4) (c 1)) (plus (sub (plus (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (half (v 3))) (v 5)) (c 2))
def F6_7_2P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_7_3 := start true false (sub (v 5) (c 1)) (plus (sub (sub (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 3))
def F6_7_3P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_7 := both (alpha 0 2) (allT [F6_7_0,F6_7_1,F6_7_2,F6_7_3])
def F6_7P := both (alpha 0 2) (allT [F6_7_0P,F6_7_1P,F6_7_2P,F6_7_3P])

-- R=120 d=-+0 u=1-0
def F6_8_0 := start false false (sub (v 3) (c 1)) (sub (plus (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 4)) (v 5)) (c 3))
def F6_8_0P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1)))))
def F6_8_1 := start false false (v 4) (sub (plus (sub (sub (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (ceilE (v 3))) (v 5)) (c 1))
def F6_8_1P := start false false (v 4) (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1)))))
def F6_8_2 := start true false (sub (v 5) (c 1)) (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 1))
def F6_8_2P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (ceilE (v 4))))
def F6_8 := both (alpha 0 3) (allT [F6_8_0,F6_8_1,F6_8_2])
def F6_8P := both (alpha 0 3) (allT [F6_8_0P,F6_8_1P,F6_8_2P])

-- R=3201 d=---0 u=01--
def F6_9_0 := start false false (sub (v 2) (c 1)) (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 1))
def F6_9_0P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (c 0) (v 5))))
def F6_9_1 := start false false (sub (v 3) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 2))
def F6_9_1P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (c 0) (v 4)) (v 5))))
def F6_9_2 := start false false (v 4) (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) (half (v 3)))
def F6_9_2P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (v 4)) (v 5)))
def F6_9_3 := start true true (v 5) (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))
def F6_9_3P := start true false (v 5) (sub (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (v 4))))
def F6_9 := both (alpha 0 2) (allT [F6_9_0,F6_9_1,F6_9_2,F6_9_3])
def F6_9P := both (alpha 0 2) (allT [F6_9_0P,F6_9_1P,F6_9_2P,F6_9_3P])

-- R=40123 d=+-+-0 u=--0--
def F6_10_0 := start false false (v 1) (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1))
def F6_10_0P := start false false (v 1) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)))
def F6_10_1 := start false false (v 2) (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1)))
def F6_10_1P := start false false (v 2) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5)))
def F6_10_2 := start false false (sub (v 3) (c 1)) (sub (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (half (v 2)))
def F6_10_2P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (v 4)) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2))))
def F6_10_3 := start false false (v 4) (plus (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1))
def F6_10_3P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (ceilE (sub (v 3) (c 1)))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (v 4)) (v 5)))
def F6_10_4 := start true true (v 5) (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4)))
def F6_10_4P := start true false (v 5) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (ceilE (sub (v 3) (c 1))))) (half (v 4))))
def F6_10 := both (alpha 0 1) (allT [F6_10_0,F6_10_1,F6_10_2,F6_10_3,F6_10_4])
def F6_10P := both (alpha 0 1) (allT [F6_10_0P,F6_10_1P,F6_10_2P,F6_10_3P,F6_10_4P])

-- R=210 d=--0 u=102
def F6_11_0 := start false false (sub (v 3) (c 1)) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 5)) (c 3))
def F6_11_0P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_11_1 := start false true (sub (v 4) (c 1)) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (half (v 3))) (v 5)) (c 1))
def F6_11_1P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_11_2 := start true false (sub (v 5) (c 1)) (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 4))
def F6_11_2P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 3)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_11 := both (alpha 0 3) (allT [F6_11_0,F6_11_1,F6_11_2])
def F6_11P := both (alpha 0 3) (allT [F6_11_0P,F6_11_1P,F6_11_2P])

-- R=40132 d=--+-0 u=0-21-
def F6_12_0 := start false false (sub (v 1) (c 1)) (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 1))
def F6_12_0P := start false false (sub (v 1) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (c 0) (v 5))))
def F6_12_1 := start false false (v 2) (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1)))
def F6_12_1P := start false false (v 2) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5)))
def F6_12_2 := start false false (sub (v 3) (c 1)) (plus (sub (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (half (v 2))) (c 2))
def F6_12_2P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 3)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (c 0) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2))))
def F6_12_3 := start false true (sub (v 4) (c 1)) (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5))
def F6_12_3P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (ceilE (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (sub (v 4) (c 1))) (v 5))))
def F6_12_4 := start true true (v 5) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (half (v 4)))
def F6_12_4P := start true false (v 5) (sub (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (ceilE (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_12 := both (alpha 0 1) (allT [F6_12_0,F6_12_1,F6_12_2,F6_12_3,F6_12_4])
def F6_12P := both (alpha 0 1) (allT [F6_12_0P,F6_12_1P,F6_12_2P,F6_12_3P,F6_12_4P])

-- R=40132 d=+---0 u=---01
def F6_13_0 := start false false (v 1) (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 2))
def F6_13_0P := start false false (v 1) (sub (plus (c 0) (sub (v 5) (c 1))) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)))
def F6_13_1 := start false false (v 2) (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1)))
def F6_13_1P := start false false (v 2) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1))))
def F6_13_2 := start false false (v 3) (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2)))
def F6_13_2P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1))))
def F6_13_3 := start false true (sub (v 4) (c 1)) (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (v 5)) (c 1))
def F6_13_3P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_13_4 := start true false (sub (v 5) (c 1)) (plus (sub (sub (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4))) (c 2))
def F6_13_4P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (v 2)) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (half (v 2)))) (half (v 3)))) (half (sub (v 4) (c 1)))))
def F6_13 := both (alpha 0 1) (allT [F6_13_0,F6_13_1,F6_13_2,F6_13_3,F6_13_4])
def F6_13P := both (alpha 0 1) (allT [F6_13_0P,F6_13_1P,F6_13_2P,F6_13_3P,F6_13_4P])

-- R=40123 d=----0 u=0---1
def F6_14_0 := start false false (sub (v 1) (c 1)) (sub (plus (sub (c 0) (plus (c 0) (ceilE (v 0)))) (v 5)) (c 2))
def F6_14_0P := start false false (sub (v 1) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_14_1 := start false false (v 2) (sub (plus (c 0) (plus (c 0) (half (v 0)))) (half (v 1)))
def F6_14_1P := start false false (v 2) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1)))) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1))))
def F6_14_2 := start false false (v 3) (sub (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1))
def F6_14_2P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2))) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1))))
def F6_14_3 := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (ceilE (v 3))) (c 1))
def F6_14_3P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1)))) (c 1)) (plus (plus (plus (c 0) (v 3)) (v 4)) (sub (v 5) (c 1))))
def F6_14_4 := start true false (sub (v 5) (c 1)) (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (ceilE (v 3))) (half (v 4))) (c 1))
def F6_14_4P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 1) (c 1))) (v 2)) (v 3)) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (v 4)) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (half (sub (v 1) (c 1))))) (half (v 2)))) (half (v 3)))) (half (v 4))))
def F6_14 := both (alpha 0 1) (allT [F6_14_0,F6_14_1,F6_14_2,F6_14_3,F6_14_4])
def F6_14P := both (alpha 0 1) (allT [F6_14_0P,F6_14_1P,F6_14_2P,F6_14_3P,F6_14_4P])

-- R=3201 d=++-0 u=----
def F6_15_0 := start false false (v 2) (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (v 5)) (c 1))
def F6_15_0P := start false false (v 2) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)))
def F6_15_1 := start false false (v 3) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (v 4)) (v 5)) (c 1))
def F6_15_1P := start false false (v 3) (sub (plus (plus (c 0) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2))))
def F6_15_2 := start false false (v 4) (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (half (v 2))) (half (v 3)))
def F6_15_2P := start false false (v 4) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (ceilE (v 3))) (plus (plus (c 0) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 2)) (v 3)) (v 4)) (v 5)))
def F6_15_3 := start true true (v 5) (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (ceilE (v 2))) (half (v 3))) (ceilE (v 4)))
def F6_15_3P := start true false (v 5) (sub (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (v 2)))) (ceilE (v 3)))) (half (v 4))))
def F6_15 := both (alpha 0 2) (allT [F6_15_0,F6_15_1,F6_15_2,F6_15_3])
def F6_15P := both (alpha 0 2) (allT [F6_15_0P,F6_15_1P,F6_15_2P,F6_15_3P])

-- R=3210 d=---0 u=0132
def F6_16_0 := start false false (sub (v 2) (c 1)) (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (v 5)) (c 2))
def F6_16_0P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_16_1 := start false false (sub (v 3) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (v 4)) (v 5)) (c 4))
def F6_16_1P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_16_2 := start false true (sub (v 4) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (half (v 2))) (ceilE (v 3))) (v 5)) (c 5))
def F6_16_2P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_16_3 := start true false (sub (v 5) (c 1)) (plus (sub (sub (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 5))
def F6_16_3P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (half (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_16 := both (alpha 0 2) (allT [F6_16_0,F6_16_1,F6_16_2,F6_16_3])
def F6_16P := both (alpha 0 2) (allT [F6_16_0P,F6_16_1P,F6_16_2P,F6_16_3P])

-- R=0231 d=+--0 u=1302
def F6_17_0 := start false false (sub (v 2) (c 1)) (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (c 1))
def F6_17_0P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1)))
def F6_17_1 := start false false (sub (v 3) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (v 4)) (v 5)) (c 5))
def F6_17_1P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_17_2 := start false false (sub (v 4) (c 1)) (sub (plus (sub (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (half (v 3))) (v 5)) (c 1))
def F6_17_2P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1))))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_17_3 := start true false (sub (v 5) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1)))) (ceilE (v 2))) (ceilE (v 3))) (ceilE (v 4))) (c 3))
def F6_17_3P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 0)) (v 1))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 0))) (half (v 1)))) (c 1))) (ceilE (sub (v 2) (c 1))))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_17 := both (alpha 0 2) (allT [F6_17_0,F6_17_1,F6_17_2,F6_17_3])
def F6_17P := both (alpha 0 2) (allT [F6_17_0P,F6_17_1P,F6_17_2P,F6_17_3P])

-- R=210 d=--0 u=021
def F6_18_0 := start false false (sub (v 3) (c 1)) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (v 5)) (c 2))
def F6_18_0P := start false false (sub (v 3) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 1)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (c 0) (sub (v 5) (c 1)))))
def F6_18_1 := start false true (sub (v 4) (c 1)) (plus (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (half (v 3))) (v 5)) (c 3))
def F6_18_1P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 3)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (sub (v 4) (c 1))) (sub (v 5) (c 1)))))
def F6_18_2 := start true false (sub (v 5) (c 1)) (plus (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 0))) (ceilE (v 1))) (ceilE (v 2)))) (ceilE (v 3))) (ceilE (v 4))) (c 3))
def F6_18_2P := start true false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 0)) (v 1)) (v 2))) (c 2)) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (plus (c 0) (sub (v 3) (c 1))) (sub (v 4) (c 1))) (sub (v 5) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 0))) (half (v 1))) (half (v 2)))) (c 1))) (half (sub (v 3) (c 1))))) (half (sub (v 4) (c 1)))))
def F6_18 := both (alpha 0 3) (allT [F6_18_0,F6_18_1,F6_18_2])
def F6_18P := both (alpha 0 3) (allT [F6_18_0P,F6_18_1P,F6_18_2P])

-- R=40123 d=++-+0 u=-0-1-
def F6_19_0 := start false false (v 1) (sub (plus (sub (c 0) (plus (c 0) (half (v 0)))) (v 5)) (c 1))
def F6_19_0P := start false false (v 1) (sub (plus (c 0) (v 5)) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1)))
def F6_19_1 := start false false (sub (v 2) (c 1)) (sub (plus (c 0) (plus (c 0) (ceilE (v 0)))) (ceilE (v 1)))
def F6_19_1P := start false false (sub (v 2) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1))))
def F6_19_2 := start false false (v 3) (plus (sub (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (ceilE (v 2))) (c 1))
def F6_19_2P := start false false (v 3) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1)))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5)))
def F6_19_3 := start false false (sub (v 4) (c 1)) (sub (plus (plus (plus (c 0) (plus (c 0) (ceilE (v 0)))) (half (v 1))) (ceilE (v 2))) (half (v 3)))
def F6_19_3P := start false false (sub (v 4) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (c 0) (v 0))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 1)) (sub (v 2) (c 1))) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (plus (c 0) (v 3)) (sub (v 4) (c 1))) (v 5))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3))))
def F6_19_4 := start true true (v 5) (plus (sub (plus (plus (plus (plus (c 0) (plus (c 0) (half (v 0)))) (ceilE (v 1))) (half (v 2))) (half (v 3))) (ceilE (v 4))) (c 1))
def F6_19_4P := start true false (v 5) (sub (plus (plus (c 0) (sub (v 4) (c 1))) (v 5)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (c 0) (half (v 0)))) (c 1))) (ceilE (v 1)))) (ceilE (sub (v 2) (c 1))))) (half (v 3)))) (ceilE (sub (v 4) (c 1)))))
def F6_19 := both (alpha 0 1) (allT [F6_19_0,F6_19_1,F6_19_2,F6_19_3,F6_19_4])
def F6_19P := both (alpha 0 1) (allT [F6_19_0P,F6_19_1P,F6_19_2P,F6_19_3P,F6_19_4P])
def rules6 (f : Nat) : Test :=
 match f with
 | 1 => F6_1
 | 2 => F6_2
 | 3 => F6_3
 | 4 => F6_4
 | 5 => F6_5
 | 6 => F6_6
 | 7 => F6_7
 | 8 => F6_8
 | 9 => F6_9
 | 10 => F6_10
 | 11 => F6_11
 | 12 => F6_12
 | 13 => F6_13
 | 14 => F6_14
 | 15 => F6_15
 | 16 => F6_16
 | 17 => F6_17
 | 18 => F6_18
 | 19 => F6_19
 | 30 => same 0 6
 | 32 => doubleT 0 6
 | 33 => packet 0 6 1
 | 34 => packet 0 6 2
 | 35 => packet 0 6 3
 | _ => no
def rules6P (f : Nat) : Test :=
 match f with
 | 1 => F6_1P
 | 2 => F6_2P
 | 3 => F6_3P
 | 4 => F6_4P
 | 5 => F6_5P
 | 6 => F6_6P
 | 7 => F6_7P
 | 8 => F6_8P
 | 9 => F6_9P
 | 10 => F6_10P
 | 11 => F6_11P
 | 12 => F6_12P
 | 13 => F6_13P
 | 14 => F6_14P
 | 15 => F6_15P
 | 16 => F6_16P
 | 17 => F6_17P
 | 18 => F6_18P
 | 19 => F6_19P
 | 30 => same 0 6
 | 32 => doubleT 0 6
 | 33 => packet 0 6 1
 | 34 => packet 0 6 2
 | 35 => packet 0 6 3
 | _ => no

-- R=3021 d=+-+0 u=----
def F10_1_0 := start false false (v 6) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (v 9)) (c 1))
def F10_1_0P := start false false (v 6) (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)))
def F10_1_1 := start false false (v 7) (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (half (v 6)))
def F10_1_1P := start false false (v 7) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (v 8)) (v 9)))
def F10_1_2 := start false true (v 8) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (v 9))
def F10_1_2P := start false false (v 8) (sub (plus (plus (c 0) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (half (v 7))))
def F10_1_3 := start true true (v 9) (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (ceilE (v 7))) (half (v 8)))
def F10_1_3P := start true false (v 9) (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (half (v 7)))) (ceilE (v 8))))
def F10_1 := both (alpha 3 3) (allT [F10_1_0,F10_1_1,F10_1_2,F10_1_3])
def F10_1P := both (alpha 3 3) (allT [F10_1_0P,F10_1_1P,F10_1_2P,F10_1_3P])

-- R=40132 d=++--0 u=-1-0-
def F10_5_0 := start false false (v 5) (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (v 9)) (c 1))
def F10_5_0P := start false false (v 5) (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1)))
def F10_5_1 := start false false (sub (v 6) (c 1)) (plus (sub (plus (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (ceilE (v 5))) (c 1))
def F10_5_1P := start false false (sub (v 6) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 2)) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5))))
def F10_5_2 := start false false (v 7) (plus (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (c 1))
def F10_5_2P := start false false (v 7) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9)))
def F10_5_3 := start false true (sub (v 8) (c 1)) (sub (sub (plus (plus (plus (plus (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (half (v 5))) (ceilE (v 6))) (ceilE (v 7))) (v 9)) (c 1))
def F10_5_3P := start false false (sub (v 8) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1))))) (half (v 7))) (plus (plus (c 0) (sub (v 8) (c 1))) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 5)) (sub (v 6) (c 1))) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (sub (v 8) (c 1))) (v 9))))
def F10_5_4 := start true true (v 9) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (half (v 8)))
def F10_5_4P := start true false (v 9) (sub (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (sub (v 6) (c 1))))) (half (v 7)))) (half (sub (v 8) (c 1)))))
def F10_5 := both (alpha 3 2) (allT [F10_5_0,F10_5_1,F10_5_2,F10_5_3,F10_5_4])
def F10_5P := both (alpha 3 2) (allT [F10_5_0P,F10_5_1P,F10_5_2P,F10_5_3P,F10_5_4P])

-- R=3201 d=---0 u=01--
def F10_9_0 := start false false (sub (v 6) (c 1)) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (v 9)) (c 1))
def F10_9_0P := start false false (sub (v 6) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (plus (c 0) (v 9))))
def F10_9_1 := start false false (sub (v 7) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (v 8)) (v 9)) (c 2))
def F10_9_1P := start false false (sub (v 7) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9))) (plus (plus (c 0) (v 8)) (v 9))))
def F10_9_2 := start false false (v 8) (sub (sub (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (half (v 6))) (half (v 7)))
def F10_9_2P := start false false (v 8) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1)))) (plus (plus (c 0) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (v 8)) (v 9)))
def F10_9_3 := start true true (v 9) (sub (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (ceilE (v 8))) (c 1))
def F10_9_3P := start true false (v 9) (sub (plus (plus (plus (c 0) (sub (v 7) (c 1))) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1))))) (half (v 8))))
def F10_9 := both (alpha 3 3) (allT [F10_9_0,F10_9_1,F10_9_2,F10_9_3])
def F10_9P := both (alpha 3 3) (allT [F10_9_0P,F10_9_1P,F10_9_2P,F10_9_3P])

-- R=3210 d=---0 u=0132
def F10_16_0 := start false false (sub (v 6) (c 1)) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (v 9)) (c 2))
def F10_16_0P := start false false (sub (v 6) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (c 0) (sub (v 9) (c 1)))))
def F10_16_1 := start false false (sub (v 7) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (v 8)) (v 9)) (c 4))
def F10_16_1P := start false false (sub (v 7) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 2)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (c 0) (sub (v 8) (c 1))) (sub (v 9) (c 1)))))
def F10_16_2 := start false true (sub (v 8) (c 1)) (plus (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (half (v 6))) (ceilE (v 7))) (v 9)) (c 5))
def F10_16_2P := start false false (sub (v 8) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1)))) (plus (plus (c 0) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 4)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (plus (c 0) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))))
def F10_16_3 := start true false (sub (v 9) (c 1)) (plus (sub (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (ceilE (v 6))) (ceilE (v 7))) (ceilE (v 8))) (c 5))
def F10_16_3P := start true false (sub (v 9) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 3)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (sub (v 7) (c 1))) (sub (v 8) (c 1))) (sub (v 9) (c 1)))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (half (sub (v 6) (c 1))))) (half (sub (v 7) (c 1))))) (half (sub (v 8) (c 1)))))
def F10_16 := both (alpha 3 3) (allT [F10_16_0,F10_16_1,F10_16_2,F10_16_3])
def F10_16P := both (alpha 3 3) (allT [F10_16_0P,F10_16_1P,F10_16_2P,F10_16_3P])

-- R=43021 d=++-+0 u=-----
def F10_20_0 := start false false (v 5) (sub (plus (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (v 9)) (c 1))
def F10_20_0P := start false false (v 5) (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1)))
def F10_20_1 := start false false (v 6) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (v 8)) (v 9)) (c 1))
def F10_20_1P := start false false (v 6) (sub (plus (plus (c 0) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5))))
def F10_20_2 := start false false (v 7) (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (half (v 5))) (half (v 6)))
def F10_20_2P := start false false (v 7) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (plus (c 0) (v 5)) (v 6)) (v 7)) (v 8)) (v 9)))
def F10_20_3 := start false true (v 8) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (ceilE (v 7))) (v 9))
def F10_20_3P := start false false (v 8) (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6)))) (half (v 7))))
def F10_20_4 := start true true (v 9) (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (half (v 8)))
def F10_20_4P := start true false (v 9) (sub (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (ceilE (v 5)))) (ceilE (v 6)))) (half (v 7)))) (ceilE (v 8))))
def F10_20 := both (alpha 3 2) (allT [F10_20_0,F10_20_1,F10_20_2,F10_20_3,F10_20_4])
def F10_20P := both (alpha 3 2) (allT [F10_20_0P,F10_20_1P,F10_20_2P,F10_20_3P,F10_20_4P])

-- R=3201 d=+++0 u=--0-
def F10_21_0 := start false false (v 6) (sub (plus (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (v 9)) (c 1))
def F10_21_0P := start false false (v 6) (sub (plus (c 0) (v 9)) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1)))
def F10_21_1 := start false false (v 7) (sub (plus (plus (sub (sub (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (v 8)) (v 9)) (c 2))
def F10_21_1P := start false false (v 7) (sub (plus (plus (c 0) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6))))
def F10_21_2 := start false false (sub (v 8) (c 1)) (sub (sub (plus (c 0) (plus (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4))) (ceilE (v 5)))) (ceilE (v 6))) (ceilE (v 7)))
def F10_21_2P := start false false (sub (v 8) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (plus (c 0) (v 3)) (v 4)) (v 5))) (c 1)) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (plus (plus (c 0) (v 6)) (v 7)) (sub (v 8) (c 1))) (v 9))) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (ceilE (v 7))))
def F10_21_3 := start true true (v 9) (plus (sub (sub (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (ceilE (v 6))) (half (v 7))) (ceilE (v 8))) (c 1))
def F10_21_3P := start true false (v 9) (sub (plus (plus (plus (c 0) (v 7)) (sub (v 8) (c 1))) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (plus (c 0) (half (v 3))) (half (v 4))) (half (v 5)))) (c 1))) (ceilE (v 6)))) (ceilE (v 7)))) (ceilE (sub (v 8) (c 1)))))
def F10_21 := both (alpha 3 3) (allT [F10_21_0,F10_21_1,F10_21_2,F10_21_3])
def F10_21P := both (alpha 3 3) (allT [F10_21_0P,F10_21_1P,F10_21_2P,F10_21_3P])

-- R=43012 d=----0 u=01---
def F10_22_0 := start false false (sub (v 5) (c 1)) (sub (plus (sub (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (v 9)) (c 1))
def F10_22_0P := start false false (sub (v 5) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (plus (c 0) (v 9))))
def F10_22_1 := start false false (sub (v 6) (c 1)) (sub (plus (plus (sub (sub (c 0) (plus (plus (c 0) (ceilE (v 3))) (ceilE (v 4)))) (half (v 5))) (v 8)) (v 9)) (c 2))
def F10_22_1P := start false false (sub (v 6) (c 1)) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1)))) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (c 1)) (sub (plus (plus (plus (c 0) (plus (plus (c 0) (v 3)) (v 4))) (c 2)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9))) (plus (plus (c 0) (v 8)) (v 9))))
def F10_22_2 := start false false (v 7) (sub (sub (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (half (v 5))) (half (v 6)))
def F10_22_2P := start false false (v 7) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1)))) (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (plus (c 0) (sub (v 5) (c 1))) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9)))
def F10_22_3 := start false false (v 8) (sub (sub (sub (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (half (v 6))) (ceilE (v 7))) (c 1))
def F10_22_3P := start false false (v 8) (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1))))) (half (v 7))) (plus (plus (c 0) (v 8)) (v 9))) (c 1)) (plus (plus (plus (plus (c 0) (sub (v 6) (c 1))) (v 7)) (v 8)) (v 9)))
def F10_22_4 := start true true (v 9) (sub (sub (sub (plus (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (ceilE (v 5))) (ceilE (v 6))) (ceilE (v 7))) (ceilE (v 8))) (c 2))
def F10_22_4P := start true false (v 9) (sub (plus (plus (plus (c 0) (v 7)) (v 8)) (v 9)) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (plus (plus (c 0) (half (v 3))) (half (v 4)))) (c 1))) (half (sub (v 5) (c 1))))) (half (sub (v 6) (c 1))))) (half (v 7)))) (half (v 8))))
def F10_22 := both (alpha 3 2) (allT [F10_22_0,F10_22_1,F10_22_2,F10_22_3,F10_22_4])
def F10_22P := both (alpha 3 2) (allT [F10_22_0P,F10_22_1P,F10_22_2P,F10_22_3P,F10_22_4P])
def rules10 (f : Nat) : Test :=
 if f == 36 then nineT 1 else both (alpha 0 3) <|
 match f with
 | 1 => F10_1
 | 5 => F10_5
 | 9 => F10_9
 | 16 => F10_16
 | 20 => F10_20
 | 21 => F10_21
 | 22 => F10_22
 | 30 => same 3 7
 | 32 => doubleT 3 7
 | 31 => width 3 7
 | 33 => packet 3 7 1
 | 34 => packet 3 7 2
 | 35 => packet 3 7 3
 | _ => no
def rules10P (f : Nat) : Test :=
 if f == 36 then nineT 1 else both (alpha 0 3) <|
 match f with
 | 1 => F10_1P
 | 5 => F10_5P
 | 9 => F10_9P
 | 16 => F10_16P
 | 20 => F10_20P
 | 21 => F10_21P
 | 22 => F10_22P
 | 30 => same 3 7
 | 32 => doubleT 3 7
 | 31 => width 3 7
 | 33 => packet 3 7 1
 | 34 => packet 3 7 2
 | 35 => packet 3 7 3
 | _ => no
end Cover
