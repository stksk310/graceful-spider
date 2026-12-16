import Columns
namespace Spider.Pack
open Fusion Equal
theorem offset (c : PathsAll) : Offset := by
 intro s m n hs hm
 let k := n+1
 have h : 1 ≤ m := by omega
 obtain ⟨l,u,v,_⟩ := c.last h (show 0≤s ∧ s<m by omega)
 have len := u.length_eq
 simp [I] at len
 let r := (List.range k).map (fun j : Nat => line k m s j (s::l))
 have mem (i : Int) (a : 0≤i) (b : i<k) : line k m s i (s::l) ∈ r :=
   List.mem_map.mpr ⟨i.toNat,List.mem_range.mpr (by omega),by rw [Int.toNat_of_nonneg a]⟩
 have e : r.map size = family k m := by
   unfold r family
   rw [List.map_map]
   have q : ∀ j ∈ List.range k, (size ∘ (fun j : Nat => line k m s j (s::l))) j=m := by
     intro j _
     simp only [Function.comp_apply,size,lineSize,List.length_cons];omega
   simpa using List.map_eq_replicate_iff.mpr q
 have g := rowsSheet r
 rw [e] at g
 have w := lengths g
 change Pack (family k m) (I (s+1) (total (family k m))) (I 1 (total (family k m)))
 refine reorder g.pack (cover (nodupI _ _) ?_ ?_) (cover (nodupI _ _) ?_ ?_)
 · intro z hz
   rw [memI,Equal.size] at hz
   obtain ⟨⟨i,b⟩,hi,eq⟩ := decode (k:=k) (z:=z-s) h (by omega)
   simp only [inside,code] at hi eq
   have a := u.mem_iff.mpr (memI.mpr (show 0 ≤ m-b ∧ m-b < 0+m by omega))
   obtain ⟨j,x,y,t⟩ := hasV (s:=s) (m:=m) (i:=i) (k:=k) ⟨hi.1,hi.2.1⟩ a
   have f : val m s i (m-b)=z := by unfold val;rw [Int.add_mul,Int.one_mul];omega
   rw [f] at t
   exact List.mem_flatMap.mpr ⟨_,mem j x y,t⟩
 · simp only [I,List.length_map,List.length_range];omega
 · intro z hz
   rw [memI,Equal.size] at hz
   obtain ⟨p,b,eq⟩ := decode (k:=k) (z:=z) h (by omega)
   obtain ⟨i,d,hi,rp⟩ := onto true p b
   rw [← eq,← rp]
   by_cases hd : d=0
   · refine List.mem_flatMap.mpr ⟨_,mem i hi.1 hi.2.1,?_⟩
     rw [line,walk];apply List.mem_cons.mpr;left
     have a := (ranges h _ (bound true hi)).1
     simp [cell,code,hd] at a
     simp [cell,code,hd,val,Int.add_mul,dist];split <;> omega
   · have t := hi
     unfold ok at t
     have a := v.mem_iff.mpr (memI.mpr (show 1≤m-d ∧ m-d<1+(m-1) by omega))
     obtain ⟨j,x,y,e⟩ := hasD s hi (by omega) a
     refine List.mem_flatMap.mpr ⟨_,mem j x y,?_⟩
     rw [line,walk];exact .tail _ e
 · simp only [I,List.length_map,List.length_range];omega

structure Foundations : Prop where
 shell : ∀ {A}, Shell A → Alpha A
 four : ∀ a b c d : Int, 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → HZ [a,b,c,d]
 paths : PathsAll

theorem fromFoundations (u : Foundations) (L : Arms)
 (n : L.length = 8 ∨ L.length = 9 ∨ L.length = 10) (p : Pos L) :
 Graceful L := graceful810 ⟨u.shell,u.four,tails u.paths (offset u.paths)⟩ L n p
#print axioms offset
#print axioms fromFoundations
end Spider.Pack
