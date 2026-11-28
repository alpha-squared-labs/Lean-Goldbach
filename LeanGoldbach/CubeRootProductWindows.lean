/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootHardSeparation

/-! Finite separated sums for the monotone product windows. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Backward decrement of a window, including its terminal value at M. -/
def decreasingWindowIncrement (W : ℕ → ℝ) (M k : ℕ) : ℝ := W k - if k = M then 0 else W (k + 1)
/-- Forward increment of a window, including its initial value at one. -/
def increasingWindowIncrement (W : ℕ → ℝ) (k : ℕ) : ℝ := if k = 0 then W 1 else W (k + 1) - W k
/-- The decrements telescope from k to M to recover the value at k. -/
private theorem sum_decreasingWindowIncrement (W : ℕ → ℝ) {k M : ℕ} (hk : k ≤ M) :
    (∑ b ∈ Icc k M, decreasingWindowIncrement W M b) = W k := by
  have hSet : Icc k M = insert M (Ico k M) := by
    ext b
    simp only [Finset.mem_Icc, Finset.mem_insert, Finset.mem_Ico]
    omega
  have hSum : (∑ b ∈ Ico k M, decreasingWindowIncrement W M b) = W k - W M := calc
    _ = ∑ b ∈ Ico k M, (-W (b + 1) - -W b) := by
      refine Finset.sum_congr rfl fun b hb => ?_
      rw [decreasingWindowIncrement, ite_eq_right (Finset.mem_Ico.mp hb).2.ne]
      ring
    _ = _ := (Finset.sum_Ico_sub (fun b => -W b) hk).trans (by ring)
  rw [hSet, Finset.sum_insert (by simp), hSum]
  simp [decreasingWindowIncrement]
/-- The increments telescope from the start to recover the value at M. -/
private theorem sum_increasingWindowIncrement (W : ℕ → ℝ) {M : ℕ} (hM : 0 < M) :
    (∑ b ∈ range M, increasingWindowIncrement W b) = W M := by
  cases M with
  | zero => omega
  | succ M =>
    induction M with
    | zero => simp [increasingWindowIncrement]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih (Nat.succ_pos _), increasingWindowIncrement, ite_eq_right (Nat.succ_ne_zero _)]
      ring
/-- Decomposes a decreasing window into a weighted sum of upper-cutoff indicators. -/
private theorem decreasingWindow_eq_cutoffs (W : ℕ → ℝ) (M : ℕ) {k : ℕ} (hk : 0 < k) :
    (if k ≤ M then W k else 0) = ∑ b ∈ Icc 1 M, (if k ≤ b then decreasingWindowIncrement W M b else 0) := by
  by_cases h : k ≤ M
  · rw [ite_eq_left h, ← Finset.sum_filter]
    have hSet : (Icc 1 M).filter (fun b => k ≤ b) = Icc k M := by
      ext b
      simp only [Finset.mem_filter, Finset.mem_Icc]
      omega
    rw [hSet, sum_decreasingWindowIncrement W h]
  · rw [ite_eq_right h]
    symm
    exact Finset.sum_eq_zero fun b hb => ite_eq_right (fun hkb => h (hkb.trans (mem_Icc.mp hb).2))
/-- Decomposes a capped increasing window into a weighted sum of strict lower-cutoff indicators. -/
private theorem increasingWindow_eq_cutoffs (W : ℕ → ℝ) {M k : ℕ} (hM : 0 < M) (hk : 0 < k) :
    W (min M k) = ∑ b ∈ range M, (if b < k then increasingWindowIncrement W b else 0) := by
  rw [← Finset.sum_filter]
  have hSet : (range M).filter (fun b => b < k) = range (min M k) := by
    ext b
    simp only [Finset.mem_filter, Finset.mem_range, lt_min_iff]
  rw [hSet, sum_increasingWindowIncrement W (lt_min hM hk)]

