/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSimplexMeasure
import LeanGoldbach.CubeRootExponentDensity
import LeanGoldbach.CubeRootOrderedModes

/-! Direct densities in the exponent simplex. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- Scaling a nonnegative simplex tuple close to one moves each subset sum by the same tolerance. -/
theorem roughBlockScale_close_of_scale {k : ℕ} {θ : Fin k → ℝ} (hθ : ∀ i, 0 ≤ θ i)
    (hSum : ∑ i, θ i = 1) {scale tolerance : ℝ} (hScale : |scale - 1| ≤ tolerance)
    (S : Finset (Fin k)) : |roughBlockScale (fun i => scale * θ i) S - roughBlockScale θ S| ≤ tolerance := by
  have h₀ : 0 ≤ roughBlockScale θ S := Finset.sum_nonneg (fun i _ => hθ i)
  have h₁ : roughBlockScale θ S ≤ 1 :=
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun i _ _ => hθ i)).trans_eq hSum
  have hScaleS : roughBlockScale (fun i => scale * θ i) S = scale * roughBlockScale θ S := by
    simp only [roughBlockScale, Finset.mul_sum]
  rw [hScaleS, ← sub_one_mul, abs_mul, abs_of_nonneg h₀]
  exact (mul_le_of_le_one_right (abs_nonneg _) h₁).trans hScale
