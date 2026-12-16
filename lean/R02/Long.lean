import Extract
namespace Spider.Pack
set_option maxHeartbeats 0
set_option maxRecDepth 6000
structure PathsAll : Prop where
 alt : ∀ {w p}, 1 ≤ w → Rank.D w p → Path w p ((w+1)/2) ∧ Path w (w-1-p) (w/2)
 last : ∀ {w p}, 1 ≤ w → 0 ≤ p ∧ p < w → Path w p (-1)

theorem freeStep (c : PathsAll) {T P R H : Bag} (a w m v d dir y : Int) (pre : Bag)
 (hw : 1≤w) (hd : 0≤d) (hy : y=w+pre.length) (hl : Link pre v d)
 (hg : Guard a w m v dir) (t : Run (a+K w dir) T m P R H) :
 Run a (y::T) (w+m) (pre++P) (d::R) ((w+m)::H) := by
 have hm := t.1
 unfold Guard at hg
 unfold K at t
 split at hg
 · rename_i e
   rw [if_pos e] at t
   have r := (c.alt hw hg).1
   unfold Rank.D at hg
   apply step hw (by omega) (by omega) hy _ t
   apply tile hw hm (by omega) (by omega) hd (.inl r)
   rw [show shift a ((w+1)/2) m (v-a)=v by unfold shift;split <;> omega]
   exact hl
 · rename_i e
   rw [if_neg e] at t
   split at hg
   · rename_i f
     rw [if_pos f] at t
     have r := (c.alt hw hg).2
     unfold Rank.D at hg
     apply step hw (by omega) (by omega) hy _ t
     apply tile hw hm (by omega) (by omega) hd (.inl r)
     rw [show shift a (w/2) m (w-1-(a+(w+m)-1-v))=v by unfold shift;split <;> omega]
     exact hl
   · rename_i f
     rw [if_neg f] at t
     apply step hw (by omega) (by omega) hy _ t
     apply tile hw hm (by omega) (by omega) hd (.inr ⟨hg.1,c.last hw hg.2⟩)
     rw [show shift a 0 m (v-a)=v by unfold shift;split <;> omega]
     exact hl

