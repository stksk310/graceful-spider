import Boundary
namespace Spider.Pack
open Fusion
abbrev Bag := List Int
def I (a n : Int) := (List.range n.toNat).map fun (i : Nat) => (i:Int)+a
@[simp] theorem nilI (a : Int) : I a 0 = [] := rfl
theorem memI {z a n : Int} : z ∈ I a n ↔ a ≤ z ∧ z < a+n := by
 constructor
 · intro h
   obtain ⟨i,hi,e⟩ := List.mem_map.mp h
   have := List.mem_range.mp hi
   omega
 · intro h
   exact List.mem_map.mpr ⟨(z-a).toNat,List.mem_range.mpr (by omega),by omega⟩
theorem sumI (a : Int) {m n : Int} (hm : 0 ≤ m) (hn : 0 ≤ n) :
 I a (m+n) = I a m ++ I (a+m) n := by
 unfold I
 rw [show (m+n).toNat = m.toNat+n.toNat by omega,List.range_add,List.map_append,List.map_map]
 congr 1
 apply List.map_congr_left
 intro x hx; simp [Function.comp_def]; omega
theorem topI (a : Int) {n : Int} (hn : 0 ≤ n) : I a (n+1) = I a n ++ [a+n] := by
 rw [sumI a hn (by decide)]
 simp [I,show List.range 1=[0] from rfl]
theorem lowI (a : Int) {n : Int} (hn : 0 ≤ n) : I a (1+n) = a :: I (a+1) n := by
 rw [sumI a (by decide) hn]
 simp [I,show List.range 1=[0] from rfl]
theorem mapI {f : Int → Int} {a b n : Int}
 (h : ∀ i, a ≤ i → i < a+n → f i = i-a+b) : (I a n).map f = I b n := by
 unfold I; rw [List.map_map]; apply List.map_congr_left
 intro i hi
 have := List.mem_range.mp hi
 simp only [Function.comp_apply]; rw [h _ (by omega) (by omega)]; omega

def Enum {X : Type} (f : X → Int) (L : Bag) :=
 ∃ xs : List X, (∀ x, x ∈ xs) ∧ (xs.map f).Perm L

theorem injOn {X : Type} {f : X → Int} {d : List X} (h : (d.map f).Nodup)
 {a b} (ha : a ∈ d) (hb : b ∈ d) (e : f a = f b) : a = b := by
 induction d with
 | nil => simp at ha
 | cons x l ih =>
   rw [List.map_cons,List.nodup_cons] at h
   rcases List.mem_cons.mp ha with rfl|xa <;> rcases List.mem_cons.mp hb with rfl|xb
   · rfl
   · exact False.elim (h.1 (List.mem_map.mpr ⟨_,xb,e.symm⟩))
   · exact False.elim (h.1 (List.mem_map.mpr ⟨_,xa,e⟩))
   · exact ih h.2 xa xb

theorem nodupI (a n : Int) : (I a n).Nodup := by
 have aux (l : List Nat) (h : l.Nodup) : (l.map fun (j : Nat) => (j:Int)+a).Nodup := by
   induction l with
   | nil => simp
   | cons x l ih =>
     rw [List.nodup_cons] at h
     rw [List.map_cons,List.nodup_cons]
     refine ⟨?_,ih h.2⟩
     intro t
     obtain ⟨i,hi,he⟩ := List.mem_map.mp t
     exact h.1 ((show i=x by omega) ▸ hi)
 exact aux _ List.nodup_range

theorem Enum.toExact {X} {f : X → Int} {a n b} (h : Enum f (I a n)) (e : b = a+n-1) :
 Exact f a b := by
 obtain ⟨xs,hx,p⟩ := h
 constructor
 · intro x
   have := memI.mp (p.mem_iff.mp (List.mem_map.mpr ⟨x,hx x,rfl⟩)); omega
 · intro x y hxy
   exact injOn (p.symm.nodup (nodupI _ _)) (hx x) (hx y) hxy
 · intro z hz hu
   obtain ⟨x,_,hh⟩ := List.mem_map.mp (p.mem_iff.mpr (memI.mpr ⟨hz,by omega⟩))
   exact ⟨x,hh⟩