/-- The exponent-coordinate weight is measurable as a function of the exponent. -/
theorem measurable_cubeRootExponentCoordinateWeight (x : Scale) (cutoff : ℝ) {u : ℝ} (hu : 1 < u) :
    Measurable (cubeRootExponentCoordinateWeight x cutoff u) := by
  unfold cubeRootExponentCoordinateWeight
  have hExp : Continuous (fun s : ℝ => u ^ s) :=
    continuous_iff_continuousAt.mpr (fun _ => Real.continuousAt_const_rpow (zero_lt_one.trans hu).ne')
  have hPrime : Continuous (groupedPrimeWindow cutoff) := by
    unfold groupedPrimeWindow
    fun_prop
  exact ((hPrime.measurable.indicator measurableSet_Icc).comp hExp.measurable).div measurable_id
/-- An exponent outside the positive range contributes zero to the coordinate weight under the stated scale hypotheses. -/
theorem cubeRootExponentCoordinateWeight_eq_zero_of_nonpos (x : Scale) {cutoff u θ : ℝ}
    (hc : 1 ≤ cutoff) (hu : 1 < u) (hθ : θ ≤ 0) : cubeRootExponentCoordinateWeight x cutoff u θ = 0 := by
  have h : u ^ θ ≤ 1 := by
    simpa only [Real.rpow_zero] using (Real.strictMono_rpow_of_base_gt_one hu).monotone hθ
  exact cubeRootExponentCoordinateWeight_eq_zero_of_le_cutoff x (zero_lt_one.trans_le hc) (h.trans hc)

/-- A central direct signal is bounded by the harmonic integral over a compact
region covering the tuples with a positive multiplier on the selected sign. -/
theorem cubeRootWindowTupleDensity_le_of_activeSimplexCover {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (part : RoughLogPart) {k : ℕ}
    (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ)
    (hW : ContDiff ℝ ∞ (window (k + 1) (fun _ => 1)))
    (hW₀ : ∀ θ, 0 ≤ window (k + 1) (fun _ => 1) θ) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    {K : Set (Fin (k + 1) → ℝ)} (hK : IsCompact K) (hSum : ∀ θ ∈ K, ∑ i, θ i = 1)
    (hCoords : ∀ θ ∈ K, ∀ i, 0 < θ i) {C : ℝ} (hC : 0 ≤ C)
    (hClassify : ∀ θ : Fin (k + 1) → ℝ, (∀ i, θ i ∈ Set.Ioo p.width p.lower) → (∑ i, θ i = 1) →
      let absolute : Fin (k + 1) → ℝ := fun i => (Real.log u / Real.log x.X) * θ i
      cubeRootDeletionProduct p absolute ≠ 0 →
      (∀ S : Finset (Fin (k + 1)), S.Nonempty → |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8) →
      0 < window (k + 1) (fun _ => 1) absolute →
      0 < part.multiplier (roughPartitionMultiplier absolute (cubeRootBlockWindow p)) →
      ∃ ρ : Equiv.Perm (Fin (k + 1)), θ ∘ ρ ∈ K ∧
        part.multiplier (roughPartitionMultiplier absolute (cubeRootBlockWindow p)) *
          window (k + 1) (fun _ => 1) absolute ≤ C) :
    cubeRootContinuousTupleDensity x (k := k) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) *
        (C * ∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic 1 a) := by
  let t := cubeRootSimplexLift (k := k) 1
  let a (v : Fin k → ℝ) (i : Fin (k + 1)) := (Real.log u / Real.log x.X) * t v i
  let q (v : Fin k → ℝ) (i : Fin (k + 1)) := cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u (t v i)
  let W := cubeRootPartLogWindow p part (window (k + 1) (fun _ => 1))
  let G (v : Fin k → ℝ) := W (a v) * ∏ i, q v i
  have hFormula (v : Fin k → ℝ) : G v = (cubeRootDeletionProduct p (a v) *
      part.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
      window (k + 1) (fun _ => 1) (a v) / ((k + 1).factorial : ℝ)) * ∏ i, q v i := by
    unfold G W cubeRootPartLogWindow
    rw [← cubeRootPartition_weight_eq_smooth]
  have hNonneg (v : Fin k → ℝ) (i : Fin (k + 1)) : 0 ≤ q v i :=
    (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1
  have hG₀ (v : Fin k → ℝ) : 0 ≤ G v := by
    rw [hFormula]
    exact mul_nonneg (div_nonneg (mul_nonneg (mul_nonneg (cubeRootDeletionProduct_mem_unitInterval p _).1
      (part.multiplier_nonneg _)) (hW₀ _)) (Nat.cast_nonneg _)) (Finset.prod_nonneg (fun i _ => hNonneg v i))
  have hCont (i : Fin (k + 1)) : Continuous (fun v => t v i) :=
    (continuous_apply i).comp (continuous_cubeRootSimplexLift 1)
  have hMeas : Measurable G := by
    have ha : Continuous a := continuous_pi (fun i => (hCont i).const_mul _)
    exact ((contDiff_cubeRootPartLogWindow p part _ hW).continuous.measurable.comp ha.measurable).mul
      (Finset.measurable_fun_prod _ (fun i _ => (measurable_cubeRootExponentCoordinateWeight x _ hu).comp (hCont i).measurable))
  have hx : 1 < x.X := by linarith only [x.two_le]
  have hCutoff : 1 ≤ x.X ^ p.roughExponent := (Real.one_lt_rpow hx p.roughExponent_pos).le
  have hClass (v : Fin k → ℝ) (hv : G v ≠ 0) :
      (∃ ρ : Equiv.Perm (Fin (k + 1)), t v ∘ ρ ∈ K) ∧
        G v ≤ C / ((k + 1).factorial : ℝ) * cubeRootSimplexHarmonic 1 v := by
    have hP : cubeRootDeletionProduct p (a v) ≠ 0 := fun h => hv (by simp [hFormula, h])
    have hR : roughPartitionMultiplier (a v) (cubeRootBlockWindow p) ≠ 0 := fun h =>
      hv (by cases part <;> simp [hFormula, h, RoughLogPart.multiplier])
    have hWindow : 0 < window (k + 1) (fun _ => 1) (a v) :=
      lt_of_le_of_ne (hW₀ _) (fun h => hv (by simp [hFormula, ← h]))
    have hSign : 0 < part.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) :=
      lt_of_le_of_ne (part.multiplier_nonneg _) (fun h => hv (by simp [hFormula, ← h]))
    have ht₀ (i : Fin (k + 1)) : 0 ≤ t v i := by
      by_contra! hi
      have hZero : q v i = 0 := cubeRootExponentCoordinateWeight_eq_zero_of_nonpos x hCutoff hu hi.le
      exact hv (by rw [hFormula, Finset.prod_eq_zero (Finset.mem_univ i) hZero, mul_zero])
    have htSum := cubeRootSimplexLift_sum 1 v
    have hClose (S : Finset (Fin (k + 1))) (_ : S.Nonempty) :
        |roughBlockScale (a v) S - roughBlockScale (t v) S| ≤ p.gap / 8 :=
      roughBlockScale_close_of_scale ht₀ htSum hScale S
    have hIn := cubeRootSurvivingCoords_mem_Ioo p (a v) (t v) hP hR hClose ht₀ htSum
    obtain ⟨ρ, hρ, hCoeff⟩ := hClassify (t v) hIn htSum hP hClose hWindow hSign
    refine ⟨⟨ρ, hρ⟩, ?_⟩
    have hC' : cubeRootDeletionProduct p (a v) *
        part.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
        window (k + 1) (fun _ => 1) (a v) ≤ C := by
      rw [mul_assoc]
      exact (mul_le_of_le_one_left (mul_nonneg (part.multiplier_nonneg _) (hW₀ _))
        (cubeRootDeletionProduct_mem_unitInterval p _).2).trans hCoeff
    have hProd : (∏ i, q v i) ≤ cubeRootSimplexHarmonic 1 v := by
      refine Finset.prod_le_prod₀ (fun i _ => hNonneg v i) (fun i _ => ?_)
      simpa only [q, max_eq_right (inv_nonneg.mpr (ht₀ i))] using
        (cubeRootExponentCoordinateWeight_mem_Icc x (x.X ^ p.roughExponent) (θ := t v i) hu).2
    rw [hFormula]
    exact (mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hC' (Nat.cast_nonneg _))
      (Finset.prod_nonneg (fun i _ => hNonneg v i))).trans
        (mul_le_mul_of_nonneg_left hProd (div_nonneg hC (Nat.cast_nonneg _)))
  have hIntegral := cubeRootSimplex_integral_le_of_perm_cover hK hSum hCoords G hMeas hG₀ hC
    (fun v hv => (hClass v hv).1) (fun v hv => (hClass v hv).2)
  rw [cubeRootWindowTupleDensity_eq_exponentIntegral x p part window hW hu]
  have hFirst (v : Fin k → ℝ) : (0 : Fin (k + 1)).insertNth (1 - ∑ i, v i) v =
      cubeRootSimplexLift 1 (cubeRootSimplexPermute 1 (finRotate (k + 1)).symm v) := by
    rw [cubeRootSimplexLift_permute, cubeRootSimplexLift, Fin.snoc_eq_cons_rotate, Fin.insertNth_zero']
    funext i
    simp only [Function.comp_apply, Equiv.apply_symm_apply]
  simp_rw [hFirst]
  change (x.damping u * roughProductWindow x u) * (∫ v, G (cubeRootSimplexPermute 1 (finRotate (k + 1)).symm v)) ≤ _
  rw [(measurePreserving_cubeRootSimplexPermute 1 (finRotate (k + 1)).symm).integral_comp
    (cubeRootSimplexPermuteEquiv 1 (finRotate (k + 1)).symm).measurableEmbedding G]
  exact mul_le_mul_of_nonneg_left hIntegral (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))

/-- A central direct signal is bounded by the harmonic integral over any compact
ordered region covering its active tuples, with the corresponding multiplier. -/
theorem cubeRootWindowTupleDensity_le_of_simplexCover {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (part : RoughLogPart) {k : ℕ}
    (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ)
    (hW : ContDiff ℝ ∞ (window (k + 1) (fun _ => 1)))
    (hW₀ : ∀ θ, 0 ≤ window (k + 1) (fun _ => 1) θ) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    {K : Set (Fin (k + 1) → ℝ)} (hK : IsCompact K) (hSum : ∀ θ ∈ K, ∑ i, θ i = 1)
    (hCoords : ∀ θ ∈ K, ∀ i, 0 < θ i) {C : ℝ} (hC : 0 ≤ C)
    (hClassify : ∀ θ : Fin (k + 1) → ℝ, (∀ i, θ i ∈ Set.Ioo p.width p.lower) → (∑ i, θ i = 1) →
      let absolute : Fin (k + 1) → ℝ := fun i => (Real.log u / Real.log x.X) * θ i
      cubeRootDeletionProduct p absolute ≠ 0 →
      (∀ S : Finset (Fin (k + 1)), S.Nonempty → |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8) →
      0 < window (k + 1) (fun _ => 1) absolute →
      ∃ ρ : Equiv.Perm (Fin (k + 1)), θ ∘ ρ ∈ K ∧
        part.multiplier (roughPartitionMultiplier absolute (cubeRootBlockWindow p)) *
          window (k + 1) (fun _ => 1) absolute ≤ C) :
    cubeRootContinuousTupleDensity x (k := k) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) *
        (C * ∫ a in cubeRootSimplexProjection '' K, cubeRootSimplexHarmonic 1 a) :=
  cubeRootWindowTupleDensity_le_of_activeSimplexCover x p part window hW hW₀ hu hScale hK hSum hCoords hC
    (fun θ hθ hSum hSurvive hClose hWin _ => hClassify θ hθ hSum hSurvive hClose hWin)

end LeanGoldbach
