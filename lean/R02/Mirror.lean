import Offset
namespace Spider.Pack
open Fusion
def Chain (p k : Int) (V D : Bag) :=
 ∃ l : Bag, (p::l).Perm V ∧ (walk p l).Perm D ∧ (k<0 ∨ Cross k p l)

theorem reflectI {a n b : Int} {f : Int → Int}
 (h : ∀ i, a ≤ i → i < a+n → f i = b+n-1-(i-a)) :
 ((I a n).map f).Perm (I b n) := by
 apply cover (nodupI _ _)
 · intro z hz;rw [memI] at hz
   refine List.mem_map.mpr ⟨a+(b+n-1-z),memI.mpr (by omega),?_⟩
   rw [h _ (by omega) (by omega)];omega
 · simp [I]

theorem transform {p k t : Int} {V D : Bag} (f g : Int → Int)
 (law : ∀ x y, x ∈ V → y ∈ V → (k<0 ∨ crosses (k-1) x y) →
    dist (f x) (f y)=g (dist x y) ∧ (t<0 ∨ crosses (t-1) (f x) (f y)))
 (h : Chain p k V D) : Chain (f p) t (V.map f) (D.map g) := by
 obtain ⟨l,u,v,w⟩ := h
 have a (x : Int) (r : Bag) (m : ∀ z ∈ x::r, z ∈ V) (b : k<0 ∨ Cross k x r) :
    walk (f x) (r.map f) = (walk x r).map g ∧ (t<0 ∨ Cross t (f x) (r.map f)) := by
   induction r generalizing x with
   | nil => exact ⟨rfl,.inr trivial⟩
   | cons y r ih =>
     obtain ⟨e,c⟩ := law x y (m _ (.head _)) (m _ (.tail _ (.head _))) (b.imp_right And.left)
     obtain ⟨d,z⟩ := ih y (fun z hz => m z (.tail _ hz)) (b.imp_right And.right)
     rw [List.map_cons,walk,walk,List.map_cons,e,d]
     exact ⟨rfl,by by_cases hn : t<0;exact .inl hn;exact .inr ⟨c.resolve_left hn,z.resolve_left hn⟩⟩
 obtain ⟨d,z⟩ := a p l (fun _ => u.mem_iff.mp) w
 exact ⟨_,u.map f,by rw [d];exact v.map g,z⟩

theorem complement {n p k : Int} (b : Int) (h : Path n p k) :
 Chain (b+n-1-p) (if k<0 then -1 else b+n-k) (I b n) (I 1 (n-1)) := by
 let f := fun x => b+n-1-x
 have r := transform (p:=p) (k:=k) (V:=I 0 n) (D:=I 1 (n-1))
   (t:=if k<0 then -1 else b+n-k) f id (by
     intro x y hx hy e;rw [memI] at hx hy;unfold crosses at *
     simp only [f,id,dist];repeat' first | omega | split) h
 obtain ⟨l,u,v,w⟩ := r
 exact ⟨l,u.trans (reflectI (by intros;unfold f;omega)),by simpa using v,w⟩

theorem mirror {n p : Int} (hn : 1 ≤ n) (h : Path n p ((n+1)/2)) (hp : 2*p<n) :
 Path n ((n-1)/2-p) ((n+1)/2) := by
 let k := (n+1)/2
 let f := fun (x : Int) => if x<k then k-1-x else k+n-1-x
 have r := transform (p:=p) (k:=k) (V:=I 0 n) (D:=I 1 (n-1))
   (t:=k) f (fun x => n-x) (by
     intro x y hx hy e;rw [memI] at hx hy;unfold crosses at *
     simp only [f,dist];unfold k at *
     repeat' first | omega | split) h
 have a : ((I 0 n).map f).Perm (I 0 n) := by
   have q : I 0 n=I 0 k ++ I k (n-k) := by
     simpa only [Int.zero_add,show k+(n-k)=n by omega] using
       sumI 0 (show 0≤k by unfold k;omega) (show 0≤n-k by unfold k;omega)
   rw [q,List.map_append]
   exact (reflectI (by intros;unfold f;split <;> omega)).append
     (reflectI (by intros;unfold f;split <;> omega))
 rw [show f p=(n-1)/2-p by unfold f k;split <;> omega] at r
 obtain ⟨l,u,v,w⟩ := r
 exact ⟨l,u.trans a,v.trans (reflectI (by intros;omega)),w⟩
end Spider.Pack
