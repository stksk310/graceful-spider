import Paths
namespace Spider.Pack
def K (w dir : Int) := if dir=1 then (w+1)/2 else if dir= -1 then w/2 else 0
def Guard (a w m v dir : Int) :=
 if dir=1 then Rank.D w (v-a)
 else if dir= -1 then Rank.D w (a+(w+m)-1-v)
 else m=0 ∧ 0 ≤ v-a ∧ v-a < w

theorem takeStep {T P R H : Bag} (a w m v d dir y : Int) (pre : Bag)
 (hw : 1≤w ∧ w≤12) (hd : 0≤d) (hy : y=w+pre.length) (hl : Link pre v d)
 (hg : Guard a w m v dir) (t : Run (a+K w dir) T m P R H) :
 Run a (y::T) (w+m) (pre++P) (d::R) ((w+m)::H) := by
 have hm := t.1
 unfold Guard at hg
 unfold K at t
 split at hg
 · rename_i e
   rw [if_pos e] at t
   have r := (alternating hw hg).1
   unfold Rank.D at hg
   apply step hw.1 (by omega) (by omega) hy _ t
   apply tile hw.1 hm (by omega) (by omega) hd (.inl r)
   rw [show shift a ((w+1)/2) m (v-a)=v by unfold shift;split <;> omega]
   exact hl
 · rename_i e
   rw [if_neg e] at t
   split at hg
   · rename_i f
     rw [if_pos f] at t
     have r := (alternating hw hg).2
     unfold Rank.D at hg
     apply step hw.1 (by omega) (by omega) hy _ t
     apply tile hw.1 hm (by omega) (by omega) hd (.inl r)
     rw [show shift a (w/2) m (w-1-(a+(w+m)-1-v))=v by unfold shift;split <;> omega]
     exact hl
   · rename_i f
     rw [if_neg f] at t
     apply step hw.1 (by omega) (by omega) hy _ t
     apply tile hw.1 hm (by omega) (by omega) hd (.inr ⟨hg.1,terminal hw hg.2⟩)
     rw [show shift a 0 m (v-a)=v by unfold shift;split <;> omega]
     exact hl
end Spider.Pack
