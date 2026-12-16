import Equal
namespace Spider
open Cover
inductive Shell : Arms → Prop
 | one {a : Int} : 1 ≤ a → Shell [a]
 | two {a b : Int} : 1 ≤ a → 1 ≤ b → (a ≠ 2 ∨ b ≠ 2) → Shell [a,b]
 | three {a b c : Int} : 2 ≤ a → a ≤ b → b ≤ c → ¬ Nine.exceptional a b c → Shell [a,b,c]
 | table {y : X} : Short 3 [y 0,y 1,y 2] → (alpha 0 3).holds y → Shell [y 0,y 1,y 2]
 | four {a b c d : Int} : 1 ≤ a → 1 ≤ b → 1 ≤ c → 13 ≤ d → Shell [a,b,c,d]

inductive Tail (s o : Int) : Arms → Prop
 | equal {x : Int} {n : Nat} : s < x → Tail s o (List.replicate (n+1) x)
 | pair {x y} : Two.Pair s o x y → Tail s o [x,y]
 | nested {x y} : Rank.D x (y-s-1) → Two.Last y (x+y-(s+1+(x+1)/2)) → Tail s o [x,y]
 | J {x y z} : Band.J s x y z → Tail s o [x,y,z]
 | R {x y z} : Band.R s x y z → Tail s o [x,y,z]
 | T {x y z} : Bridge.T s x y z → Tail s o [x,y,z]
 | fix {x y z} : 2 ≤ x → Bridge.fixedFirst s o x y z → Tail s o [x,y,z]
 | four {x y z t r q u} : Bridge.J s o x y z t r q u →
    ((r = -1 ∧ q = -1 ∧ u = -1) ∨
     (2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧
      ((r = 0 ∧ q = -1 ∧ u = -1) ∨ (r = 1 ∧ q = 0 ∧ u = -1) ∨
       (r = -1 ∧ q = 0 ∧ u = -1) ∨ (r = -1 ∧ q = 0 ∧ u = 1) ∨
       (r = -1 ∧ q = -1 ∧ u = 0)))) → Tail s o [x,y,z,t]

def sevenPart (y : X) := [y 3,y 4,y 5,y 6,y 7,y 8,y 9]
def ninePart (y : X) (s : Nat) := [y s,y (s+1),y (s+2),y (s+3),y (s+4),y (s+5),y (s+6),y (s+7),y (s+8)]

inductive Core : Arms → Prop
 | four {a b c d : Int} : 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → Core [a,b,c,d]
 | leaf {A} : Core A → Core (1::A)
 | equal {n : Nat} {x : Int} : 1 ≤ x → Core (List.replicate (n+1) x)
 | six {y f} : Short 6 (word 6 y) → (rules6P f).holds y → Core (word 6 y)
 | seven {y f} : Short 10 (word 10 y) → f ≠ 36 → (rules10P f).holds y → Core (sevenPart y)
 | nine {y s} : Short 9 (ninePart y s) → (nineT s).holds y → Core (ninePart y s)
 | extend {A T} : Shell A → Pos T → Tail (cut A) (odds A) T → Core (A++T)
 | perm {A B} : Core A → A.Perm B → Core B

inductive Route : Arms → Prop
 | bare {A} : Core A → Route A
 | fuse {A B} : Shell A → Core B → Route (A++B)
 | leaf {A} : Route A → Route (1::A)
 | perm {A B} : Route A → A.Perm B → Route B

-- The remaining mathematical obligations. No instance is postulated.
structure Supply : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : ∀ a b c d : Int, 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → HZ [a,b,c,d]
 six : ∀ y f, Short 6 (word 6 y) → (rules6P f).holds y → HZ (word 6 y)
 seven : ∀ y f, Short 10 (word 10 y) → f ≠ 36 → (rules10P f).holds y → HZ (sevenPart y)
 nine : ∀ y s, Short 9 (ninePart y s) → (nineT s).holds y → HZ (ninePart y s)
 extend : ∀ {A T}, Alpha A → Pos T → Tail (cut A) (odds A) T → HZ (A++T)

