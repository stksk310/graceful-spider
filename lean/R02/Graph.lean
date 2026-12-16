import Fusion
import Support
import Nine
import Two
import Band
import Dense
namespace Spider
open Fusion Cover
abbrev Arms := List Int
def total : Arms → Int
 | [] => 0
 | a::t => a + total t
def cut : Arms → Int
 | [] => 0
 | a::t => a/2 + cut t
def odds (l : Arms) := total l - 2*cut l
def Pos (L : Arms) := ∀ a ∈ L, 1 ≤ a
-- One edge and one noncentral vertex for each arm and positive depth.
structure Site (L : Arms) where
 i : Nat
 d : Nat
 idx : i < L.length
 lim : (d : Int) < L.getD i 0

def parent {L} (e : Site L) : Option (Site L) :=
 if h : e.d = 0 then none else some ⟨e.i,e.d-1,e.idx,by have := e.lim; omega⟩

-- Equivalent presentations by hub union, leaf addition, and arm permutation.
inductive Shape : Arms → {V E : Type} → (E → V) → (E → V) → V → Prop
 | canonical (L : Arms) : Shape L (@parent L) some none
 | join {A B : Arms} {X Y D F : Type} {a b : D → Option X} {c d : F → Y} {r : Y} :
    Shape A a b none → Shape B c d r →
    Shape (A++B) (endpoint a c r) (endpoint b d r) (.inr r)
 | leaf {A : Arms} {V E : Type} {a b : E → V} {r : V} :
    Shape A a b r → Shape (1::A) (newA a r) (newB b) (some r)
 | perm {A B : Arms} {V E : Type} {a b : E → V} {r : V} :
    Shape A a b r → A.Perm B → Shape B a b r

def Low (L : Arms) := ∃ (V E : Type) (a b : E → V) (r : V) (f : V → Int) (s : Int),
 Shape L a b r ∧ LC f a b r (total L) s
def Graceful (L : Arms) := ∃ (V E : Type) (a b : E → V) (r : V) (f : V → Int),
 Shape L a b r ∧ Exact f 0 (total L) ∧ Exact (diff f a b) 1 (total L)
def HZ (L : Arms) := ∃ (V E : Type) (a b : E → V) (r : V) (f : V → Int),
 Shape L a b r ∧ Exact f 0 (total L) ∧ Exact (diff f a b) 1 (total L) ∧ f r = 0
def Alpha (L : Arms) := ∃ (X D : Type) (a b : D → Option X) (f : X → Int),
 Shape L a b none ∧ 0 ≤ cut L ∧ cut L ≤ total L ∧ Exact f 1 (total L) ∧
 Exact (diff (withRoot f) a b) 1 (total L) ∧
 ∀ e, crosses (cut L) (withRoot f (a e)) (withRoot f (b e))

theorem sumPerm {A B : Arms} (p : A.Perm B) : total A = total B := by
 induction p with
 | nil => rfl
 | cons _ _ ih => simp [total,ih]
 | swap => simp only [total]; omega
 | trans _ _ i j => exact i.trans j
theorem sumApp (A B : Arms) : total (A++B) = total A + total B := by
 induction A with
 | nil => simp [total]
 | cons _ _ ih => simp [total,ih,Int.add_assoc]

variable {A B : Arms}
theorem Low.perm (h : Low A) (p : A.Perm B) : Low B := by
 obtain ⟨V,E,a,b,r,f,s,g,t⟩ := h
 exact ⟨V,E,a,b,r,f,s,g.perm p,sumPerm p ▸ t⟩
theorem Low.graceful (h : Low A) : Graceful A := by
 obtain ⟨V,E,a,b,r,f,s,g,t⟩ := h
 exact ⟨V,E,a,b,r,f,g,t.vertex,t.edge⟩
theorem Low.unit (h : Low A) : Low (1::A) := by
 obtain ⟨V,E,a,b,r,f,s,g,t⟩ := h
 refine ⟨_,_,_,_,_,Fusion.insert f s,s,g.leaf,?_⟩
 simpa only [total,Int.add_comm 1] using addUnit t
theorem HZ.low (h : HZ A) : Low A := by
 obtain ⟨V,E,a,b,r,f,g,u,v,z⟩ := h
 refine ⟨V,E,a,b,r,f,total A,g,u,v,⟨(u.bound r).2,Int.le_refl _⟩,?_⟩
 intro e
 have := u.bound (a e)
 have := u.bound (b e)
 have := v.bound e
 unfold crosses
 omega
theorem attach (ha : Alpha A) (hb : HZ B) : Low (A++B) := by
 obtain ⟨X,D,a,b,f,g,i,j,u,v,w⟩ := ha
 obtain ⟨Y,F,c,d,r,z,h,k,l,t⟩ := hb
 have hz := k.bound r
 refine ⟨_,_,_,_,_,labels f z (cut A) (total A+total B),cut A+total B,g.join h,?_⟩
 rw [sumApp]
 exact fuse f z a b c d r _ _ _ ⟨i,j,by omega⟩ u k t v l w

macro "shuffle" : tactic => `(tactic|
 (apply List.perm_iff_count.mpr
  intro key
  simp only [List.cons_append,List.nil_append,List.count_cons,List.count_nil]
  ac_rfl))
end Spider

namespace Spider
open Fusion
theorem HZ.unit {A} (h : HZ A) : HZ (1::A) := by
 obtain ⟨V,E,a,b,r,f,g,u,v,z⟩ := h
 have low : LC f a b r (total A) (total A) := by
   refine ⟨u,v,⟨(u.bound r).2,Int.le_refl _⟩,?_⟩
   intro e
   have := u.bound (a e)
   have := u.bound (b e)
   have := v.bound e
   unfold crosses
   omega
 have l := Fusion.addUnit low
 refine ⟨_,_,_,_,_,Fusion.insert f (total A),g.leaf,?_,?_,?_⟩
 · simpa only [total,Int.add_comm 1] using l.vertex
 · simpa only [total,Int.add_comm 1] using l.edge
 · simpa only [Fusion.insert,push,if_pos (u.bound r).2] using z
end Spider
