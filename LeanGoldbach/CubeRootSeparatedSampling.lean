/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProductWindows
import LeanGoldbach.CubeRootSampleExpansion

/-! Finite separated weights in the double-height bilinear estimate. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- A finite separation of a coupled weight on the two product factors. -/
structure FiniteBilinearWeight {α β : Type} (L : Finset α) (R : Finset β) (F : α → β → ℂ) where
  Index : Type
  terms : Finset Index
  amplitude : Index → ℂ
  left : Index → α → ℂ
  right : Index → β → ℂ
  norm_left (k : Index) (hk : k ∈ terms) (a : α) (ha : a ∈ L) : ‖left k a‖ ≤ 1
  norm_right (k : Index) (hk : k ∈ terms) (b : β) (hb : b ∈ R) : ‖right k b‖ ≤ 1
  weight_eq (a : α) (ha : a ∈ L) (b : β) (hb : b ∈ R) :
    F a b = ∑ k ∈ terms, amplitude k * (left k a * right k b)

namespace FiniteBilinearWeight

variable {α β : Type} {L : Finset α} {R : Finset β} {F G : α → β → ℂ}
/-- Total absolute coefficient weight of the finite separated expansion. -/
def amplitudeSum (S : FiniteBilinearWeight L R F) : ℝ := ∑ k ∈ S.terms, ‖S.amplitude k‖
/-- The sum of the norms of the separated coefficients is nonnegative. -/
theorem amplitudeSum_nonneg (S : FiniteBilinearWeight L R F) : 0 ≤ S.amplitudeSum :=
  Finset.sum_nonneg fun _ _ => norm_nonneg _
/-- Transports the separated expansion to a weight agreeing on the index rectangle. -/
def congr (S : FiniteBilinearWeight L R F) (h : ∀ l ∈ L, ∀ r ∈ R, F l r = G l r) :
    FiniteBilinearWeight L R G where
  Index := S.Index
  terms := S.terms
  amplitude := S.amplitude
  left := S.left
  right := S.right
  norm_left := S.norm_left
  norm_right := S.norm_right
  weight_eq l hl r hr := (h l hl r hr).symm.trans (S.weight_eq l hl r hr)
/-- One constant separated term represents the constant unit weight. -/
def one (L : Finset α) (R : Finset β) : FiniteBilinearWeight L R (fun _ _ => 1) where
  Index := Unit
  terms := univ
  amplitude _ := 1
  left _ _ := 1
  right _ _ := 1
  norm_left _ _ _ _ := norm_one.le
  norm_right _ _ _ _ := norm_one.le
  weight_eq _ _ _ _ := by simp
/-- The unit expansion has total amplitude one. -/
@[simp] theorem amplitudeSum_one (L : Finset α) (R : Finset β) : (one L R).amplitudeSum = 1 := by
  simp [amplitudeSum, one]

