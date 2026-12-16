import Basics
namespace Cover
def rules9 (f : Nat) : Test := if f == 36 then nineT 0 else alpha 0 3
set_option maxRecDepth 30000
set_option maxHeartbeats 0
def t9 : Tree :=
 (.cut 8 6
 (.cut 8 4
 (.cut 8 3
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.cut 7 3
 (.cut 7 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,7,8,1,2,3,4,5,6] 1))
 (.cut 6 3
 (.cut 6 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,6,7,1,2,3,4,5,8] 1))
 (.cut 5 3
 (.cut 5 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,5,6,1,2,3,4,7,8] 1))
 (.cut 4 3
 (.cut 4 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,4,5,1,2,3,6,7,8] 1))
 (.cut 3 3
 (.cut 3 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,3,4,1,2,5,6,7,8] 1))
 (.cut 2 3
 (.cut 2 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,2,3,1,4,5,6,7,8] 1))
 (.cut 1 3
 (.cut 1 2
 (.leaf [0,1,2,3,4,5,6,7,8] 36)
 (.leaf [0,1,2,3,4,5,6,7,8] 1))
 (.leaf [0,1,2,3,4,5,6,7,8] 36)))))))))
 (.cut 7 4
 (.cut 7 3
 (.cut 8 5
 (.leaf [0,1,8,2,3,4,5,6,7] 1)
 (.cut 7 2
 (.leaf [8,0,1,2,3,4,5,6,7] 36)
 (.leaf [0,7,8,1,2,3,4,5,6] 1)))
 (.cut 6 3
 (.leaf [0,7,8,1,2,3,4,5,6] 1)
 (.cut 5 3
 (.leaf [0,6,8,1,2,3,4,5,7] 1)
 (.cut 4 3
 (.leaf [0,5,8,1,2,3,4,6,7] 1)
 (.cut 3 3
 (.leaf [0,4,8,1,2,3,5,6,7] 1)
 (.cut 2 3
 (.leaf [0,3,8,1,2,4,5,6,7] 1)
 (.cut 1 3
 (.leaf [0,2,8,1,3,4,5,6,7] 1)
 (.cut 0 3
 (.leaf [0,1,8,2,3,4,5,6,7] 1)
 (.leaf [8,0,1,2,3,4,5,6,7] 36)))))))))
 (.leaf [0,7,8,1,2,3,4,5,6] 1)))
 (.leaf [0,1,8,2,3,4,5,6,7] 1))
theorem check9 : verify 9 rules9 t9 (fun _ => (2,12)) = true := by decide +kernel
#print axioms check9
end Cover
