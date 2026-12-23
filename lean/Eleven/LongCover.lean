import Eleven.TreeFixedWin
import Eleven.TreeFreeWin
import Eleven.LinkA
import Eleven.LinkB0
import Eleven.LinkB1
import Eleven.LinkB2
import Eleven.LinkB3
import Eleven.LinkB4
import Eleven.LinkB5
import Eleven.LinkC44
import Eleven.LinkC45
import Eleven.LinkC46
import Eleven.LinkB7
import Eleven.LinkB8
import Eleven.LinkB9
import Eleven.LinkB10
import Eleven.Reduce
/- Generated file. The integer covering `region → success` required by `reduce11`. -/
namespace Spider11
open Spider Spider.Pack Spider.Pack.Selection Spider11.Cut Spider11.Link
set_option maxHeartbeats 4000000
set_option maxRecDepth 1000000

theorem eu (x : Int) : 2*(x/2)+x%2 = x := by omega
theorem lt2 (x : Int) : 0 ≤ x%2 ∧ x%2 ≤ 1 := by omega

theorem fixedCover (s t c d e f g h i : Int)
    (p : d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ 14 ≤ s ∧ 11 ≤ d ∧ d ≤ s ∧ 21 ≤ g ∧ s < g ∧
      g ≤ s+d/2 ∧ i ≤ 2*(s+d/2) ∧ 0 ≤ t-2*s ∧ t-2*s ≤ 3 ∧ s ≤ 3*(d/2) ∧ t ≤ 3*d ∧ h ≤ s+g/2) :
    fixed s t d e f g h i := by
  obtain ⟨q,hq,z⟩ := fixedWin [s, t-2*s, c/2, c%2, d/2, d%2, e/2, e%2, f/2, f%2, g/2, g%2, h/2, h%2, i/2, i%2] rfl (by
    unfold fixedRegion
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483654, 2147483651, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483651, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483651, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483650, 2147483648, 2147483648, 2147483648, 2147483650, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483647, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483627, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483637, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483634, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    simp)
  simp only [fixedRoutes, List.mem_cons, List.not_mem_nil, or_false] at hq
  unfold fixed
  rcases hq with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · have H := r0 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inl H)
  · have H := r1 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inl H))
  · have H := r2 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inl H)))
  · have H := r3 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inl H))))
  · have H := r4 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inl H)))))
  · have H := r5 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inl H))))))
  · have H := r6 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))
  · have H := r7 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))
  · have H := r8 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))
  · have H := r9 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))
  · have H := r10 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))
  · have H := r11 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))
  · have H := r12 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))
  · have H := r13 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))
  · have H := r14 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))
  · have H := r15 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))
  · have H := r16 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))
  · have H := r17 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))
  · have H := r18 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))
  · have H := r19 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))
  · have H := r20 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))
  · have H := r21 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))
  · have H := r22 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))
  · have H := r23 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))
  · have H := r24 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))
  · have H := r25 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))
  · have H := r26 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))
  · have H := r27 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))
  · have H := r28 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))))
  · have H := r29 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))))
  · have H := r30 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))))))
  · have H := r31 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))))))
  · have H := r32 s t (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (H)))))))))))))))))))))))))))))))))

