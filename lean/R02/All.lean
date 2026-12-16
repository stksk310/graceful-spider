import Route
namespace Spider
open Cover
set_option maxHeartbeats 1500000
set_option maxRecDepth 5000
macro "sm" : tactic => `(tactic| (simp only [cut,total,odds] <;> omega))
macro "positive" : tactic => `(tactic| (simp [Pos]; omega))
macro "shorts" : tactic => `(tactic| (simp [Short]; omega))

theorem eqTail {s o x y z : Int} (h : s < x ∧ x = y ∧ y = z) : Tail s o [x,y,z] := by
 obtain ⟨h,rfl,rfl⟩ := h
 exact Tail.equal (n:=2) h

theorem eight (a b c d e f g h : Int)
 (order : 1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h) :
 Route [a,b,c,d,e,f,g,h] := by
 by_cases high : 13 ≤ h
 · exact (Route.fuse (A:=[e,f,g,h]) (B:=[a,b,c,d])
     (.four (by omega) (by omega) (by omega) high)
     (.four (by omega) (by omega) (by omega) (by omega))).perm (by shuffle)
 by_cases u : b = 1
 · by_cases v : c = 1
   · have hb : Core [b,c,d,e,f,g] := by
       rw [u,v]
       exact .leaf (.leaf (.four (by omega) (by omega) (by omega) (by omega)))
     exact (Route.fuse (A:=[a,h]) (.two (by omega) (by omega) (by omega)) hb).perm (by shuffle)
   · exact Route.fuse (A:=[a,b]) (B:=[c,d,e,f,g,h]) (.two (by omega) (by omega) (by omega))
         (short6 (by shorts))
 by_cases k : a = 2 ∧ h = 2
 · have eq : [a,b,c,d,e,f,g,h] = List.replicate 8 (2:Int) := by
     simp [List.replicate_succ]; omega
   rw [eq]
   exact .bare (.equal (n:=7) (by decide))
 exact (Route.fuse (A:=[a,h]) (B:=[b,c,d,e,f,g]) (.two (by omega) (by omega) (by omega))
       (short6 (by shorts))).perm (by shuffle)

theorem nineArms (a b c d e f g h m : Int)
 (order : 1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ m) :
 Route [a,b,c,d,e,f,g,h,m] := by
 by_cases u : a = 1
 · rw [u]; exact .leaf (eight b c d e f g h m (by omega))
 by_cases lo : m ≤ 12
 · exact short9 (by shorts)
 by_cases small : f ≤ 12
 · exact (Route.fuse (A:=[g,h,m]) (B:=[a,b,c,d,e,f])
     (.three (by omega) (by omega) (by omega) (by unfold Nine.exceptional; omega))
     (short6 (by shorts))).perm (by shuffle)
 by_cases bd : m ≤ 2*c
 · rcases Nine.close_band a b c d e f g h m (by omega) with hs|hs
   · have ap : Shell [c,d] := .two (by omega) (by omega) (by omega)
     have q := Band.select (cut [c,d]) f g h m (by sm)
     rcases q with q|q|q|q|q|q|q|q
     · exact (Route.fuse (A:=[a,b,e,m]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[f,g,h]) ap (by positive) (eqTail (by sm)))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,f]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[g,h,m]) ap (by positive) (eqTail (by sm)))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,g]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[h,f,m]) ap (by positive) (.R q))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,m]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[g,h,f]) ap (by positive) (.J q))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,h]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[g,m,f]) ap (by positive) (.J q))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,g]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[h,m,f]) ap (by positive) (.J q))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,f]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[h,m,g]) ap (by positive) (.J q))).perm (by shuffle)
     · exact (Route.fuse (A:=[a,b,e,m]) (.four (by omega) (by omega) (by omega) (by omega))
         (Core.extend (T:=[f,g,h]) ap (by positive) (.J q))).perm (by shuffle)
   · by_cases t : a = c
     · have ht : Core [a,b,c,d,e] := by
         have he : [a,b,c,d,e] = List.replicate 5 c := by simp [List.replicate_succ]; omega
         rw [he]; exact .equal (n:=4) (by omega)
       exact (Route.fuse (A:=[f,g,h,m]) (.four (by omega) (by omega) (by omega) (by omega)) ht).perm (by shuffle)
     · exact (Route.fuse (A:=[b,g,h,m]) (.four (by omega) (by omega) (by omega) (by omega))
        (Core.extend (A:=[a,c]) (T:=[d,e,f]) (.two (by omega) (by omega) (by omega))
        (by positive) (eqTail (by sm)))).perm (by shuffle)
 have aq : Shell [d,e,g,h] := .four (by omega) (by omega) (by omega) (by omega)
 by_cases w : a/2+b/2+c/2+f/2 < m
 · exact (Route.fuse aq (Core.extend (A:=[a,b,c,f]) (T:=[m])
     (.four (by omega) (by omega) (by omega) (by omega)) (by positive)
     (.equal (n:=0) (by sm)))).perm (by shuffle)
 rcases Nine.nested_or_equal a b c f g h m (by omega) (by omega) (by omega) (by omega) with t|t
 · exact (Route.fuse aq (Core.extend (A:=[a,b,c]) (T:=[f,m])
     (.three (by omega) (by omega) (by omega) t.1) (by positive)
     (.nested (by unfold Rank.D; sm) (by unfold Two.Last; sm)))).perm (by shuffle)
 · exact (Route.fuse (A:=[c,d,e,m]) (.four (by omega) (by omega) (by omega) (by omega))
     (Core.extend (A:=[a,b]) (T:=[f,g,h]) (.two (by omega) (by omega) (by omega))
       (by positive) (eqTail (by sm)))).perm (by shuffle)

theorem tenArms (a b c d e f g h i j : Int)
 (order : 1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ i ≤ j) :
 Route [a,b,c,d,e,f,g,h,i,j] := by
 by_cases u : a = 1
 · rw [u]; exact .leaf (nineArms b c d e f g h i j (by omega))
 by_cases lo : j ≤ 12
 · exact short10 (by shorts)
 have outer4 : Shell [g,h,i,j] := .four (by omega) (by omega) (by omega) (by omega)
 by_cases few : f ≤ 12
 · exact (Route.fuse outer4 (B:=[a,b,c,d,e,f]) (short6 (by shorts))).perm (by shuffle)
 rcases Bridge.split a b c d e f g h (by omega) with t|t|t
 · have acf : Shell [a,b,c,f] := .four (by omega) (by omega) (by omega) (by omega)
   rcases Two.select (cut [a,b,c,f]) (odds [a,b,c,f]) h i j (by sm) with p|p
   · exact (Route.fuse (A:=[d,e,g,j]) (.four (by omega) (by omega) (by omega) (by omega))
        (Core.extend (T:=[h,i]) acf (by positive) (.pair p))).perm (by shuffle)
   · exact (Route.fuse (A:=[d,e,g,h]) (.four (by omega) (by omega) (by omega) (by omega))
        (Core.extend (T:=[i,j]) acf (by positive) (.pair p))).perm (by shuffle)
 · by_cases ex : Nine.exceptional a b c
   · have he := Nine.exception_bound a b c ex (by omega)
     have hh := t.2.2.2 he
     exact (Route.fuse (A:=[a,e,i,j]) (.four (by omega) (by omega) (by omega) (by omega))
       (Core.extend (A:=[b,c,d]) (T:=[f,g,h])
         (.three (by omega) (by omega) (by omega) (by unfold Nine.exceptional; omega))
         (by positive) (eqTail (by sm)))).perm (by shuffle)
   have abc : Shell [a,b,c] := .three (by omega) (by omega) (by omega) ex
   have deij : Shell [d,e,i,j] := .four (by omega) (by omega) (by omega) (by omega)
   by_cases eq : f = h
   · exact (Route.fuse deij (Core.extend (T:=[f,g,h]) abc (by positive) (eqTail (by sm)))).perm (by shuffle)
   rcases Bridge.three (cut [a,b,c]) (odds [a,b,c]) f g h (by sm) eq with v|v|v|⟨_,_,_,_,_,_,v⟩
   · exact (Route.fuse deij (Core.extend (T:=[f,g,h]) abc (by positive) (.T v))).perm (by shuffle)
   · exact (Route.fuse deij (Core.extend (T:=[g,h,f]) abc (by positive) (.T v))).perm (by shuffle)
   · exact (Route.fuse deij (Core.extend (T:=[h,f,g]) abc (by positive) (.T v))).perm (by shuffle)
   · exact (Route.fuse deij (Core.extend (T:=[g,f,h]) abc (by positive) (.fix (by omega) v))).perm (by shuffle)
 · have ab : Shell [a,b] := .two (by omega) (by omega) (by omega)
   rcases t.2.2 with v|v
   · rcases Bridge.four (cut [a,b]) (odds [a,b]) e d f c (by sm) with
        (p|p)|(p|p)|p|p|p
     all_goals refine (Route.fuse outer4 (Core.extend ab ?_ (Tail.four p (by omega)))).perm (by shuffle) <;> positive
   · by_cases eq : e = c
     · have tc : Tail (cut [f]) (odds [f]) [a,b,c,d,e] := by
         have w : [a,b,c,d,e] = List.replicate 5 c := by simp [List.replicate_succ]; omega
         rw [w]; exact Tail.equal (n:=4) (by sm)
       exact (Route.fuse outer4 (Core.extend (A:=[f]) (T:=[a,b,c,d,e]) (.one (by omega)) (by positive) tc)).perm (by shuffle)
     have hh : cut [a,b] = c := by sm
     have oo : odds [a,b] = 0 := by sm
     have p := Bridge.border c d e f (by omega)
     rcases p with p|p|p
     · exact (Route.fuse outer4 (Core.extend (T:=[c,e,d,f]) ab (by positive)
         (by rw [hh,oo]; exact Tail.four p (by omega)))).perm (by shuffle)
     · exact (Route.fuse outer4 (Core.extend (T:=[c,d,f,e]) ab (by positive)
         (by rw [hh,oo]; exact Tail.four p (by omega)))).perm (by shuffle)
     · exact (Route.fuse outer4 (Core.extend (T:=[e,c,f,d]) ab (by positive)
         (by rw [hh,oo]; exact Tail.four p (by omega)))).perm (by shuffle)

#print axioms eight
#print axioms nineArms
#print axioms tenArms
end Spider