theorem enumExact {X : Type} [Nonempty X] {f : X → Int} {a n b} (h : Exact f a b)
    (e : b = a+n-1) : Enum f (I a n) := by
 classical
 have choose (z : Int) : ∃ x, z ∈ I a n → f x = z := by
   by_cases hh : z ∈ I a n
   · have := memI.mp hh
     obtain ⟨x,t⟩ := h.onto z (by omega) (by omega)
     exact ⟨x,fun _ => t⟩
   exact ⟨Classical.choice (inferInstance : Nonempty X),fun t => (hh t).elim⟩
 let g := fun z => Classical.choose (choose z)
 have idg (z) (hz : z ∈ I a n) : f (g z) = z := Classical.choose_spec (choose z) hz
 refine ⟨(I a n).map g,?_,?_⟩
 · intro x
   have := h.bound x
   have t : f x ∈ I a n := memI.mpr (by omega)
   exact List.mem_map.mpr ⟨_,t,h.inj (idg _ t)⟩
 · rw [List.map_map, List.map_congr_left (f:=f ∘ g) (g:=id) (fun z hz => idg z hz),List.map_id_fun]
   exact .refl _
theorem toEnum {X} {f : X → Int} {a n b} (h : Exact f a b) (e : b = a+n-1) :
 Enum f (I a n) := by
 by_cases hx : Nonempty X
 · exact enumExact h e
 have hn : n ≤ 0 := by
   apply Classical.byContradiction; intro t
   obtain ⟨x,_⟩ := h.onto a (by omega) (by omega)
   exact hx ⟨x⟩
 refine ⟨[],fun x => (hx ⟨x⟩).elim,?_⟩
 simp [I,show n.toNat=0 by omega]

def Outer (L V D : Bag) := ∃ (X E : Type) (a b : E → Option X) (f : X → Int),
 Shape L a b none ∧ Enum f V ∧ Enum (diff (withRoot f) a b) D
def Pack (L V D : Bag) := ∃ (X E : Type) (a b : E → X) (r : X) (f : X → Int),
 Shape L a b r ∧ f r = 0 ∧ (∃ xs : List X, (∀ x, x = r ∨ x ∈ xs) ∧ (xs.map f).Perm V) ∧
 Enum (diff f a b) D

theorem join {L V D L' V' D'} (h : Outer L V D) (g : Pack L' V' D') :
 Pack (L++L') (V++V') (D++D') := by
 obtain ⟨X,E,a,b,f,hx,⟨xs,xm,xv⟩,⟨es,em,ev⟩⟩ := h
 obtain ⟨Y,F,c,d,r,u,hy,hr,⟨ys,ym,yv⟩,⟨fs,fm,fv⟩⟩ := g
 let w := Sum.elim f u
 refine ⟨_,_,_,_,_,w,hx.join hy,hr,⟨xs.map Sum.inl ++ ys.map Sum.inr,?_,?_⟩,
    es.map Sum.inl ++ fs.map Sum.inr,?_,?_⟩
 · rintro (x|y)
   · right; exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨x,xm x,rfl⟩))
   rcases ym y with rfl|m
   · exact .inl rfl
   exact .inr (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨y,m,rfl⟩)))
 · rw [List.map_append,List.map_map,List.map_map]; exact xv.append yv
 · rintro (e|t)
   · exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨e,em e,rfl⟩))
   exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨t,fm t,rfl⟩))
 · have tr (x : Option X) : w (includeX r x) = withRoot f x := by
     cases x with
     | none => exact hr
     | some _ => rfl
   have eq : diff w (endpoint a c r) (endpoint b d r) ∘ Sum.inl = diff (withRoot f) a b := by
     funext e
     change dist (w (includeX r (a e))) (w (includeX r (b e))) = _
     rw [tr,tr]; rfl
   rw [List.map_append,List.map_map,List.map_map,eq]; exact ev.append fv

theorem reorder {L V D V' D'} (g : Pack L V D) (u : V.Perm V') (v : D.Perm D') :
 Pack L V' D' := by
 obtain ⟨X,E,a,b,r,f,s,t,⟨l,m,n⟩,⟨d,h,p⟩⟩ := g
 exact ⟨_,_,_,_,_,_,s,t,⟨l,m,n.trans u⟩,d,h,p.trans v⟩

theorem finish {L} (g : Pack L (I 1 (total L)) (I 1 (total L))) (hn : 0 ≤ total L) : HZ L := by
 obtain ⟨X,E,a,b,r,f,s,t,⟨l,m,n⟩,d⟩ := g
 refine ⟨_,_,_,_,_,_,s,?_,d.toExact (by omega),t⟩
 have e : Enum f (I 0 (1+total L)) := by
   refine ⟨r::l,fun x => List.mem_cons.mpr (m x),?_⟩
   rw [lowI 0 hn,List.map_cons,t];exact n.cons 0
 exact e.toExact (by omega)
end Spider.Pack