/-- A product window that vanishes above the frequency cutoff is separated
by summing its values against upper-cutoff indicators. -/
theorem decreasingProductWindow_separation (W : ℕ → ℝ) {M m n : ℕ} (hm : 0 < m) (hn : 0 < n) (hN : n ≤ M) :
    ((if m * n ≤ M then W (m * n) else 0 : ℝ) : ℂ) =
      ∑ b ∈ Icc 1 M, ∑ j ∈ range (Nat.log 2 (M + 2) + 1), ∑ h : ZMod (M + 2),
        ((decreasingWindowIncrement W M b : ℂ) * ((M + 2 : ℕ) : ℂ)⁻¹) *
          (binaryOrderRight j h (b / m + 1) * binaryOrderLeft j h n) := by
  rw [decreasingWindow_eq_cutoffs W M (Nat.mul_pos hm hn), Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun b hb => ?_
  have hTerm : ((if m * n ≤ b then decreasingWindowIncrement W M b else 0 : ℝ) : ℂ) =
      (decreasingWindowIncrement W M b : ℂ) * (if m * n ≤ b then (1 : ℂ) else 0) := by
    split_ifs <;> simp
  rw [hTerm, nat_product_le_cutoff_indicator_separation (mem_Icc.mp hb).2 hm hN]
  simp only [Finset.mul_sum, mul_assoc]

/-- The increasing window uses strict lower cutoffs and is held constant
above the common bound. -/
theorem increasingProductWindow_separation (W : ℕ → ℝ) {M m n : ℕ} (hm : 0 < m) (hn : 0 < n) (hN : n ≤ M) :
    (W (min M (m * n)) : ℂ) =
      ∑ b ∈ range M, ∑ j ∈ range (Nat.log 2 (M + 2) + 1), ∑ h : ZMod (M + 2),
        ((increasingWindowIncrement W b : ℂ) * ((M + 2 : ℕ) : ℂ)⁻¹) *
          (binaryOrderLeft j h (b / m) * binaryOrderRight j h n) := by
  rw [increasingWindow_eq_cutoffs W (hn.trans_le hN) (Nat.mul_pos hm hn), Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun b hb => ?_
  have hTerm : ((if b < m * n then increasingWindowIncrement W b else 0 : ℝ) : ℂ) =
      (increasingWindowIncrement W b : ℂ) * (if b < m * n then (1 : ℂ) else 0) := by
    split_ifs <;> simp
  rw [hTerm, nat_cutoff_lt_product_indicator_separation (mem_range.mp hb).le hm hN]
  simp only [Finset.mul_sum, mul_assoc]
/-- Computes the amplitude sum of the separated expansion from the initial decreasing-window value. -/
theorem decreasingProductWindow_amplitudeSum (W : ℕ → ℝ) {M : ℕ} (hM : 0 < M)
    (hW : Antitone W) (hW₀ : 0 ≤ W M) :
    (∑ b ∈ Icc 1 M, ∑ _j ∈ range (Nat.log 2 (M + 2) + 1), ∑ _h : ZMod (M + 2),
      ‖(decreasingWindowIncrement W M b : ℂ) * ((M + 2 : ℕ) : ℂ)⁻¹‖) =
      W 1 * ((Nat.log 2 (M + 2) + 1 : ℕ) : ℝ) := by
  have hTerm (b : ℕ) (hb : b ∈ Icc 1 M) : 0 ≤ decreasingWindowIncrement W M b := by
    unfold decreasingWindowIncrement
    split_ifs with h
    · simpa only [h, sub_zero] using hW₀
    · exact sub_nonneg.mpr (hW (Nat.le_succ _))
  calc
    _ = ∑ b ∈ Icc 1 M, decreasingWindowIncrement W M b * ((Nat.log 2 (M + 2) + 1 : ℕ) : ℝ) := by
      refine Finset.sum_congr rfl fun b hb => ?_
      simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hTerm b hb)]
      simp_rw [← Finset.mul_sum]
      rw [nat_lt_indicator_amplitudeSum (M + 2)]
    _ = _ := by rw [← Finset.sum_mul, sum_decreasingWindowIncrement W hM]
/-- Computes the amplitude sum of the separated expansion from the terminal increasing-window value. -/
theorem increasingProductWindow_amplitudeSum (W : ℕ → ℝ) {M : ℕ} (hM : 0 < M)
    (hW : Monotone W) (hW₀ : 0 ≤ W 1) :
    (∑ b ∈ range M, ∑ _j ∈ range (Nat.log 2 (M + 2) + 1), ∑ _h : ZMod (M + 2),
      ‖(increasingWindowIncrement W b : ℂ) * ((M + 2 : ℕ) : ℂ)⁻¹‖) =
      W M * ((Nat.log 2 (M + 2) + 1 : ℕ) : ℝ) := by
  have hTerm (b : ℕ) : 0 ≤ increasingWindowIncrement W b := by
    unfold increasingWindowIncrement
    split_ifs
    · exact hW₀
    · exact sub_nonneg.mpr (hW (Nat.le_succ _))
  calc
    _ = ∑ b ∈ range M, increasingWindowIncrement W b * ((Nat.log 2 (M + 2) + 1 : ℕ) : ℝ) := by
      refine Finset.sum_congr rfl fun b _ => ?_
      simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg (hTerm b)]
      simp_rw [← Finset.mul_sum]
      rw [nat_lt_indicator_amplitudeSum (M + 2)]
    _ = _ := by rw [← Finset.sum_mul, sum_increasingWindowIncrement W hM]
/-- The rough product cutoff decreases with the integer argument. -/
theorem antitone_roughProductWindow_nat (x : Scale) : Antitone (fun n : ℕ => roughProductWindow x n) := by
  intro m n h
  unfold roughProductWindow
  have hX : 0 < x.X := by linarith [x.two_le]
  exact Real.smoothTransition.monotone (sub_le_sub_left
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr h) (by norm_num)) (by positivity)) _)
/-- The smooth lower cutoff selecting a long cofactor increases with the integer argument. -/
theorem monotone_cubeRootCofactorLengthWindow (x : Scale) {c : CubeRootCase} (p : CubeRootParameters c) :
    Monotone (fun n : ℕ => groupedLowerCut p.gap p.upper (roughAtomScale x n)) := by
  intro m n h
  have hGap : 0 ≤ p.gap / 8 := by linarith only [p.gap_pos]
  unfold groupedLowerCut roughAtomScale
  apply Real.smoothTransition.monotone
  apply div_le_div_of_nonneg_right _ hGap
  apply sub_le_sub_right
  apply div_le_div_of_nonneg_right _ (Real.log_nonneg (by linarith [x.two_le]))
  by_cases hm : m = 0
  · simpa only [hm, Nat.cast_zero, Real.log_zero] using Real.log_natCast_nonneg n
  · exact Real.log_le_log (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm)) (Nat.cast_le.mpr h)

end LeanGoldbach