theorem freeCover (a b c d e f g h i : Int) (p0 : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ 21 ≤ g)
    (r : region a b c d e f g h i) (far : a/2+b/2+c/2+g/2 < h) : success a b c d e f g h i := by
  unfold region at r
  dsimp only at r
  obtain ⟨q,hq,z⟩ := freeWin [a/2+b/2+c/2, a%2+b%2+c%2, c/2, c%2, d/2, d%2, e/2, e%2, f/2, f%2, g/2, g%2, h/2, h%2, i/2, i%2] rfl (by
    unfold freeRegion
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483650, 2147483648, 2147483647, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483649, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483646, 2147483649, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483646, 2147483647, 2147483654, 2147483651, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483647, 2147483648, 2147483651, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483647, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483650, 2147483648, 2147483648, 2147483648, 2147483650, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483647, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483627, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483637, 2147483648, 2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483634, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483649, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    refine List.forall_mem_cons.mpr ⟨by
      rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)]
      simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O]
      omega, ?_⟩
    simp)
  simp only [freeRoutes, List.mem_cons, List.not_mem_nil, or_false] at hq
  unfold success
  rcases hq with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · have H := r0 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inl H)
  · have H := r1 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inl H))
  · have H := r2 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inl H)))
  · have H := r3 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inl H))))
  · have H := r4 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inl H)))))
  · have H := r5 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inl H))))))
  · have H := r6 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))
  · have H := r7 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))
  · have H := r8 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))
  · have H := r9 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))
  · have H := r10 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))
  · have H := r11 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))
  · have H := r12 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))
  · have H := r13 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))
  · have H := r14 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))
  · have H := r15 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))
  · have H := r16 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))
  · have H := r17 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))
  · have H := r18 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))
  · have H := r19 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))
  · have H := r20 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))
  · have H := r21 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))
  · have H := r22 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))
  · have H := r23 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))
  · have H := r24 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))
  · have H := r25 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))
  · have H := r26 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))
  · have H := r27 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))
  · have H := r28 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))))
  · have H := r29 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))))
  · have H := r30 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))))))))
  · have H := r31 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))))))))
  · have H := r32 (cut [a,b,c]) (total [a,b,c]) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i)
      (by
        have e1 : cut [a,b,c] = a/2+b/2+c/2 := by simp only [cut]; omega
        have e2 : total [a,b,c] - 2*(a/2+b/2+c/2) = a%2+b%2+c%2 := by simp only [total]; omega
        rw [e1, e2]; exact z)
    simp only [eu] at H
    exact .inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (H)))))))))))))))))))))))))))))))))
  · have H := r33 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inl H))
  · have H := r34 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inl H)))
  · have H := r35 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inl H))))
  · have H := r36 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inl H)))))
  · have H := r37 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inl H))))))
  · have H := r38 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inl H)))))))
  · have H := r39 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))
  · have H := r40 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))
  · have H := r41 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))
  · have H := r42 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))
  · have H := r43 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))
  · have H := r44 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))
  · have H := r45 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))
  · have H := r46 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))
  · have H := r47 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))
  · have H := r48 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))
  · have H := r49 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))
  · have H := r50 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))
  · have H := r51 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))
  · have H := r52 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))
  · have H := r53 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))
  · have H := r54 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))
  · have H := r55 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))
  · have H := r56 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H)))))))))))))))))))))))))
  · have H := r57 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl H))))))))))))))))))))))))))
  · have H := r58 (a/2) (a%2) (b/2) (b%2) (c/2) (c%2) (d/2) (d%2) (e/2) (e%2) (f/2) (f%2) (g/2) (g%2) (h/2) (h%2) (i/2) (i%2) (lt2 a) (lt2 b) (lt2 c) (lt2 d) (lt2 e) (lt2 f) (lt2 g) (lt2 h) (lt2 i) z
    simp only [eu] at H
    exact .inr (.inl (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (H)))))))))))))))))))))))))))
  · refine .inr (.inr ?_)
    simp only [List.forall_mem_cons] at z
    obtain ⟨z0, z1, z2, z3, -⟩ := z
    have y0 := ge z0 (by decide)
    rw [rd [2147483648, 2147483649, 2147483648, 2147483645, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)] at y0
    simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O] at y0
    have y1 := ge z1 (by decide)
    rw [rd [2147483648, 2147483648, 2147483648, 2147483648, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)] at y1
    simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O] at y1
    have y2 := ge z2 (by decide)
    rw [rd [2147483648, 2147483648, 2147483648, 2147483650, 2147483649, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)] at y2
    simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O] at y2
    have y3 := ge z3 (by decide)
    rw [rd [2147483647, 2147483648, 2147483648, 2147483652, 2147483650, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483648, 2147483646, 2147483647, 2147483648, 2147483648, 2147483648, 2147483648] _ (by decide)] at y3
    simp only [Cut.val, Cut.sdot, Cut.sum, Cut.O] at y3
    omega

theorem cover (a b c d e f g h i : Int) (p : 2 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ c ≤ d ∧ d ≤ e ∧ e ≤ f ∧ f ≤ g ∧ g ≤ h ∧ h ≤ i ∧ 21 ≤ g)
    (r : region a b c d e f g h i) : success a b c d e f g h i := by
  by_cases far : a/2+b/2+c/2+g/2 < h
  · exact freeCover a b c d e f g h i p r far
  · unfold region at r
    dsimp only at r
    exact .inl (fixedCover _ _ c d e f g h i (by simp only [cut, total]; omega))

#print axioms cover
end Spider11
