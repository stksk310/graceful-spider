import Tails
namespace Spider.Pack
open Fusion Equal
def val (m s i x : Int) := s+(i+1)*m-x
def rev (k i : Int) := k-1-i
def line (k m s i : Int) : Bag → Bag
 | [] => []
 | x::l => val m s i x :: line k m s (rev k i) l

theorem lineSize (k m s i : Int) (l : Bag) : (line k m s i l).length=l.length := by
 induction l generalizing i with
 | nil => rfl
 | cons _ _ ih => simp [line,ih]

theorem hasV {k m s i x : Int} {l : Bag} (hi : 0≤i ∧ i<k) (hx : x ∈ l) :
 ∃ j, 0≤j ∧ j<k ∧ val m s i x ∈ line k m s j l := by
 induction l with
 | nil => contradiction
 | cons a l ih =>
   rcases List.mem_cons.mp hx with rfl|e
   · exact ⟨i,hi.1,hi.2,.head _⟩
   obtain ⟨j,b,c,d⟩ := ih e
   refine ⟨rev k j,by unfold rev;omega,by unfold rev;omega,?_⟩
   rw [line,show rev k (rev k j)=j by unfold rev;omega]
   exact .tail _ d

theorem crossCode {k m i d a b : Int} (s : Int) (hi : ok k m i d)
 (hd : 0<d) (_hab : a≤b) (he : b-a=m-d) :
 dist (val m s i a) (val m s (rev k i) b) = code m (cell true k m i d) := by
 unfold ok at hi
 have hb : if k ≤ i+i+1 then k*m ≤ i*m+i*m+m else i*m+i*m+m+m ≤ k*m := by
   split
   · have t := Int.mul_le_mul_of_nonneg_right (show k ≤ i+i+1 by omega) (show 0≤m by omega)
     simpa only [Int.add_mul,Int.one_mul] using t
   · have t := Int.mul_le_mul_of_nonneg_right (show i+i+1+1 ≤ k by omega) (show 0≤m by omega)
     simpa only [Int.add_mul,Int.one_mul] using t
 have tm : (2:Int)*m = m+m := by omega
 simp [dist,val,rev,code,cell,show d≠0 by omega,Int.sub_mul,Int.add_mul]
 split at hb <;> (repeat' split) <;> simp only [Int.sub_mul,Int.add_mul,Int.one_mul,tm] <;> omega

theorem hasD {k m i d : Int} (s : Int) {a : Int} {l : Bag} (hi : ok k m i d)
 (hd : 0<d) (hx : m-d ∈ walk a l) :
 ∃ j, 0≤j ∧ j<k ∧ code m (cell true k m i d) ∈
 walk (val m s j a) (line k m s (rev k j) l) := by
 induction l generalizing a with
 | nil => contradiction
 | cons b l ih =>
   rw [walk] at hx
   have u := hi.1
   have v := hi.2.1
   rcases List.mem_cons.mp hx with e|e
   · by_cases h : a≤b
     · refine ⟨i,u,v,?_⟩
       rw [line,walk,
         crossCode s hi hd h (by unfold dist at e;split at e <;> omega)]
       exact .head _
     · have w := crossCode s hi hd (show b≤a by omega) (by unfold dist at e;split at e <;> omega)
       refine ⟨rev k i,by unfold rev;omega,by unfold rev;omega,?_⟩
       rw [show rev k (rev k i)=i by unfold rev;omega,line,walk,← w]
       apply List.mem_cons.mpr;left;unfold dist;split <;> split <;> omega
   obtain ⟨j,b1,c,g⟩ := ih e
   refine ⟨rev k j,by unfold rev;omega,by unfold rev;omega,?_⟩
   rw [show rev k (rev k j)=j by unfold rev;omega,line,walk]
   exact .tail _ g
end Spider.Pack