theorem Core.realize (S : Supply) {A} (p : Core A) : HZ A := by
 induction p with
 | four a b c d => exact S.four _ _ _ _ a b c d
 | leaf _ ih => exact ih.unit
 | equal h => exact Equal.equalHZ _ _ h
 | six a b => exact S.six _ _ a b
 | seven a b c => exact S.seven _ _ a b c
 | nine a b => exact S.nine _ _ a b
 | extend a b c => exact S.extend (S.shell a) b c
 | perm _ p ih =>
   obtain ⟨V,E,a,b,r,f,h,v,d,z⟩ := ih
   exact ⟨_,_,_,_,_,_,h.perm p,sumPerm p ▸ v,sumPerm p ▸ d,z⟩

theorem Route.realize (S : Supply) {A} (p : Route A) : Low A := by
 induction p with
 | bare h => exact (h.realize S).low
 | fuse a b => exact attach (S.shell a) (b.realize S)
 | leaf _ h => exact h.unit
 | perm _ p h => exact h.perm p

theorem short6 {L} (h : Short 6 L) : Core L := by
 obtain ⟨y,p,f,hf⟩ := six L h
 exact (Core.six (y:=y) (f:=f) ⟨p.length_eq.trans h.1,fun _ t => h.2 _ (p.mem_iff.mp t)⟩ hf).perm p

theorem short10 {L} (h : Short 10 L) : Route L := by
 obtain ⟨y,p,f,hf⟩ := ten L h
 have hy : Short 10 (word 10 y) := ⟨p.length_eq.trans h.1,fun _ t => h.2 _ (p.mem_iff.mp t)⟩
 have hy' : ∀ i, i < 10 → 2 ≤ y i ∧ y i ≤ 12 := fun i hi =>
   hy.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 apply Route.perm _ p
 by_cases he : f = 36
 · subst f
   have hg : Short 9 (ninePart y 1) := by
     refine ⟨rfl,?_⟩
     simp [ninePart]
     repeat' first | constructor | apply hy' _ (by decide) | exact (hy' _ (by decide)).1 | exact (hy' _ (by decide)).2
   exact Route.fuse (Shell.one (a:=y 0) (by have := hy' 0 (by decide); omega))
      (Core.nine (s:=1) (y:=y) hg hf)
 · have ha : (alpha 0 3).holds y := by
     unfold rules10P at hf
     rw [if_neg (by simpa using he)] at hf
     exact (Test.holds.eq_2 .. ▸ hf : _ ∧ _).1
   have hg : Short 3 [y 0,y 1,y 2] := by
     refine ⟨rfl,?_⟩
     simp
     exact ⟨hy' 0 (by decide),hy' 1 (by decide),hy' 2 (by decide)⟩
   exact Route.fuse (Shell.table (y:=y) hg ha) (Core.seven hy he hf)

theorem short9 {L} (h : Short 9 L) : Route L := by
 obtain ⟨y,p,f,hf⟩ := nine L h
 have hy : Short 9 (word 9 y) := ⟨p.length_eq.trans h.1,fun _ t => h.2 _ (p.mem_iff.mp t)⟩
 have b : ∀ i, i < 9 → 2 ≤ y i ∧ y i ≤ 12 := fun i hi =>
   hy.2 _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)
 apply Route.perm _ p
 unfold rules9 at hf
 split at hf
 · exact Route.bare (Core.nine (s:=0) (y:=y) hy hf)
 · have hg : Short 3 [y 0,y 1,y 2] := by
     refine ⟨rfl,?_⟩
     simp
     exact ⟨b 0 (by decide),b 1 (by decide),b 2 (by decide)⟩
   have hk : Short 6 [y 3,y 4,y 5,y 6,y 7,y 8] := by
     refine ⟨rfl,?_⟩
     simp
     exact ⟨b 3 (by decide),b 4 (by decide),b 5 (by decide),b 6 (by decide),b 7 (by decide),b 8 (by decide)⟩
   exact Route.fuse (Shell.table (y:=y) hg hf) (short6 hk)
end Spider
