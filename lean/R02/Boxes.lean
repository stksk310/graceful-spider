import Cfour
namespace Spider.Pack
def boxCheck (L : Arms) (r : Rows) :=
 let i := I 1 (total L)
 (r.map size == L) && (r.flatMap id).isPerm i && (r.flatMap (walk 0)).isPerm i
theorem smallProof (L : Arms) (r : Rows) (h : boxCheck L r = true) : HZ L := by
 simp only [boxCheck,Bool.and_eq_true,beq_iff_eq,List.isPerm_iff] at h
 have g := rowsSheet r
 rw [h.1.1] at g
 exact finish (g.perm h.1.2 h.2).pack (by have := lengths g;omega)
def Box4 (L : Arms) (i : Int) (n : Nat) : Prop :=
 match n with
 | 0 => HZ L
 | n+1 => ∀ x : Int, i ≤ x → x ≤ 12 → Box4 (L++[x]) x n
theorem pushBox {L i n} (a : Box4 (L++[i]) i n) (b : Box4 L (i+1) (n+1)) :
 Box4 L i (n+1) := by
 rw [Box4] at b ⊢
 intro x hx hy
 by_cases h : x=i
 · subst x;exact a
 exact b x (by omega) hy
theorem stopBox {L n} : Box4 L 13 (n+1) := by rw [Box4];intros;omega
end Spider.Pack
