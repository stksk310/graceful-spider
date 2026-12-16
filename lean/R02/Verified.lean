import Runs
namespace Spider.Verified
open Cover Test E
set_option maxRecDepth 8000
set_option maxHeartbeats 0
inductive Ready (s n : Nat) (y : X) : Prop
 | schedule (q : Schedule) : valid n q = true → (steps s n q).holds y →
    (Short n (block s n y) → Alpha (block s (n-q.R.length) y) → (steps s n q).holds y → HZ (block s n y)) → Ready s n y
 | constant : (same s n).holds y → Ready s n y
 | narrow : n = 7 → (width s n).holds y → Ready s n y
 | even : (doubleT s n).holds y → Ready s n y
 | packetT (k : Nat) : 1 ≤ k → k ≤ 3 → (packet s n k).holds y → Ready s n y

theorem decode6 (y : X) (f : Nat) (h : (rules6P f).holds y) : Ready 0 6 y := by
 unfold rules6P at h
 split at h
 · exact .schedule q1 (by decide +kernel) h (Pack.run6_1 y)
 · exact .schedule q2 (by decide +kernel) h (Pack.run6_2 y)
 · exact .schedule q3 (by decide +kernel) h (Pack.run6_3 y)
 · exact .schedule q4 (by decide +kernel) h (Pack.run6_4 y)
 · exact .schedule q5 (by decide +kernel) h (Pack.run6_5 y)
 · exact .schedule q6 (by decide +kernel) h (Pack.run6_6 y)
 · exact .schedule q7 (by decide +kernel) h (Pack.run6_7 y)
 · exact .schedule q8 (by decide +kernel) h (Pack.run6_8 y)
 · exact .schedule q9 (by decide +kernel) h (Pack.run6_9 y)
 · exact .schedule q10 (by decide +kernel) h (Pack.run6_10 y)
 · exact .schedule q11 (by decide +kernel) h (Pack.run6_11 y)
 · exact .schedule q12 (by decide +kernel) h (Pack.run6_12 y)
 · exact .schedule q13 (by decide +kernel) h (Pack.run6_13 y)
 · exact .schedule q14 (by decide +kernel) h (Pack.run6_14 y)
 · exact .schedule q15 (by decide +kernel) h (Pack.run6_15 y)
 · exact .schedule q16 (by decide +kernel) h (Pack.run6_16 y)
 · exact .schedule q17 (by decide +kernel) h (Pack.run6_17 y)
 · exact .schedule q18 (by decide +kernel) h (Pack.run6_18 y)
 · exact .schedule q19 (by decide +kernel) h (Pack.run6_19 y)
 · exact .constant h
 · exact .even h
 · exact .packetT 1 (by decide) (by decide) h
 · exact .packetT 2 (by decide) (by decide) h
 · exact .packetT 3 (by decide) (by decide) h
 · exact False.elim ((by decide : ¬ (1:Int) ≤ 0) h)
theorem decode7 (y : X) (f : Nat) (hne : f ≠ 36) (h : (rules10P f).holds y) : Ready 3 7 y := by
 unfold rules10P at h
 rw [if_neg (by simpa using hne)] at h
 rw [Test.holds] at h
 replace h := h.2
 split at h
 · exact .schedule q1 (by decide +kernel) h (Pack.run7_1 y)
 · exact .schedule q5 (by decide +kernel) h (Pack.run7_5 y)
 · exact .schedule q9 (by decide +kernel) h (Pack.run7_9 y)
 · exact .schedule q16 (by decide +kernel) h (Pack.run7_16 y)
 · exact .schedule q20 (by decide +kernel) h (Pack.run7_20 y)
 · exact .schedule q21 (by decide +kernel) h (Pack.run7_21 y)
 · exact .schedule q22 (by decide +kernel) h (Pack.run7_22 y)
 · exact .constant h
 · exact .even h
 · exact .narrow rfl h
 · exact .packetT 1 (by decide) (by decide) h
 · exact .packetT 2 (by decide) (by decide) h
 · exact .packetT 3 (by decide) (by decide) h
 · exact False.elim ((by decide : ¬ (1:Int) ≤ 0) h)
#print axioms decode6
#print axioms decode7
structure Remaining : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : ∀ a b c d : Int, 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → HZ [a,b,c,d]
 extend : ∀ {A T}, Alpha A → Pos T → Tail (cut A) (odds A) T → HZ (A++T)
 doubling : ∀ {s n y}, (n = 6 ∨ n = 7) → Short n (block s n y) →
      (doubleT s n).holds y → HZ (block s n y)

theorem localCore (U : Remaining) {n s y} (h : Short n (block s n y))
 (hn : n = 6 ∨ n = 7) (r : Ready s n y) : HZ (block s n y) := by
 have b : ∀ i, i < n → 2 ≤ y (s+i) ∧ y (s+i) ≤ 12 :=
   fun i hi => h.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 cases r with
 | schedule q hv ht build =>
   have g := hv
   simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at g
   have hk : 1 ≤ n-q.R.length ∧ n-q.R.length ≤ 3 := by omega
   have ha : (alpha s (n-q.R.length)).holds y := by
     unfold steps at ht
     rw [Test.holds] at ht
     exact ht.1
   exact build h (U.shell (smallShell hk (fun i hi => b i (by omega)) ha)) ht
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

def assemble (u : Remaining) : Supply where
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

theorem fromRemaining (u : Remaining) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := graceful810 (assemble u) L n p
#check fromRemaining
#print axioms fromRemaining
end Spider.Verified
