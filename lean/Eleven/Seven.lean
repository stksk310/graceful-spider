import Eleven.SevenBlk0
import Eleven.SevenBlk1
import Eleven.SevenBlk2
import Eleven.SevenBlk3
import Eleven.SevenBlk4
import Eleven.SevenBlk5
import Eleven.SevenBlk6
import Eleven.SevenBlk7
import Eleven.SevenBlk8
import Eleven.SevenBlk9
import Eleven.SevenBlk10
import Eleven.SevenBlk11
import Eleven.SevenDirect
/- Generated file. Every seven legs with lengths from 2 to 20 have a graceful labeling with hub label 0. -/
namespace Spider11.Enum
open Spider Spider.Pack Spider11.Lane
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def Key (n : Nat) : Prop := ∀ a b c d e f g : Nat, c ≤ d → b ≤ c → a ≤ b → d < 32 → e < 32 → f < 32 →
  n = d+32*(e+32*(f+32*g)) → G tab miss a b c d e f g

theorem key_of {l : List (Nat × List Nat)} (h : blocks tab miss l = true) : ∀ n ∈ l.map Prod.fst, Key n := by
  intro n hn a b c d e f g hc hb ha hd he hf e'
  exact blocks_ok h hc hb ha hd he hf (e' ▸ hn)

theorem key_app {l m : List Nat} (h : ∀ n ∈ l, Key n) (k : ∀ n ∈ m, Key n) : ∀ n ∈ l ++ m, Key n := by
  intro n hn
  exact (List.mem_append.mp hn).elim (h n) (k n)

def desc (n : Nat) : List Nat := (List.range (n+1)).reverse
theorem mem_desc {i n : Nat} (h : i ≤ n) : i ∈ desc n :=
  List.mem_reverse.mpr (List.mem_range.mpr (by omega))
def allKeys : List Nat :=
  (desc 18).flatMap fun g => (desc g).flatMap fun f => (desc f).flatMap fun e => (desc e).map fun d =>
    d+32*(e+32*(f+32*g))

def ks0 : List Nat := bl0.map Prod.fst ++ (bl1.map Prod.fst ++ (bl2.map Prod.fst ++ (bl3.map Prod.fst ++ (bl4.map Prod.fst ++ (bl5.map Prod.fst ++ (bl6.map Prod.fst ++ (bl7.map Prod.fst ++ (bl8.map Prod.fst ++ (bl9.map Prod.fst ++ ([]))))))))))
theorem kk0 : ∀ n ∈ ks0, Key n := (key_app (key_of ok0) (key_app (key_of ok1) (key_app (key_of ok2) (key_app (key_of ok3) (key_app (key_of ok4) (key_app (key_of ok5) (key_app (key_of ok6) (key_app (key_of ok7) (key_app (key_of ok8) (key_app (key_of ok9) (by simp)))))))))))
def ks1 : List Nat := bl10.map Prod.fst ++ (bl11.map Prod.fst ++ (bl12.map Prod.fst ++ (bl13.map Prod.fst ++ (bl14.map Prod.fst ++ (bl15.map Prod.fst ++ (bl16.map Prod.fst ++ (bl17.map Prod.fst ++ (bl18.map Prod.fst ++ (bl19.map Prod.fst ++ ([]))))))))))
theorem kk1 : ∀ n ∈ ks1, Key n := (key_app (key_of ok10) (key_app (key_of ok11) (key_app (key_of ok12) (key_app (key_of ok13) (key_app (key_of ok14) (key_app (key_of ok15) (key_app (key_of ok16) (key_app (key_of ok17) (key_app (key_of ok18) (key_app (key_of ok19) (by simp)))))))))))
def ks2 : List Nat := bl20.map Prod.fst ++ (bl21.map Prod.fst ++ (bl22.map Prod.fst ++ (bl23.map Prod.fst ++ (bl24.map Prod.fst ++ (bl25.map Prod.fst ++ (bl26.map Prod.fst ++ (bl27.map Prod.fst ++ (bl28.map Prod.fst ++ (bl29.map Prod.fst ++ ([]))))))))))
theorem kk2 : ∀ n ∈ ks2, Key n := (key_app (key_of ok20) (key_app (key_of ok21) (key_app (key_of ok22) (key_app (key_of ok23) (key_app (key_of ok24) (key_app (key_of ok25) (key_app (key_of ok26) (key_app (key_of ok27) (key_app (key_of ok28) (key_app (key_of ok29) (by simp)))))))))))
def ks3 : List Nat := bl30.map Prod.fst ++ (bl31.map Prod.fst ++ (bl32.map Prod.fst ++ (bl33.map Prod.fst ++ (bl34.map Prod.fst ++ (bl35.map Prod.fst ++ (bl36.map Prod.fst ++ (bl37.map Prod.fst ++ (bl38.map Prod.fst ++ (bl39.map Prod.fst ++ ([]))))))))))
theorem kk3 : ∀ n ∈ ks3, Key n := (key_app (key_of ok30) (key_app (key_of ok31) (key_app (key_of ok32) (key_app (key_of ok33) (key_app (key_of ok34) (key_app (key_of ok35) (key_app (key_of ok36) (key_app (key_of ok37) (key_app (key_of ok38) (key_app (key_of ok39) (by simp)))))))))))
def ks4 : List Nat := bl40.map Prod.fst ++ (bl41.map Prod.fst ++ (bl42.map Prod.fst ++ (bl43.map Prod.fst ++ (bl44.map Prod.fst ++ (bl45.map Prod.fst ++ (bl46.map Prod.fst ++ (bl47.map Prod.fst ++ (bl48.map Prod.fst ++ (bl49.map Prod.fst ++ ([]))))))))))
theorem kk4 : ∀ n ∈ ks4, Key n := (key_app (key_of ok40) (key_app (key_of ok41) (key_app (key_of ok42) (key_app (key_of ok43) (key_app (key_of ok44) (key_app (key_of ok45) (key_app (key_of ok46) (key_app (key_of ok47) (key_app (key_of ok48) (key_app (key_of ok49) (by simp)))))))))))
def ks5 : List Nat := bl50.map Prod.fst ++ (bl51.map Prod.fst ++ (bl52.map Prod.fst ++ (bl53.map Prod.fst ++ (bl54.map Prod.fst ++ (bl55.map Prod.fst ++ (bl56.map Prod.fst ++ (bl57.map Prod.fst ++ (bl58.map Prod.fst ++ (bl59.map Prod.fst ++ ([]))))))))))
theorem kk5 : ∀ n ∈ ks5, Key n := (key_app (key_of ok50) (key_app (key_of ok51) (key_app (key_of ok52) (key_app (key_of ok53) (key_app (key_of ok54) (key_app (key_of ok55) (key_app (key_of ok56) (key_app (key_of ok57) (key_app (key_of ok58) (key_app (key_of ok59) (by simp)))))))))))
def ks6 : List Nat := bl60.map Prod.fst ++ (bl61.map Prod.fst ++ (bl62.map Prod.fst ++ (bl63.map Prod.fst ++ (bl64.map Prod.fst ++ (bl65.map Prod.fst ++ (bl66.map Prod.fst ++ (bl67.map Prod.fst ++ (bl68.map Prod.fst ++ (bl69.map Prod.fst ++ ([]))))))))))
theorem kk6 : ∀ n ∈ ks6, Key n := (key_app (key_of ok60) (key_app (key_of ok61) (key_app (key_of ok62) (key_app (key_of ok63) (key_app (key_of ok64) (key_app (key_of ok65) (key_app (key_of ok66) (key_app (key_of ok67) (key_app (key_of ok68) (key_app (key_of ok69) (by simp)))))))))))
def ks7 : List Nat := bl70.map Prod.fst ++ (bl71.map Prod.fst ++ (bl72.map Prod.fst ++ (bl73.map Prod.fst ++ (bl74.map Prod.fst ++ (bl75.map Prod.fst ++ (bl76.map Prod.fst ++ (bl77.map Prod.fst ++ (bl78.map Prod.fst ++ (bl79.map Prod.fst ++ ([]))))))))))
theorem kk7 : ∀ n ∈ ks7, Key n := (key_app (key_of ok70) (key_app (key_of ok71) (key_app (key_of ok72) (key_app (key_of ok73) (key_app (key_of ok74) (key_app (key_of ok75) (key_app (key_of ok76) (key_app (key_of ok77) (key_app (key_of ok78) (key_app (key_of ok79) (by simp)))))))))))
def ks8 : List Nat := bl80.map Prod.fst ++ (bl81.map Prod.fst ++ (bl82.map Prod.fst ++ (bl83.map Prod.fst ++ (bl84.map Prod.fst ++ (bl85.map Prod.fst ++ (bl86.map Prod.fst ++ (bl87.map Prod.fst ++ (bl88.map Prod.fst ++ (bl89.map Prod.fst ++ ([]))))))))))
theorem kk8 : ∀ n ∈ ks8, Key n := (key_app (key_of ok80) (key_app (key_of ok81) (key_app (key_of ok82) (key_app (key_of ok83) (key_app (key_of ok84) (key_app (key_of ok85) (key_app (key_of ok86) (key_app (key_of ok87) (key_app (key_of ok88) (key_app (key_of ok89) (by simp)))))))))))
def ks9 : List Nat := bl90.map Prod.fst ++ (bl91.map Prod.fst ++ (bl92.map Prod.fst ++ (bl93.map Prod.fst ++ (bl94.map Prod.fst ++ (bl95.map Prod.fst ++ (bl96.map Prod.fst ++ (bl97.map Prod.fst ++ (bl98.map Prod.fst ++ (bl99.map Prod.fst ++ ([]))))))))))
theorem kk9 : ∀ n ∈ ks9, Key n := (key_app (key_of ok90) (key_app (key_of ok91) (key_app (key_of ok92) (key_app (key_of ok93) (key_app (key_of ok94) (key_app (key_of ok95) (key_app (key_of ok96) (key_app (key_of ok97) (key_app (key_of ok98) (key_app (key_of ok99) (by simp)))))))))))
def ks10 : List Nat := bl100.map Prod.fst ++ (bl101.map Prod.fst ++ (bl102.map Prod.fst ++ (bl103.map Prod.fst ++ (bl104.map Prod.fst ++ (bl105.map Prod.fst ++ (bl106.map Prod.fst ++ (bl107.map Prod.fst ++ (bl108.map Prod.fst ++ (bl109.map Prod.fst ++ ([]))))))))))
theorem kk10 : ∀ n ∈ ks10, Key n := (key_app (key_of ok100) (key_app (key_of ok101) (key_app (key_of ok102) (key_app (key_of ok103) (key_app (key_of ok104) (key_app (key_of ok105) (key_app (key_of ok106) (key_app (key_of ok107) (key_app (key_of ok108) (key_app (key_of ok109) (by simp)))))))))))
def ks11 : List Nat := bl110.map Prod.fst ++ (bl111.map Prod.fst ++ (bl112.map Prod.fst ++ (bl113.map Prod.fst ++ (bl114.map Prod.fst ++ (bl115.map Prod.fst ++ (bl116.map Prod.fst ++ ([])))))))
theorem kk11 : ∀ n ∈ ks11, Key n := (key_app (key_of ok110) (key_app (key_of ok111) (key_app (key_of ok112) (key_app (key_of ok113) (key_app (key_of ok114) (key_app (key_of ok115) (key_app (key_of ok116) (by simp))))))))
def ks : List Nat := ks0 ++ (ks1 ++ (ks2 ++ (ks3 ++ (ks4 ++ (ks5 ++ (ks6 ++ (ks7 ++ (ks8 ++ (ks9 ++ (ks10 ++ (ks11 ++ ([]))))))))))))
theorem kk : ∀ n ∈ ks, Key n := (key_app kk0 (key_app kk1 (key_app kk2 (key_app kk3 (key_app kk4 (key_app kk5 (key_app kk6 (key_app kk7 (key_app kk8 (key_app kk9 (key_app kk10 (key_app kk11 (by simp)))))))))))))
theorem keys_eq : (allKeys == ks) = true := by decide +kernel

theorem dg (x r : Nat) (h : x < 32) : ((x+32*r : Nat):Int) % 32 = x ∧ ((x+32*r : Nat):Int) / 32 = r := by
  omega

theorem seven (a b c d e f g : Nat)
    (h : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ 20) : HZ (ints [a,b,c,d,e,f,g]) := by
  obtain ⟨a,rfl⟩ : ∃ x, a = x+2 := ⟨a-2, by omega⟩
  obtain ⟨b,rfl⟩ : ∃ x, b = x+2 := ⟨b-2, by omega⟩
  obtain ⟨c,rfl⟩ : ∃ x, c = x+2 := ⟨c-2, by omega⟩
  obtain ⟨d,rfl⟩ : ∃ x, d = x+2 := ⟨d-2, by omega⟩
  obtain ⟨e,rfl⟩ : ∃ x, e = x+2 := ⟨e-2, by omega⟩
  obtain ⟨f,rfl⟩ : ∃ x, f = x+2 := ⟨f-2, by omega⟩
  obtain ⟨g,rfl⟩ : ∃ x, g = x+2 := ⟨g-2, by omega⟩
  have m : d+32*(e+32*(f+32*g)) ∈ ks := by
    rw [← eq_of_beq keys_eq]
    exact List.mem_flatMap.mpr ⟨g, mem_desc (by omega), List.mem_flatMap.mpr ⟨f, mem_desc (by omega),
      List.mem_flatMap.mpr ⟨e, mem_desc (by omega), List.mem_map.mpr ⟨d, mem_desc (by omega), rfl⟩⟩⟩⟩
  have k := kk _ m a b c d e f g (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) rfl
  rcases k with ⟨i,hi⟩ | k
  · refine hz_of_get tab_good i _ rfl (by simp; omega) ?_ hi
    intro i j hij hj
    match j, hj with
    | 0, _ => match i, hij with | 0, _ => exact Nat.le_refl _
    | 1, _ => match i, hij with | 0, _ => exact (by simp; omega) | 1, _ => exact Nat.le_refl _
    | 2, _ => match i, hij with
      | 0, _ => exact (by simp; omega) | 1, _ => exact (by simp; omega) | 2, _ => exact Nat.le_refl _
    | 3, _ => match i, hij with
      | 0, _ => exact (by simp; omega) | 1, _ => exact (by simp; omega) | 2, _ => exact (by simp; omega)
      | 3, _ => exact Nat.le_refl _
    | 4, _ => match i, hij with
      | 0, _ => exact (by simp; omega) | 1, _ => exact (by simp; omega) | 2, _ => exact (by simp; omega)
      | 3, _ => exact (by simp; omega) | 4, _ => exact Nat.le_refl _
    | 5, _ => match i, hij with
      | 0, _ => exact (by simp; omega) | 1, _ => exact (by simp; omega) | 2, _ => exact (by simp; omega)
      | 3, _ => exact (by simp; omega) | 4, _ => exact (by simp; omega) | 5, _ => exact Nat.le_refl _
    | 6, _ => match i, hij with
      | 0, _ => exact (by simp; omega) | 1, _ => exact (by simp; omega) | 2, _ => exact (by simp; omega)
      | 3, _ => exact (by simp; omega) | 4, _ => exact (by simp; omega) | 5, _ => exact (by simp; omega)
      | 6, _ => exact Nat.le_refl _
  · have z := miss_hz k
    have e : digits (a+32*(b+32*(c+32*(d+32*(e+32*(f+32*g)))))) = ints [a+2,b+2,c+2,d+2,e+2,f+2,g+2] := by
      have ha := dg a (b+32*(c+32*(d+32*(e+32*(f+32*g))))) (by omega)
      have hb := dg b (c+32*(d+32*(e+32*(f+32*g)))) (by omega)
      have hc := dg c (d+32*(e+32*(f+32*g))) (by omega)
      have hd := dg d (e+32*(f+32*g)) (by omega)
      have he := dg e (f+32*g) (by omega)
      have hf := dg f (g) (by omega)
      unfold digits
      rw [ha.2, hb.2, hc.2, hd.2, he.2, hf.2, ha.1, hb.1, hc.1, hd.1, he.1, hf.1]
      simp [ints]
    rwa [e] at z

#print axioms seven
end Spider11.Enum
