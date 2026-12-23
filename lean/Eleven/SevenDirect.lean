import Eleven.SevenDir0
import Eleven.SevenDir1
import Eleven.SevenDir2
import Eleven.SevenDir3
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace Spider11.Enum
open Spider Spider.Pack
open Spider.Cert
theorem direct_all : (missL.all fun n => ((direct0++direct1++direct2++direct3).map Prod.fst).contains n) = true := by
  decide +kernel

theorem miss_hz {n : Nat} (h : miss n = true) : HZ (digits n) := by
  obtain ⟨m,hm,e⟩ := List.any_eq_true.mp h
  have e := Nat.eq_of_beq_eq_true e
  subst e
  have := List.all_eq_true.mp direct_all _ hm
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp (List.contains_iff_mem.mp this)
  have all : ((direct0++direct1++direct2++direct3).all fun x => check (digits x.1) x.2) = true := by
    simp only [List.all_append, direct_ok0, direct_ok1, direct_ok2, direct_ok3, Bool.and_self]
  exact certify _ _ (List.all_eq_true.mp all _ hx)
#print axioms miss_hz
end Spider11.Enum
