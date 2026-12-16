import Long
namespace Spider.Pack
def Offset := ∀ (s x : Int) (n : Nat), 0 ≤ s → s < x →
 let T := List.replicate (n+1) x
 Pack T (I (s+1) (total T)) (I 1 (total T))
theorem equalTail {A} (h : Alpha A) (o : Offset) {x : Int} (n : Nat) (e : cut A < x) :
 HZ (A++List.replicate (n+1) x) := by
 have s : 0 ≤ cut A := by obtain ⟨_,_,_,_,_,_,i,_⟩ := h; exact i
 have hn : 0 ≤ total (List.replicate (n+1) x) := by
   rw [Equal.size]
   exact Int.mul_nonneg (by omega) (by omega)
 apply close h hn (Int.le_refl 0) (by omega)
 simpa using o _ _ n s e

theorem swapHZ {A : Arms} {x y : Int} (h : HZ (A++[x,y])) : HZ (A++[y,x]) := by
 have p : (A++[x,y]).Perm (A++[y,x]) := (List.Perm.swap _ _ []).append_left _
 obtain ⟨_,_,_,_,_,_,r,v,d,e⟩ := h
 exact ⟨_,_,_,_,_,_,r.perm p,sumPerm p ▸ v,sumPerm p ▸ d,e⟩

theorem tails (c : PathsAll) (o : Offset) {A T} (h : Alpha A) (p : Pos T)
 (t : Tail (cut A) (odds A) T) : HZ (A++T) := by
 cases t with
 | equal e => exact equalTail h o _ e
 | @pair x y g =>
   simp only [Pos,List.forall_mem_cons] at p
   rcases g with ⟨e,rfl⟩|b|b|b|b
   · exact equalTail h o 1 e
   · apply swapHZ;apply lowRow c h _ _ p.2.1 p.1
     unfold Two.Low Two.Alt Two.Last at b
     unfold Rank.D Two.Last;omega
   · exact swapHZ (fixLowRow c h _ _ p.2.1 p.1 b)
   · exact highRow c h _ _ p.1 p.2.1 b
   · exact fixHighRow c h _ _ p.1 p.2.1 b
 | nested a b => exact lowRow c h _ _ (p _ (by simp)) (p _ (by simp)) ⟨a,b⟩
 | J g => exact jRow c h _ _ _ (p _ (by simp)) (p _ (by simp)) (p _ (by simp)) g
 | T g => exact jRow c h _ _ _ (p _ (by simp)) (p _ (by simp)) (p _ (by simp)) g
 | R g => exact rRow c h _ _ _ (p _ (by simp)) (p _ (by simp)) (p _ (by simp)) g
 | fix e g => exact prefRow c h _ _ _ e (p _ (by simp)) (p _ (by simp)) g
 | four g b =>
   simp only [Pos,List.forall_mem_cons] at p
   rcases b with ⟨rfl,rfl,rfl⟩|⟨a,b,d,r⟩
   · exact fourRow0 c h _ _ _ _ p.1 p.2.1 p.2.2.1 p.2.2.2.1 g
   rcases r with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
   · exact fourRow1 c h _ _ _ _ a p.2.1 p.2.2.1 p.2.2.2.1 g
   · exact fourRow2 c h _ _ _ _ a b p.2.2.1 p.2.2.2.1 g
   · exact fourRow3 c h _ _ _ _ p.1 b p.2.2.1 p.2.2.2.1 g
   · exact fourRow4 c h _ _ _ _ p.1 b d p.2.2.2.1 g
   · exact fourRow5 c h _ _ _ _ p.1 p.2.1 d p.2.2.2.1 g
#print axioms tails
end Spider.Pack
