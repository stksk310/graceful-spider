import ExNine
import Decode
namespace Spider
open Cover Test E
set_option maxRecDepth 5000
set_option maxHeartbeats 1000000

theorem everyTest {ts : List Test} {y : X} (h : (allT ts).holds y) :
 ∀ t ∈ ts, t.holds y := by
 induction ts with
 | nil => simp
 | cons t ts ih =>
   change t.holds y ∧ (allT ts).holds y at h
   exact List.forall_mem_cons.mpr ⟨h.1,ih h.2⟩

theorem repeated {s n : Nat} {y : X} (h : (same s n).holds y) :
 block s n y = List.replicate n (y s) := by
 have b : block s n y = List.replicate (List.range n).length (y s) := by
   apply List.map_eq_replicate_iff.mpr
   intro i hi
   have r := everyTest h (eqT (v s) (v (s+i)))
     (List.mem_map.mpr ⟨v (s+i), List.mem_map.mpr ⟨i,hi,rfl⟩,rfl⟩)
   change y s ≤ y (s+i) ∧ y (s+i) ≤ y s at r
   exact Int.le_antisymm r.2 r.1
 simpa using b

theorem blockSplit (s n k : Nat) (y : X) (h : k ≤ n) :
 block s n y = block s k y ++ block (s+k) (n-k) y := by
 unfold block
 have a := List.range_add (n:=k) (m:=n-k)
 rw [Nat.add_sub_of_le h] at a
 rw [a]
 simp [Function.comp_def,Nat.add_assoc]

theorem smallShell {s k : Nat} {y : X} (hk : 1 ≤ k ∧ k ≤ 3)
 (hl : ∀ i, i < k → 2 ≤ y (s+i) ∧ y (s+i) ≤ 12) (h : (alpha s k).holds y) :
 Shell (block s k y) := by
 have a := hl 0 (by omega)
 rcases (show k = 1 ∨ k = 2 ∨ k = 3 by omega) with rfl|rfl|rfl
 · exact Shell.one (a:=y (s+0)) (by omega)
 · have b := hl 1 (by decide)
   change (y s + 1 ≤ 2 ∨ 2 + 1 ≤ y s) ∨ (y (s+1)+1 ≤ 2 ∨ 2+1 ≤ y (s+1)) at h
   exact Shell.two (a:=y (s+0)) (b:=y (s+1)) (by omega) (by omega) ((by rcases h with (h|h)|(h|h); all_goals simp only [Nat.add_zero] at *; all_goals omega))
 · apply Shell.table (y:=fun i => y (s+i))
   · refine ⟨rfl,?_⟩
     simp only [List.forall_mem_cons]
     exact ⟨a,hl 1 (by decide),hl 2 (by decide),by simp⟩
   · exact h

theorem cutValue (s k : Nat) (y : X) :
 (cutE s k).val y = cut (block s k y) := by
 unfold cutE sumE spanE block
 generalize List.range k = iset
 induction iset with
 | nil => rfl
 | cons i l ih =>
   simp only [List.map_cons,List.foldr,E.val,cut,ih]

-- These local implications are the outstanding interface to label constructions.
structure LocalLemmas : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : ∀ a b c d : Int, 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → HZ [a,b,c,d]
 extend : ∀ {A T}, Alpha A → Pos T → Tail (cut A) (odds A) T → HZ (A++T)
 nest : ∀ {s n y} (q : Schedule), Short n (block s n y) → valid n q = true →
      Alpha (block s (n-q.R.length) y) → (steps s n q).holds y → HZ (block s n y)
 doubling : ∀ {s n y}, (n = 6 ∨ n = 7) → Short n (block s n y) →
      (doubleT s n).holds y → HZ (block s n y)

theorem localCore (U : LocalLemmas) {n s y} (h : Short n (block s n y))
 (hn : n = 6 ∨ n = 7) (r : Ready s n y) : HZ (block s n y) := by
 have b : ∀ i, i < n → 2 ≤ y (s+i) ∧ y (s+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 cases r with
 | schedule q hv ht =>
   have g := hv
   simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at g
   have hk : 1 ≤ n-q.R.length ∧ n-q.R.length ≤ 3 := by omega
   have ha : (alpha s (n-q.R.length)).holds y := by
     unfold steps at ht
     rw [Test.holds] at ht
     exact ht.1
   exact U.nest q h hv (U.shell (smallShell hk (fun i hi => b i (by omega)) ha)) ht
 | constant he =>
   rw [repeated he]
   have hh := b 0 (by omega)
   have hp : 1 ≤ y s := by simpa using (Int.le_trans (by decide : (1:Int) ≤ 2) hh.1)
   rcases hn with rfl|rfl
   · exact Equal.equalHZ 6 _ hp
   · exact Equal.equalHZ 7 _ hp
 | narrow he hw =>
   subst n
   refine Odd.oddWidth ?_ (fun a ha => Int.le_trans (by decide) (h.2 a ha).1)
     (r:=3) (by decide) (by rw [h.1]; decide)
   intro a ha b hb
   obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
   obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hb
   have t := everyTest hw _ (List.mem_map_of_mem
      (a:=v (s+i)) (List.mem_map_of_mem (f:=fun i => v (s+i)) hi))
   exact everyTest t _ (List.mem_map_of_mem (a:=v (s+j))
      (List.mem_map_of_mem (f:=fun i => v (s+i)) hj))
 | even hd => exact U.doubling hn h hd
 | packetT k hk hu ht =>
   change (alpha s k).holds y ∧ (same (s+k) (n-k)).holds y ∧
     (cutE s k).val y + 1 ≤ y (s+k) ∧ _ at ht
   have ha := smallShell ⟨hk,hu⟩ (fun i hi => b i (by omega)) ht.1
   have hc := ht.2.2.1
   rw [cutValue] at hc
   rw [blockSplit s n k y (by omega),repeated ht.2.1]
   have hl := b k (by omega)
   have hn' : n-k = (n-k-1)+1 := by omega
   rw [hn']
   apply U.extend (U.shell ha)
   · intro a t
     have eq := (List.mem_replicate.mp t).2
     omega
   · exact .equal (by omega)

def assemble (u : LocalLemmas) : Supply where
 shell := u.shell
 four := u.four
 extend := u.extend
 nine := nineCases
 six := by
   intro y f h hf
   exact localCore u (s:=0) (y:=y) (n:=6) h (.inl rfl) (decode6 y f hf)
 seven := by
   intro y f h he hf
   have hs : Short 7 (block 3 7 y) := by
     refine ⟨rfl,?_⟩
     intro x hx
     obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
     exact h.2 _ (List.mem_map.mpr ⟨3+i,List.mem_range.mpr (by have := List.mem_range.mp hi; omega),rfl⟩)
   exact localCore u hs (.inr rfl) (decode7 y f he hf)

theorem fromLocal (u : LocalLemmas) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := graceful810 (assemble u) L n p
#check fromLocal
#print axioms fromLocal
end Spider

namespace Spider
theorem equalArms (k : Nat) (m : Int) (hm : 1 ≤ m) :
 Graceful (List.replicate k m) := (Equal.equalHZ k m hm).low.graceful

theorem equalAndUnits (k r : Nat) (m : Int) (hm : 1 ≤ m) :
 HZ (List.replicate r 1 ++ List.replicate k m) := by
 induction r with
 | zero => exact Equal.equalHZ k m hm
 | succ _ ih => exact ih.unit
#print axioms equalAndUnits
end Spider
