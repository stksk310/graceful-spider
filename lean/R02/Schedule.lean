import Main
namespace Spider
open Cover E Test

structure Schedule where
 R : List Nat
 d : List Int
 u : List (Option Nat)

def valid (n : Nat) (q : Schedule) : Bool :=
 let m := q.R.length
 let r := q.u.filterMap id
 decide (0 < m ∧ m < n ∧ n-m ≤ 3) &&
 q.R.isPerm (List.range m) && q.u.length == m &&
 r.isPerm (List.range r.length) &&
 q.d.length == m && q.d.getLast? == some 0 &&
 q.d.dropLast.all (fun v => v == 1 || v == -1)

def addE (l : List E) := l.foldl plus (c 0)

-- R03, chapter 2 §3. Evaluate the suffix equations using the schedule alone.
def steps (s n : Nat) (q : Schedule) : Test :=
 let m := q.R.length
 let k := n-m
 let base := spanE s k
 let w := (List.range m).map fun i =>
    let y := v (s+k+i)
    if (q.u.getD i none).isSome then sub y (c 1) else y
 let Q := fun j => addE (w.drop j)
 let init := addE [addE (base.map half),c 1]
 let left := fun i => (List.range i).foldl (fun l j =>
    let a := w.getD j (c 0)
    addE [l, if q.d.getD j 0 == 1 then ceilE a else half a]) init
 both (alpha s k) (allT ((List.range m).map fun i =>
   let qr := Q (q.R.getD i 0)
   let first := match q.u.getD i none with
     | none => qr
     | some t => sub (addE [addE base,c (1 + t : Nat), Q 0]) qr
   let p := if q.d.getD i 0 == -1 then sub (sub (plus (left i) (Q i)) (c 1)) first
            else sub first (left i)
   start (i+1 == m) false (w.getD i (c 0)) p))

def block (s n : Nat) (y : X) := (List.range n).map fun i => y (s+i)
inductive Ready (s n : Nat) (y : X) : Prop
 | schedule (q : Schedule) : valid n q = true → (steps s n q).holds y → Ready s n y
 | constant : (same s n).holds y → Ready s n y
 | narrow : n = 7 → (width s n).holds y → Ready s n y
 | even : (doubleT s n).holds y → Ready s n y
 | packetT (k : Nat) : 1 ≤ k → k ≤ 3 → (packet s n k).holds y → Ready s n y

