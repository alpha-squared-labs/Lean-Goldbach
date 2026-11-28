/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootBasicCofactorValues
import LeanGoldbach.CubeRootCofactorEnvelope31
import LeanGoldbach.CubeRootLastRowDensity

/-! The ordinary residual grid bounds the actual compensation for a marked
projection whose coordinate sum lies in a prescribed interval. -/

noncomputable section
open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- An empty sum interval contributes zero cofactor density. -/
private theorem cofactorDensity_empty (n : ℕ) (v : ℝ) : cubeRootCofactorDensity ∅ n v = 0 := by
  unfold cubeRootCofactorDensity cubeRootCofactorPowerDensity cubeRootCofactorHarmonic
  simp
/-- The cofactor cap of any interval is nonnegative. -/
private theorem intervalCap_nonneg (l u : ℚ) : 0 ≤ CubeRootIntervalCofactorCap l u := by
  unfold CubeRootIntervalCofactorCap
  positivity

/-- The two cofactor exclusions imply the grid bound on each normalized
fiber. The strip caused by the smoothed roughness cutoff is uniform in arity. -/
theorem cubeRootProjectedCofactorDensity_le_interval {r : ℕ} (p : CubeRootParameters .saving31Over200)
    (a : Fin r → ℝ) (n : ℕ) (l u : ℚ)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j)
    (hInterval : p.upper < 1-∑ i, a i → 1-∑ i, a i ∈ Set.Icc (l : ℝ) (u : ℝ) ∧ 1-∑ i, a i ≤ 37/40) :
    cubeRootCofactorDensity (cubeRootProjectedCofactorSet p a) n (1-∑ i, a i) ≤
      (CubeRootIntervalCofactorCap l u : ℝ) + (400/7)^2*(3*p.gap/8) := by
  let v := 1-∑ i, a i
  have hw : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
  have hlower : p.lower = 31/100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hupper : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  by_cases hLong : p.upper < v
  swap
  · have hEmpty : cubeRootProjectedCofactorSet p a = ∅ := if_neg hLong
    rw [hEmpty, cofactorDensity_empty]
    exact add_nonneg (Rat.cast_nonneg.mpr (intervalCap_nonneg l u))
      (mul_nonneg (sq_nonneg _) (by linarith only [p.gap_pos]))
  obtain ⟨hBounds, hTop⟩ := hInterval hLong
  change v ∈ Set.Icc _ _ at hBounds
  change v ≤ _ at hTop
  obtain ⟨j, hj, i, hi, hCell⟩ := cubeRoot31CofactorBucket_exists (v := v)
    ⟨hupper ▸ hLong.le, by linarith only [hTop]⟩
  obtain ⟨hji, hij⟩ := mem_Ico.mp hi
  have hjLo : (8*j : ℕ) ≤ i := hji
  have hL : (7/3200:ℝ)*j ≤ v := by
    have h' : 8*(j:ℝ) ≤ i := by exact_mod_cast hjLo
    linarith only [hCell.1, h']
  have hR : v < (7/3200:ℝ)*(j+1) := by
    have h' : (i:ℝ)+1 ≤ 8*j+8 := by exact_mod_cast hij
    linarith only [hCell.2, h']
  have hj' : j ∈ Icc 157 422 := by
    refine mem_Icc.mpr ⟨(mem_Icc.mp hj).1, ?_⟩
    by_contra! hc
    have h' : (423:ℝ) ≤ j := by exact_mod_cast hc
    linarith only [hL, hTop, h']
  have hBin : j ∈ cubeRootIntervalCofactorBins l u := by
    apply mem_filter.mpr
    refine ⟨hj', ?_, ?_⟩
    · apply (Rat.cast_le (K := ℝ)).mp
      push_cast
      exact hL.trans hBounds.2
    · apply (Rat.cast_lt (K := ℝ)).mp
      push_cast
      exact hBounds.1.trans_lt hR
  have hCap := (hBuckets j hj').trans (Finset.le_sup (f := cubeRootBasicCofactorCapUnits) hBin)
  let w₀ := p.compensationRoughExponent - p.gap/8
  have hFloor : w₀ = 7/200 - 3*p.gap/8 := by dsimp [w₀, CubeRootParameters.compensationRoughExponent]; rw [hw]; ring
  have h := cubeRoot31CofactorDensity_le_bucket_add_strip (n := n) (w₀ := w₀) (mem_Icc.mp hj).1 hji hij hCell
    (by linarith only [hFloor, p.gap_lt]) (by linarith only [hFloor,p.gap_pos])
    (measurableSet_cubeRootProjectedCofactorSet p a) (cubeRootProjectedCofactorSet_subset_floor p a) (fun z hz => by
      rw [cubeRootProjectedCofactorSet, if_pos hLong] at hz
      have hzTop : z ≤ v := hz.1.2
      have hzCut := hz.2
      simp only [Set.mem_union, not_or] at hzCut
      refine ⟨?_, ?_, ?_⟩
      · push_cast
        linarith only [hzTop, hR]
      · simpa only [hlower, hupper] using hzCut.1.1
      · intro hzBad
        apply hzCut.1.2
        change v-p.upper ≤ z ∧ z ≤ v-p.lower
        rw [hlower, hupper]
        push_cast at hzBad
        constructor <;> linarith only [hzBad.1, hzBad.2, hL, hR])
  have hCast : ((cubeRoot31CofactorBucketUnits j : ℕ) : ℝ)/350000000 ≤ (CubeRootIntervalCofactorCap l u : ℝ) := by
    unfold CubeRootIntervalCofactorCap
    push_cast
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr hCap) (by norm_num)
  rw [hFloor, sub_sub_cancel] at h
  exact h.trans (add_le_add hCast le_rfl)

/-- Enlarge each end of the range of marked sums by 10⁻¹⁶. This includes
both the support neighborhood and the central dilation of the actual mark. -/
theorem cubeRootMarkedDensity_projected_le_interval {r : ℕ} (x : Scale) (p : CubeRootParameters .saving31Over200)
    (w : (Fin r → ℝ) → ℝ) (hw : ContDiff ℝ ∞ w) (hr : 3 ≤ r) {u C : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap/8) (hGap : p.gap ≤ 1/10^30)
    (hC : 0 ≤ C) (hRange : ∀ a, w a ∈ Set.Icc 0 C)
    (lo hi : ℚ) {L : Set (Fin r → ℝ)} (hL : IsCompact L)
    (hLP : ∀ a ∈ L, ∀ j, 1/32 < a j) (hSupport : ∀ a, w a ≠ 0 → a ∈ L)
    (hSum : ∀ a ∈ L, (lo:ℝ)-1/(2*10^16) ≤ ∑ j, a j ∧ ∑ j, a j ≤ (hi:ℝ)+1/(2*10^16))
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight w) u ≤ (x.damping u * roughProductWindow x u) *
      ((C * ((CubeRootIntervalCofactorCap (1-hi-1/10^16) (1-lo+1/10^16) : ℝ) + 1/10^25)) *
        ∫ a in L, ∏ i, (a i)⁻¹) := by
  rw [cubeRootMarkedDensity_projected_eq_sum]
  apply cubeRootProjectedMarkedTupleDensity_sum_le_residualCap x p w hw (by omega) _ hu hScale hC hRange hL
    (fun a ha i => lt_trans (by norm_num) (hLP a ha i)) hSupport
  intro a ha
  let s := Real.log u / Real.log x.X
  have hs : 0 < s := div_pos (Real.log_pos hu) (Real.log_pos (by linarith only [x.two_le]))
  have hDil : |s-1| ≤ p.gap/8 := hScale
  have hInterval (hLong : p.upper < 1-∑ i, a i) :
      1-∑ i, a i ∈ Set.Icc ((1-hi-1/10^16 : ℚ) : ℝ) ((1-lo+1/10^16 : ℚ) : ℝ) ∧
      1-∑ i, a i ≤ 37/40 := by
    have hA (i : Fin r) : 1/40 ≤ a i := by
      have hh := hLP _ ha i
      change 1/32 < s*a i at hh
      have hB : s ≤ 5/4 := by linarith only [(abs_le.mp hDil).2, hGap]
      by_contra! hn
      have hLe := mul_lt_mul_of_pos_left hn hs
      linarith only [hh,hLe,hB]
    have hLower : (3:ℝ)/40 ≤ ∑ i, a i := by
      have hR : (3:ℝ) ≤ r := by exact_mod_cast hr
      have hh := Finset.sum_le_sum (s := univ) (fun i _ => hA i)
      simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at hh
      linarith only [hh,hR]
    have hUpper : (∑ i, a i) ≤ 1 := by
      have hB : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
      linarith only [hB, hLong]
    have hErr : |(s-1)*(∑ i, a i)| ≤ p.gap/8 := by
      rw [abs_mul, abs_of_nonneg (by linarith only [hLower] : 0 ≤ ∑ i, a i)]
      exact (mul_le_of_le_one_right (abs_nonneg _) hUpper).trans hDil
    have hh := hSum _ ha
    change (lo:ℝ)-_ ≤ ∑ i, s*a i ∧ ∑ i, s*a i ≤ (hi:ℝ)+_ at hh
    rw [← mul_sum] at hh
    push_cast
    obtain ⟨h₀,h₁⟩ := abs_le.mp hErr
    rw [sub_mul, one_mul] at h₀ h₁
    constructor
    · constructor <;> linarith only [h₀, h₁, hh.1, hh.2, hGap]
    · linarith only [hLower]
  exact (cubeRootProjectedCofactorDensity_le_interval p a _ _ _ hBuckets hInterval).trans
    (add_le_add le_rfl (by linarith only [hGap]))

end LeanGoldbach
