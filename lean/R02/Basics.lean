import Cover
namespace Cover
open E Test
def yes := le (c 0) (c 0)
def no := le (c 1) (c 0)
def allT (ts : List Test) := ts.foldr both yes
def someT (ts : List Test) := ts.foldr either no
def eqT (a b : E) := both (le a b) (le b a)
def ltT (a b : E) := le (plus a (c 1)) b
def avoids (a : E) (j : Int) := either (ltT a (c j)) (ltT (c j) a)
def exc : List (Int × Int × Int) :=
 [(2,2,2),(2,2,3),(2,2,4),(2,2,6),(2,3,3),(2,4,4),(3,3,3),(3,4,4),(4,4,4),(4,4,5),(4,4,6)]
def alpha (s k : Nat) : Test :=
 let a := v s
 let b := v (s+1)
 let d := v (s+2)
 match k with
 | 1 => yes
 | 2 => either (avoids a 2) (avoids b 2)
 | 3 => allT (exc.map fun (i,j,l) =>
   let skipT := fun x y z => either (avoids a x) (either (avoids b y) (avoids d z))
   allT [skipT i j l,skipT i l j,skipT j i l,skipT j l i,skipT l i j,skipT l j i])
 | _ => no
def spanE (s n : Nat) := (List.range n).map fun i => v (s+i)
def sumE (es : List E) := es.foldr plus (c 0)
def ceilE (e : E) := half (plus e (c 1))
def cutE (s n : Nat) := sumE ((spanE s n).map half)
def same (s n : Nat) := allT ((spanE s n).map (eqT (v s)))
def packet (s n k : Nat) := allT [alpha s k,same (s+k) (n-k),ltT (cutE s k) (v (s+k))]
def width (s n : Nat) :=
 let es := spanE s n
 allT (es.map fun a => allT (es.map fun b => le a (plus b (c 1))))
def doubleT (s n : Nat) :=
 both (allT ((spanE s (n-4)).map fun a => le a (c 3)))
 (someT ((List.range n).map fun j =>
    allT (((List.range n).erase j).map fun i =>
     let a := v (s+i)
     eqT a (plus (half a) (half a)))))
def nineT (s : Nat) :=
 let es := spanE s 9
 someT [allT (es.map fun a => le a (c 3)),
        allT (es.map fun a => either (eqT a (c 2)) (eqT a (c 4))),
        both (allT (es.tail.map fun a => eqT a (c 4))) (le (v s) (c 6)),
        both (allT (es.tail.map fun a => eqT a (c 2))) (eqT (v s) (c 6))]
end Cover