theorem lowRow (c : PathsAll) {A} (h : Alpha A) (x y : Int)
 (hx : 1≤x) (hy : 1≤y)
 (g : Rank.D x (y-cut A-1) ∧ Two.Last y (x+y-(cut A+1+(x+1)/2))) : HZ (A++[x,y]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r1 := freeStep c ((cut A+1)+K x (1)) y 0 (x+y) (x+y) (0) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero y] at r1
 have r0 := freeStep c (cut A+1) x y y y (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 exact .refl []
theorem highRow (c : PathsAll) {A} (h : Alpha A) (x y : Int)
 (hx : 1≤x) (hy : 1≤y)
 (g : Two.High (cut A) x y) : HZ (A++[x,y]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r1 := freeStep c ((cut A+1)+K x (-1)) y 0 y y (0) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero y] at r1
 have r0 := freeStep c (cut A+1) x y (x+y) (x+y) (-1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 exact .refl []
theorem fixLowRow (c : PathsAll) {A} (h : Alpha A) (x y : Int)
 (hx : 1≤x) (hy : 1≤y)
 (g : Two.FixLow (cut A) (odds A) x y) : HZ (A++[x,y]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r1 := freeStep c ((cut A+1)+K (x-1) (-1)) y 0 ((x-1)+y) ((x-1)+y) (0) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero y] at r1
 have r0 := freeStep c (cut A+1) (x-1) y ((total A+((x-1)+y)+1+0)-y) y (-1) x [(total A+((x-1)+y)+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+((x-1)+y)+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
theorem fixHighRow (c : PathsAll) {A} (h : Alpha A) (x y : Int)
 (hx : 1≤x) (hy : 1≤y)
 (g : Two.FixHigh (cut A) (odds A) x y) : HZ (A++[x,y]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r1 := freeStep c ((cut A+1)+K (x-1) (1)) y 0 y y (0) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero y] at r1
 have r0 := freeStep c (cut A+1) (x-1) y ((total A+((x-1)+y)+1+0)-((x-1)+y)) ((x-1)+y) (1) x [(total A+((x-1)+y)+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+((x-1)+y)+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
theorem jRow (c : PathsAll) {A} (h : Alpha A) (x y z : Int)
 (hx : 1≤x) (hy : 1≤y) (hz : 1≤z)
 (g : Band.J (cut A) x y z) : HZ (A++[x,y,z]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r2 := freeStep c (((cut A+1)+K x (1))+K y (-1)) z 0 (y+z) (y+z) (0) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero z] at r2
 have r1 := freeStep c ((cut A+1)+K x (1)) y z (x+(y+z)) (x+(y+z)) (-1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x (y+z) z z (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 exact .refl []
theorem rRow (c : PathsAll) {A} (h : Alpha A) (x y z : Int)
 (hx : 1≤x) (hy : 1≤y) (hz : 1≤z)
 (g : Band.R (cut A) x y z) : HZ (A++[x,y,z]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r2 := freeStep c (((cut A+1)+K x (-1))+K y (1)) z 0 (y+z) (y+z) (0) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero z] at r2
 have r1 := freeStep c ((cut A+1)+K x (-1)) y z z z (1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x (y+z) (x+(y+z)) (x+(y+z)) (-1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 exact .refl []
theorem prefRow (c : PathsAll) {A} (h : Alpha A) (x y z : Int)
 (hx : 2≤x) (hy : 1≤y) (hz : 1≤z)
 (g : Bridge.fixedFirst (cut A) (odds A) x y z) : HZ (A++[x,y,z]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r2 := freeStep c (((cut A+1)+K (x-1) (-1))+K y (-1)) z 0 (y+z) (y+z) (0) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero z] at r2
 have r1 := freeStep c ((cut A+1)+K (x-1) (-1)) y z ((x-1)+(y+z)) ((x-1)+(y+z)) (-1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) (x-1) (y+z) ((total A+((x-1)+(y+z))+1+0)-z) z (-1) x [(total A+((x-1)+(y+z))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+((x-1)+(y+z))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
theorem fourRow0 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 1≤x) (hy : 1≤y) (hz : 1≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (-1) (-1) (-1)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K x (1))+K y (-1))+K z (1)) t 0 (y+(z+t)) (y+(z+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K x (1))+K y (-1)) z t (z+t) (z+t) (1) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K x (1)) y (z+t) (x+(y+(z+t))) (x+(y+(z+t))) (-1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x (y+(z+t)) t t (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 exact .refl []
theorem fourRow1 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 2≤x) (hy : 1≤y) (hz : 1≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (0) (-1) (-1)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K (x-1) (-1))+K y (-1))+K z (1)) t 0 (y+(z+t)) (y+(z+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K (x-1) (-1))+K y (-1)) z t (z+t) (z+t) (1) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K (x-1) (-1)) y (z+t) ((x-1)+(y+(z+t))) ((x-1)+(y+(z+t))) (-1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) (x-1) (y+(z+t)) ((total A+((x-1)+(y+(z+t)))+1+0)-t) t (-1) x [(total A+((x-1)+(y+(z+t)))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+((x-1)+(y+(z+t)))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
theorem fourRow2 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 2≤x) (hy : 2≤y) (hz : 1≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (1) (0) (-1)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K (x-1) (-1))+K (y-1) (1))+K z (1)) t 0 ((y-1)+(z+t)) ((y-1)+(z+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K (x-1) (-1))+K (y-1) (1)) z t (z+t) (z+t) (1) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K (x-1) (-1)) (y-1) (z+t) ((total A+((x-1)+((y-1)+(z+t)))+1+0)-((x-1)+((y-1)+(z+t)))) ((x-1)+((y-1)+(z+t))) (1) y [(total A+((x-1)+((y-1)+(z+t)))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) (x-1) ((y-1)+(z+t)) ((total A+((x-1)+((y-1)+(z+t)))+1+1)-t) t (-1) x [(total A+((x-1)+((y-1)+(z+t)))+1+1)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+((x-1)+((y-1)+(z+t)))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [Int.add_comm (0:Int),Int.add_comm (1:Int) (total A+((x-1)+((y-1)+(z+t)))+1)] <;> first | exact .refl _ | shuffle
theorem fourRow3 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 1≤x) (hy : 2≤y) (hz : 1≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (-1) (0) (-1)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K x (1))+K (y-1) (1))+K z (1)) t 0 ((y-1)+(z+t)) ((y-1)+(z+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K x (1))+K (y-1) (1)) z t (z+t) (z+t) (1) z []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K x (1)) (y-1) (z+t) ((total A+(x+((y-1)+(z+t)))+1+0)-(x+((y-1)+(z+t)))) (x+((y-1)+(z+t))) (1) y [(total A+(x+((y-1)+(z+t)))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x ((y-1)+(z+t)) t t (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+(x+((y-1)+(z+t)))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
theorem fourRow4 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 1≤x) (hy : 2≤y) (hz : 2≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (-1) (0) (1)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K x (1))+K (y-1) (1))+K (z-1) (-1)) t 0 ((y-1)+((z-1)+t)) ((y-1)+((z-1)+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K x (1))+K (y-1) (1)) (z-1) t ((total A+(x+((y-1)+((z-1)+t)))+1+1)-((z-1)+t)) ((z-1)+t) (-1) z [(total A+(x+((y-1)+((z-1)+t)))+1+1)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K x (1)) (y-1) ((z-1)+t) ((total A+(x+((y-1)+((z-1)+t)))+1+0)-(x+((y-1)+((z-1)+t)))) (x+((y-1)+((z-1)+t))) (1) y [(total A+(x+((y-1)+((z-1)+t)))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x ((y-1)+((z-1)+t)) t t (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+(x+((y-1)+((z-1)+t)))+1) 2)
 have ex (z : Int) : I z 2 = [(0:Int)+z,(1:Int)+z] := by rfl
 rw [ex];simp only [Int.add_comm (0:Int),Int.add_comm (1:Int) (total A+(x+((y-1)+((z-1)+t)))+1)] <;> first | exact .refl _ | shuffle
theorem fourRow5 (c : PathsAll) {A} (h : Alpha A) (x y z t : Int)
 (hx : 1≤x) (hy : 1≤y) (hz : 2≤z) (ht : 1≤t)
 (g : Bridge.J (cut A) (odds A) x y z t (-1) (-1) (0)) : HZ (A++[x,y,z,t]) := by
 have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,i,j,_⟩ := h;omega
 simp only [Two.Low,Two.High,Two.FixLow,Two.FixHigh,Two.Last,Two.Alt,Band.J,Band.R,Band.ok,Bridge.J,Bridge.fixedFirst,Bridge.alt,Bridge.last,Rank.D,odds,show (-1:Int)<0 by decide,show ¬(0:Int)<0 by decide,show ¬(1:Int)<0 by decide,if_pos,if_neg,if_false,if_true] at g
 have r3 := freeStep c ((((cut A+1)+K x (1))+K y (-1))+K (z-1) (-1)) t 0 (y+((z-1)+t)) (y+((z-1)+t)) (0) t []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   (startRun _)
 rw [Int.add_zero t] at r3
 have r2 := freeStep c (((cut A+1)+K x (1))+K y (-1)) (z-1) t ((total A+(x+(y+((z-1)+t)))+1+0)-((z-1)+t)) ((z-1)+t) (-1) z [(total A+(x+(y+((z-1)+t)))+1+0)]
   (by omega) (by omega) (by simp;try omega) (Or.inr ⟨_,rfl,by omega,by omega⟩)
   (by simp [Guard,K,Rank.D];omega)
   r3
 have r1 := freeStep c ((cut A+1)+K x (1)) y ((z-1)+t) (x+(y+((z-1)+t))) (x+(y+((z-1)+t))) (-1) y []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r2
 have r0 := freeStep c (cut A+1) x (y+((z-1)+t)) t t (1) x []
   (by omega) (by omega) (by simp;try omega) (Or.inl ⟨rfl,rfl⟩)
   (by simp [Guard,K,Rank.D];omega)
   r1
 refine endRun h r0 (by first | exact .refl _ | shuffle) ?_
 change List.Perm _ (I (total A+(x+(y+((z-1)+t)))+1) 1)
 have ex (z : Int) : I z 1 = [(0:Int)+z] := by rfl
 rw [ex,Int.zero_add,Int.add_zero];exact .refl _
end Spider.Pack
