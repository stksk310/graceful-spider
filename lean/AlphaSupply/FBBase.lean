import AlphaSupply.Routers
import AlphaSupply.FBWalk

/-!
# Finite bridge: soundness of the general test and the per-`n` bridge

`genB_sound`: whenever the boolean test `genB` (FBWalk) accepts a sorted tuple, one of the
proved general theorems (P22, P33, tiny families, uniform / joint / direct routers, three-arm
cone, with any arm as the tail) gives its α-labeling.  `bridge_at` combines a successful
kernel walk with the residual certificates into the finite bridge for one longest arm `n`.
-/
namespace AlphaSupply.FB
open Ariadne

theorem admB_sound {M r : ℕ} (h : admB M r = true) : EndpointPathAdmissible M r := by
  unfold admB at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq,
    bne_iff_ne, ne_eq] at h
  exact ⟨h.1, h.2⟩

theorem not_exc {a b c : ℕ} (h : exc3B a b c = false) : ¬ exceptional3 a b c := by
  intro he
  have hc : c ≤ 6 := by
    unfold exceptional3 at he
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at he
    omega
  simp [exc3B, hc, he] at h

theorem g3_sound {s1 s2 s3 τ : ℕ} (h : g3 s1 s2 s3 τ = true) : Alpha ![s1, s2, s3, τ] := by
  unfold g3 at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    Bool.not_eq_true', or_assoc] at h
  rcases h with h | h | h | h | h
  · exact Uni.uniform s1 s2 s3 τ h.1.1.1 h.1.1.2 h.1.2 h.2
  · exact Joint.joint s1 s2 s3 τ h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2 h.2
  · exact Double.direct4 s1 s2 s3 τ h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2 h.2
  · exact Double.direct23 s1 s2 s3 τ h.1.1.1.1.1 h.1.1.1.1.2 h.1.1.1.2 h.1.1.2 h.2
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    exact alpha_cone (a3 s1 s2 s3 h1 h2 h3 (not_exc h4)) (admB_sound h5)

theorem genB_sound {a b c n : ℕ} (h : genB a b c n = true) (h2 : 2 ≤ a) (hab : a ≤ b)
    (hbc : b ≤ c) (hcn : c ≤ n) (hn : 13 ≤ n) : Alpha ![a, b, c, n] := by
  unfold genB tinyB at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq, or_assoc] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h
  · obtain ⟨rfl, rfl⟩ := h; exact R10.p22 c n hbc hcn hn
  · obtain ⟨⟨rfl, rfl⟩, h⟩ := h; exact R10.p33 c n h hcn
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h; exact TinyFam.fam223 n hn
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h; exact TinyFam.fam233 n hn
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h; exact TinyFam.fam333 n hn
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h; exact TinyFam.fam344 n hn
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := h; exact TinyFam.fam445 n hn
  · exact g3_sound h
  · exact pm0132 (g3_sound h)
  · exact pm0312 (g3_sound h)
  · exact pm3012 (g3_sound h)

/-- The finite bridge for one longest arm `n`: a successful walk plus the two residual
certificate lists. -/
theorem bridge_at {n : ℕ} (hn : 13 ≤ n) (R1 R2 : List Q) (hw : checkN n R1 R2 = true)
    (h1 : RAll R1) (h2 : RAll R2) :
    ∀ a b c : ℕ, 2 ≤ a → a ≤ b → b ≤ c → c ≤ n → Alpha ![a, b, c, n] := by
  intro a b c ha hab hbc hcn
  rcases checkN_sound hw ha hab hbc hcn with h | h | h
  · exact genB_sound h ha hab hbc hcn hn
  · exact h1.mem _ h
  · exact h2.mem _ h

/-- One block `lo ≤ c ≤ hi` of the finite bridge for longest arm `n`; the block walk reads the
residual lists from offsets `k1`, `k2`. -/
theorem bridge_block {n lo hi k1 k2 : ℕ} (hn : 13 ≤ n) {R1 R2 : List Q}
    (hw : checkR n lo hi (R1.drop k1) (R2.drop k2) = true) (h1 : RAll R1) (h2 : RAll R2)
    {a b c : ℕ} (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hcn : c ≤ n) (hl : lo ≤ c)
    (hh : c ≤ hi) : Alpha ![a, b, c, n] := by
  rcases checkR_sound hw ha hab hbc hl hh with h | h | h
  · exact genB_sound h ha hab hbc hcn hn
  · exact h1.mem _ (List.mem_of_mem_drop h)
  · exact h2.mem _ (List.mem_of_mem_drop h)

end AlphaSupply.FB
