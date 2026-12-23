import AlphaSupply.Complete
import Eleven.Quad21
import Eleven.RowSpec

/- Conditions corresponding to the row tables. The base enters only through its cut and total. -/
namespace Spider.Pack.Selection
open RowSpec
set_option maxHeartbeats 2500000
set_option maxRecDepth 6000

abbrev Step := Int × Int × Nat × Option Nat

def compile (t : Int) (rows : List Step) : List RowSpec :=
  let ws := rows.map Prod.fst
  rows.map fun (w,d,i,p) =>
    ⟨w, d, total (ws.drop i), p.map fun j => t + ((1+j:Nat):Int) + total ws⟩

def passes (s t : Int) (rows : List Step) :=
  guards (s+1) (compile t rows)

theorem finish {A T L : Arms} {u v j k : Int}
    (hz : HZ (A ++ T)) (hu : 1 ≤ u) (hv : 1 ≤ v) (hj : 1 ≤ j) (hk : 13 ≤ k)
    (perm : ([u,v,j,k] ++ T).Perm L) :
    Low (A ++ L) := by
  have hs := fourShell AlphaSupply.alphaBase u v j k hu hv hj hk
  have p : ([u,v,j,k] ++ (A ++ T)).Perm (A ++ L) := by
    rw [← List.append_assoc]
    apply List.Perm.trans (List.perm_append_comm.append_right T)
    rw [List.append_assoc]
    exact perm.append_left A
  exact (Spider.attach hs hz).perm p

theorem quad {a b c d : Int}
    (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ 21 ≤ a/2+b/2+c/2+d/2) : Alpha [a,b,c,d] := by
  by_cases h : 13 ≤ d
  · exact AlphaSupply.alphaBase.four _ _ _ _ (by omega) (by omega) (by omega) (by omega) h
  exact Cert.Quad21.supply (by omega)

end Spider.Pack.Selection