/-- Products of independent separations retain the product of the two
absolute amplitude sums. -/
def mul (S : FiniteBilinearWeight L R F) (T : FiniteBilinearWeight L R G) :
    FiniteBilinearWeight L R (fun a b => F a b * G a b) where
  Index := S.Index × T.Index
  terms := S.terms ×ˢ T.terms
  amplitude k := S.amplitude k.1 * T.amplitude k.2
  left k a := S.left k.1 a * T.left k.2 a
  right k b := S.right k.1 b * T.right k.2 b
  norm_left k hk a ha := by
    obtain ⟨hS, hT⟩ := mem_product.mp hk
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) (T.norm_left _ hT a ha)).trans (S.norm_left _ hS a ha)
  norm_right k hk b hb := by
    obtain ⟨hS, hT⟩ := mem_product.mp hk
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) (T.norm_right _ hT b hb)).trans (S.norm_right _ hS b hb)
  weight_eq a ha b hb := by
    rw [S.weight_eq a ha b hb, T.weight_eq a ha b hb, Finset.sum_product, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
/-- Total amplitudes multiply for the product expansion. -/
theorem amplitudeSum_mul (S : FiniteBilinearWeight L R F) (T : FiniteBilinearWeight L R G) :
    (S.mul T).amplitudeSum = S.amplitudeSum * T.amplitudeSum := by
  simp only [amplitudeSum, mul, Finset.sum_product, norm_mul, Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_comm
/-- Constructs a separated expansion for a finite product with amplitude at most the product of the budgets. -/
theorem exists_prod {ι : Type} (I : Finset ι) (W : ι → α → β → ℂ) (A : ι → ℝ)
    (h : ∀ i ∈ I, ∃ S : FiniteBilinearWeight L R (W i), S.amplitudeSum ≤ A i) :
    ∃ S : FiniteBilinearWeight L R (fun l r => ∏ i ∈ I, W i l r), S.amplitudeSum ≤ ∏ i ∈ I, A i := by
  classical
  induction I using Finset.induction_on with
  | empty =>
    simpa only [Finset.prod_empty] using ⟨one L R, (amplitudeSum_one L R).le⟩
  | insert i I hi ih =>
    obtain ⟨S, hS⟩ := h i (mem_insert_self _ _)
    obtain ⟨T, hT⟩ := ih (fun j hj => h j (mem_insert_of_mem hj))
    refine ⟨(S.mul T).congr (fun l _ r _ => (Finset.prod_insert (f := fun j => W j l r) hi).symm), ?_⟩
    change (S.mul T).amplitudeSum ≤ _
    rw [amplitudeSum_mul, Finset.prod_insert hi]
    exact mul_le_mul hS hT T.amplitudeSum_nonneg (S.amplitudeSum_nonneg.trans hS)

/-- The exact upper cutoff and the decreasing product window are separated
with a single absolute amplitude budget. -/
def decreasingProduct (W : ℕ → ℝ) (B : ℕ) (m : α → ℕ) (n : β → ℕ)
    (hm : ∀ a ∈ L, 0 < m a) (hn : ∀ b ∈ R, 0 < n b ∧ n b ≤ B) :
    FiniteBilinearWeight L R (fun a b => (if m a * n b ≤ B then W (m a * n b) else 0 : ℝ)) where
  Index := ℕ × ℕ × ZMod (B + 2)
  terms := Icc 1 B ×ˢ (range (Nat.log 2 (B + 2) + 1) ×ˢ univ)
  amplitude k := (decreasingWindowIncrement W B k.1 : ℂ) * ((B + 2 : ℕ) : ℂ)⁻¹
  left k a := binaryOrderRight k.2.1 k.2.2 (k.1 / m a + 1)
  right k b := binaryOrderLeft k.2.1 k.2.2 (n b)
  norm_left _ _ _ _ := norm_binaryOrderRight_le_one ..
  norm_right _ _ _ _ := norm_binaryOrderLeft_le_one ..
  weight_eq a ha b hb := by
    rw [Finset.sum_product]
    simp only [Finset.sum_product]
    exact decreasingProductWindow_separation W (hm a ha) (hn b hb).1 (hn b hb).2
/-- The decreasing product cutoff costs its initial value times the number of binary levels. -/
theorem amplitudeSum_decreasingProduct (W : ℕ → ℝ) {B : ℕ} (hB : 0 < B)
    (hW : Antitone W) (hW₀ : 0 ≤ W B) (m : α → ℕ) (n : β → ℕ)
    (hm : ∀ a ∈ L, 0 < m a) (hn : ∀ b ∈ R, 0 < n b ∧ n b ≤ B) :
    (decreasingProduct W B m n hm hn).amplitudeSum = W 1 * ((Nat.log 2 (B + 2) + 1 : ℕ) : ℝ) := by
  simpa only [amplitudeSum, decreasingProduct, Finset.sum_product] using decreasingProductWindow_amplitudeSum W hB hW hW₀

/-- An increasing factor is held constant above `B`. Its value above `B`
will be multiplied by the zero weight from the frequency cutoff. -/
def increasingProduct (W : ℕ → ℝ) (B : ℕ) (m : α → ℕ) (n : β → ℕ)
    (hm : ∀ a ∈ L, 0 < m a) (hn : ∀ b ∈ R, 0 < n b ∧ n b ≤ B) :
    FiniteBilinearWeight L R (fun a b => (W (min B (m a * n b)) : ℂ)) where
  Index := ℕ × ℕ × ZMod (B + 2)
  terms := range B ×ˢ (range (Nat.log 2 (B + 2) + 1) ×ˢ univ)
  amplitude k := (increasingWindowIncrement W k.1 : ℂ) * ((B + 2 : ℕ) : ℂ)⁻¹
  left k a := binaryOrderLeft k.2.1 k.2.2 (k.1 / m a)
  right k b := binaryOrderRight k.2.1 k.2.2 (n b)
  norm_left _ _ _ _ := norm_binaryOrderLeft_le_one ..
  norm_right _ _ _ _ := norm_binaryOrderRight_le_one ..
  weight_eq a ha b hb := by
    rw [Finset.sum_product]
    simp only [Finset.sum_product]
    exact increasingProductWindow_separation W (hm a ha) (hn b hb).1 (hn b hb).2
/-- The increasing product cutoff costs its terminal value times the number of binary levels. -/
theorem amplitudeSum_increasingProduct (W : ℕ → ℝ) {B : ℕ} (hB : 0 < B)
    (hW : Monotone W) (hW₀ : 0 ≤ W 1) (m : α → ℕ) (n : β → ℕ)
    (hm : ∀ a ∈ L, 0 < m a) (hn : ∀ b ∈ R, 0 < n b ∧ n b ≤ B) :
    (increasingProduct W B m n hm hn).amplitudeSum = W B * ((Nat.log 2 (B + 2) + 1 : ℕ) : ℝ) := by
  simpa only [amplitudeSum, increasingProduct, Finset.sum_product] using increasingProductWindow_amplitudeSum W hB hW hW₀

end FiniteBilinearWeight
/-- Reindexes the finite family of weighted bilinear boxes by natural numbers while preserving the sum and data. -/
private theorem exists_nat_indexed_bilinear_sums {κ : Type} (I : Finset κ)
    (boxes : κ → BilinearBox) (c w : κ → ℕ → ℂ) (a : κ → ℂ) :
    ∃ (J : Finset ℕ) (boxes' : ℕ → BilinearBox) (c' w' : ℕ → ℕ → ℂ) (a' : ℕ → ℂ),
      (∀ j ∈ J, ∃ k ∈ I, boxes' j = boxes k ∧ c' j = c k ∧ w' j = w k) ∧
      (∑ j ∈ J, ‖a' j‖) = ∑ k ∈ I, ‖a k‖ ∧
      ∀ x θ, (∑ j ∈ J, a' j * (boxes' j).exponentialSum x (c' j) (w' j) θ) =
        ∑ k ∈ I, a k * (boxes k).exponentialSum x (c k) (w k) θ := by
  let e := I.equivFin.symm
  let pick (j : ℕ) (hj : j < I.card) := (e ⟨j, hj⟩ : κ)
  let Y (j : ℕ) := if hj : j < I.card then boxes (pick j hj) else BilinearBox.dyadicFactors 1 1
  let C (j : ℕ) := if hj : j < I.card then c (pick j hj) else fun _ => 0
  let W (j : ℕ) := if hj : j < I.card then w (pick j hj) else fun _ => 0
  let A (j : ℕ) := if hj : j < I.card then a (pick j hj) else 0
  have hSum {E : Type} [AddCommMonoid E] (f : ℕ → E) (g : κ → E)
      (hEq : ∀ (j : Fin I.card), f j = g (e j)) : (∑ j ∈ range I.card, f j) = ∑ k ∈ I, g k := by
    rw [← Fin.sum_univ_eq_sum_range, ← Finset.sum_coe_sort I g]
    simp only [hEq]
    exact (e.sum_comp (fun k : ↥I => g k))
  refine ⟨range I.card, Y, C, W, A, ?_, ?_, ?_⟩
  · intro j hj
    have hj' := mem_range.mp hj
    exact ⟨pick j hj', (e ⟨j, hj'⟩).2, dite_eq_left hj', dite_eq_left hj', dite_eq_left hj'⟩
  · apply hSum
    intro j
    simp only [A, dite_eq_left j.isLt, pick]
  · intro x θ
    apply hSum
    intro j
    simp only [A, Y, C, W, dite_eq_left j.isLt, pick]
/-- Bilinear box at the specified pair of dyadic short- and long-factor scales. -/
private def dyadicProductBox (j : ℕ × ℕ) : BilinearBox where
  M := ((2 ^ j.1 : ℕ) : ℝ)
  P := ((2 ^ j.2 : ℕ) : ℝ)
  one_le_M := by exact_mod_cast (pow_pos (by decide : 0 < (2 : ℕ)) j.1)
  one_le_P := by exact_mod_cast (pow_pos (by decide : 0 < (2 : ℕ)) j.2)
/-- Identifies membership in a natural dyadic interval with the corresponding base-two logarithm. -/
private theorem mem_dyadicProductBox {a j : ℕ} (ha : 0 < a) :
    a ∈ Ico ⌈((2 ^ j : ℕ) : ℝ)⌉₊ ⌈2 * ((2 ^ j : ℕ) : ℝ)⌉₊ ↔ Nat.log 2 a = j := by
  rw [mem_Ico, Nat.ceil_natCast, Nat.lt_ceil]
  have hPow : (a : ℝ) < 2 * ((2 ^ j : ℕ) : ℝ) ↔ a < 2 ^ (j + 1) := by
    rw [pow_succ, mul_comm]
    exact_mod_cast Iff.rfl
  rw [hPow]
  constructor
  · exact fun h => Nat.log_eq_of_pow_le_of_lt_pow h.1 h.2
  · intro h
    rw [← h]
    exact ⟨Nat.pow_log_le_self 2 ha.ne', Nat.lt_pow_succ_log_self (by decide) a⟩
/-- Collecting left and right weights by their integer values preserves the bilinear exponential sum. -/
private theorem collectedBilinearBox_eq {α β : Type} (x : Scale) (b : BilinearBox)
    (L : Finset α) (R : Finset β) (m : α → ℕ) (n : β → ℕ) (u : α → ℂ) (v : β → ℂ)
    (hL : ∀ l ∈ L, m l ∈ b.shortIndices) (hR : ∀ r ∈ R, n r ∈ b.longIndices) (θ : Circle) :
    b.exponentialSum x (fun t => ∑ l ∈ L with m l = t, u l) (fun t => ∑ r ∈ R with n r = t, v r) θ =
      ∑ l ∈ L, ∑ r ∈ R, u l * v r *
        (x.damping (m l * n r : ℕ) : ℂ) * frequency (↑(m l * n r : ℕ)) θ := by
  let H (l r : ℕ) := (x.damping (l * r : ℕ) : ℂ) * frequency (↑(l * r : ℕ)) θ
  have hRvalue (l : ℕ) :
      (∑ t ∈ b.longIndices, (∑ r ∈ R with n r = t, v r) * H l t) = ∑ r ∈ R, v r * H l (n r) := by
    rw [← Finset.sum_fiberwise_of_maps_to hR (fun r => v r * H l (n r))]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun r hr => by rw [(mem_filter.mp hr).2]
  unfold BilinearBox.exponentialSum BilinearBox.sumOnShort
  calc
    _ = ∑ t ∈ b.shortIndices, (∑ l ∈ L with m l = t, u l) * ∑ r ∈ R, v r * H t (n r) := by
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [← hRvalue t, Finset.mul_sum]
      exact Finset.sum_congr rfl fun r _ => by dsimp only [H]; ring
    _ = ∑ l ∈ L, u l * ∑ r ∈ R, v r * H (m l) (n r) := by
      rw [← Finset.sum_fiberwise_of_maps_to hL (fun l => u l * ∑ r ∈ R, v r * H (m l) (n r))]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun l hl => by rw [(mem_filter.mp hl).2]
    _ = _ := by
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun r _ => by dsimp only [H]; ring

set_option maxHeartbeats 700000 in
/-- Expand the coupled sum in admissible dyadic boxes. Every nonzero coupled weight must lie in the
short-factor window and have product frequency at most H₀. -/
theorem finiteBilinearWeight_box_expansion {α β : Type} (x : Scale) (s : DualHeightParameters)
    (L : Finset α) (R : Finset β) (m : α → ℕ) (n : β → ℕ) (u : α → ℂ) (v : β → ℂ)
    (F : α → β → ℂ) (S : FiniteBilinearWeight L R F) {B : ℝ}
    (hm : ∀ l ∈ L, 0 < m l ∧ m l ≤ x.H0)
    (hn : ∀ r ∈ R, 0 < n r ∧ n r ≤ x.H0)
    (hL : ∀ t ≤ x.H0, (∑ l ∈ L with m l = t, ‖u l‖) ≤ B)
    (hR : ∀ t ≤ x.H0, (∑ r ∈ R with n r = t, ‖v r‖) ≤ B)
    (hF : ∀ l ∈ L, ∀ r ∈ R, F l r ≠ 0 →
      2 * x.X ^ s.lower ≤ (m l : ℝ) ∧ (m l : ℝ) ≤ x.X ^ s.upper ∧ m l * n r ≤ x.H0) :
    ∃ (I : Finset ℕ) (boxes : ℕ → BilinearBox) (coefLeft coefRight : ℕ → ℕ → ℂ) (amp : ℕ → ℂ),
      (∀ k ∈ I, (boxes k).productScale ≤ x.X * x.log ^ 2 ∧
        (boxes k).CoefficientsBounded (coefLeft k) (coefRight k) B ∧ (boxes k).cubeRootWindow x s) ∧
      (∑ k ∈ I, ‖amp k‖) ≤ ((Nat.log 2 x.H0 + 1 : ℕ) : ℝ) ^ 2 * S.amplitudeSum ∧
      ∀ θ, (∑ l ∈ L, ∑ r ∈ R, u l * v r * F l r *
        (x.damping (m l * n r : ℕ) : ℂ) * frequency (↑(m l * n r : ℕ)) θ) =
        ∑ k ∈ I, amp k * (boxes k).exponentialSum x (coefLeft k) (coefRight k) θ := by
  classical
  let J := range (Nat.log 2 x.H0 + 1) ×ˢ range (Nat.log 2 x.H0 + 1)
  let K := J.filter fun j => (dyadicProductBox j).cubeRootWindow x s ∧
    (dyadicProductBox j).productScale ≤ x.X * x.log ^ 2
  let L' (j : ℕ × ℕ) := L.filter fun l => Nat.log 2 (m l) = j.1
  let R' (j : ℕ × ℕ) := R.filter fun r => Nat.log 2 (n r) = j.2
  let U (j : (ℕ × ℕ) × S.Index) (t : ℕ) := ∑ l ∈ (L' j.1).filter (fun l => m l = t),
    u l * S.left j.2 l
  let V (j : (ℕ × ℕ) × S.Index) (t : ℕ) := ∑ r ∈ (R' j.1).filter (fun r => n r = t),
    v r * S.right j.2 r
  let W (l : α) (r : β) (θ : Circle) := u l * v r * F l r *
    (x.damping (m l * n r : ℕ) : ℂ) * frequency (↑(m l * n r : ℕ)) θ
  let key (t : α × β) := (Nat.log 2 (m t.1), Nat.log 2 (n t.2))
  have hKey (t : α × β) (ht : t ∈ L ×ˢ R) : key t ∈ J := by
    obtain ⟨hl, hr⟩ := mem_product.mp ht
    exact mem_product.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (Nat.log_mono_right (b := 2) (hm t.1 hl).2)),
      mem_range.mpr (Nat.lt_succ_of_le (Nat.log_mono_right (b := 2) (hn t.2 hr).2))⟩
  have hKeyK (t : α × β) (ht : t ∈ L ×ˢ R) (hW : F t.1 t.2 ≠ 0) : key t ∈ K := by
    obtain ⟨hl, hr⟩ := mem_product.mp ht
    obtain ⟨hLo, hHi, hProd⟩ := hF t.1 hl t.2 hr hW
    exact mem_filter.mpr ⟨hKey t ht, BilinearBox.dyadicFactors_window x s
      (hm t.1 hl).1 (hn t.2 hr).1 hLo hHi hProd⟩
  have hCollect (j : ℕ × ℕ) (θ : Circle) :
      (∑ t ∈ (L ×ˢ R).filter (fun t => key t = j), W t.1 t.2 θ) =
        ∑ l ∈ L' j, ∑ r ∈ R' j, W l r θ := by
    rcases j with ⟨j₁, j₂⟩
    have hSet : (L ×ˢ R).filter (fun t => key t = (j₁, j₂)) = L' (j₁, j₂) ×ˢ R' (j₁, j₂) := by
      ext t
      simp only [mem_filter, mem_product, L', R', key, Prod.mk.injEq]
      tauto
    rw [hSet, Finset.sum_product]
  have hU (j : (ℕ × ℕ) × S.Index) (hj : j.2 ∈ S.terms) (t : ℕ) : ‖U j t‖ ≤ B := by
    let M := (L' j.1).filter (fun l => m l = t)
    have hNonneg : 0 ≤ B := (Finset.sum_nonneg (fun _ _ => norm_nonneg _)).trans (hL 0 (Nat.zero_le _))
    rcases M.eq_empty_or_nonempty with h | ⟨l, hl⟩
    · simp only [U, show (L' j.1).filter (fun l => m l = t) = ∅ from h, Finset.sum_empty, norm_zero]
      exact hNonneg
    · have ht := (mem_filter.mp hl).2 ▸ (hm l (mem_filter.mp (mem_filter.mp hl).1).1).2
      calc
        _ ≤ ∑ l ∈ M, ‖u l * S.left j.2 l‖ := norm_sum_le _ _
        _ ≤ ∑ l ∈ M, ‖u l‖ := by
          refine Finset.sum_le_sum (fun a ha => ?_)
          rw [norm_mul]
          exact mul_le_of_le_one_right (norm_nonneg _) (S.norm_left _ hj a (mem_filter.mp (mem_filter.mp ha).1).1)
        _ ≤ ∑ l ∈ L with m l = t, ‖u l‖ := Finset.sum_le_sum_of_subset_of_nonneg
          (fun a ha => mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp ha).1).1, (mem_filter.mp ha).2⟩)
          (fun _ _ _ => norm_nonneg _)
        _ ≤ _ := hL t ht
  have hV (j : (ℕ × ℕ) × S.Index) (hj : j.2 ∈ S.terms) (t : ℕ) : ‖V j t‖ ≤ B := by
    let N := (R' j.1).filter (fun r => n r = t)
    have hNonneg : 0 ≤ B := (Finset.sum_nonneg (fun _ _ => norm_nonneg _)).trans (hR 0 (Nat.zero_le _))
    rcases N.eq_empty_or_nonempty with h | ⟨r, hr⟩
    · simp only [V, show (R' j.1).filter (fun r => n r = t) = ∅ from h, Finset.sum_empty, norm_zero]
      exact hNonneg
    · have ht := (mem_filter.mp hr).2 ▸ (hn r (mem_filter.mp (mem_filter.mp hr).1).1).2
      calc
        _ ≤ ∑ r ∈ N, ‖v r * S.right j.2 r‖ := norm_sum_le _ _
        _ ≤ ∑ r ∈ N, ‖v r‖ := by
          refine Finset.sum_le_sum (fun a ha => ?_)
          rw [norm_mul]
          exact mul_le_of_le_one_right (norm_nonneg _) (S.norm_right _ hj a (mem_filter.mp (mem_filter.mp ha).1).1)
        _ ≤ ∑ r ∈ R with n r = t, ‖v r‖ := Finset.sum_le_sum_of_subset_of_nonneg
          (fun a ha => mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp ha).1).1, (mem_filter.mp ha).2⟩)
          (fun _ _ _ => norm_nonneg _)
        _ ≤ _ := hR t ht
  obtain ⟨I, boxes, a, b, amp, hTerms, hAmp, hValue⟩ := exists_nat_indexed_bilinear_sums (K ×ˢ S.terms)
    (fun j => dyadicProductBox j.1) U V (fun j => S.amplitude j.2)
  refine ⟨I, boxes, a, b, amp, ?_, ?_, ?_⟩
  · intro k hk
    obtain ⟨j, hj, hBox, hA, hB'⟩ := hTerms k hk
    rw [hBox, hA, hB']
    obtain ⟨hJ, hA⟩ := mem_product.mp hj
    obtain ⟨hWindow, hScale⟩ := (mem_filter.mp hJ).2
    exact ⟨hScale, ⟨fun t _ => hU j hA t, fun t _ => hV j hA t⟩, hWindow⟩
  · rw [hAmp, Finset.sum_product]
    change (∑ _j ∈ K, S.amplitudeSum) ≤ _
    rw [Finset.sum_const, nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ (Finset.sum_nonneg (fun _ _ => norm_nonneg _))
    have hCount : K.card ≤ (Nat.log 2 x.H0 + 1) ^ 2 := by
      simpa only [J, Finset.card_product, Finset.card_range, pow_two] using Finset.card_filter_le J _
    exact_mod_cast hCount
  · intro θ
    rw [hValue, Finset.sum_product]
    calc
      _ = ∑ t ∈ L ×ˢ R, W t.1 t.2 θ := (Finset.sum_product _ _ _).symm
      _ = ∑ j ∈ J, ∑ t ∈ (L ×ˢ R).filter (fun t => key t = j), W t.1 t.2 θ :=
        (Finset.sum_fiberwise_of_maps_to hKey _).symm
      _ = ∑ j ∈ K, ∑ t ∈ (L ×ˢ R).filter (fun t => key t = j), W t.1 t.2 θ := by
        symm
        refine Finset.sum_subset (Finset.filter_subset _ _) fun j _ hj => Finset.sum_eq_zero fun t ht => ?_
        have hZero : F t.1 t.2 = 0 := by
          by_contra hne
          exact hj ((mem_filter.mp ht).2 ▸ hKeyK t (mem_filter.mp ht).1 hne)
        simp only [W, hZero, mul_zero, zero_mul]
      _ = _ := by
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [hCollect j θ]
        have hBox (k : S.Index) : (dyadicProductBox j).exponentialSum x (U (j, k)) (V (j, k)) θ =
            ∑ l ∈ L' j, ∑ r ∈ R' j, (u l * S.left k l) * (v r * S.right k r) *
              (x.damping (m l * n r : ℕ) : ℂ) * frequency (↑(m l * n r : ℕ)) θ := by
          refine collectedBilinearBox_eq x (dyadicProductBox j) (L' j) (R' j) m n _ _ ?_ ?_ θ
          · intro l hl
            exact (mem_dyadicProductBox (hm l (mem_filter.mp hl).1).1).mpr (mem_filter.mp hl).2
          · intro r hr
            exact (mem_dyadicProductBox (hn r (mem_filter.mp hr).1).1).mpr (mem_filter.mp hr).2
        simp_rw [hBox, Finset.mul_sum]
        rw [Finset.sum_comm (s := S.terms) (t := L' j)]
        refine Finset.sum_congr rfl fun l hl => ?_
        rw [Finset.sum_comm (s := S.terms) (t := R' j)]
        refine Finset.sum_congr rfl fun r hr => ?_
        dsimp only [W]
        rw [S.weight_eq l (mem_filter.mp hl).1 r (mem_filter.mp hr).1]
        simp only [Finset.sum_mul, Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _ => by ring

end LeanGoldbach
