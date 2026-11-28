/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootActualConvolution

/-! The sign partition of the actual continuous product densities. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase} {ι κ : Type*}
/-- A tuple density is nonnegative when the cutoffs exceed one and the weight is nonnegative on the product support. -/
private theorem cubeRootContinuousTupleDensity_nonneg (x : Scale) {k : ℕ}
    (cutoff : Fin (k + 1) → ℝ) (hCut : ∀ i, 1 < cutoff i)
    {weight : (Fin (k + 1) → ℝ) → ℝ} (hW : ∀ t, 1 ≤ ∏ i, t i → 0 ≤ weight t) (u : ℝ) :
    0 ≤ cubeRootContinuousTupleDensity x cutoff weight u := by
  let i₀ : Fin (k + 1) := 0
  let ν (i : Fin k) := groupedContinuousCoordinate x (cutoff (i₀.succAbove i))
  let hFinite (i : Fin k) := finite_groupedContinuousCoordinate x _ (hCut (i₀.succAbove i))
  have hCoord (i : Fin k) : ∀ᵐ t ∂ν i, 1 ≤ t :=
    (ae_cutoff_lt_groupedContinuousCoordinate x (zero_lt_one.trans (hCut (i₀.succAbove i)))).mono
      (fun _ ht => (hCut (i₀.succAbove i)).le.trans ht.le)
  have hAll : ∀ᵐ t ∂Measure.pi ν, ∀ i, 1 ≤ t i :=
    Filter.eventually_all.mpr (fun i => Measure.tendsto_eval_ae_ae.eventually (hCoord i))
  unfold cubeRootContinuousTupleDensity
  apply integral_nonneg_of_ae
  filter_upwards [hAll] with t ht
  let a := ∏ i, t i
  let v := u / a
  have ha : 1 ≤ a := Finset.one_le_prod₀ (fun i _ => ht i)
  change 0 ≤ a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i₀) v : ℝ) * weight (i₀.insertNth v t))
  by_cases hv : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · have hProduct : 1 ≤ ∏ i, i₀.insertNth (α := fun _ => ℝ) v t i := by
      rw [i₀.prod_univ_succAbove]
      simpa only [Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove] using
        one_le_mul_of_one_le_of_one_le hv.1 ha
    exact mul_nonneg (inv_nonneg.mpr (zero_le_one.trans ha)) (mul_nonneg (NNReal.coe_nonneg _) (hW _ hProduct))
  · simp only [groupedContinuousCoordinateDensity, Set.indicator_of_notMem hv, NNReal.coe_zero, zero_mul, mul_zero, le_refl]
/-- The window contribution at a fixed arity is nonnegative for a nonnegative window. -/
theorem cubeRootDensityAtArity_window_nonneg (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k θ, 0 ≤ window k (fun _ => 1) θ) (k : ℕ) (u : ℝ) :
    0 ≤ cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u := by
  cases k with
  | zero => exact le_rfl
  | succ k =>
    rw [cubeRootDensityAtArity]
    refine cubeRootContinuousTupleDensity_nonneg x _ (fun _ =>
      Real.one_lt_rpow (by linarith only [x.two_le]) p.roughExponent_pos) (fun t ht => ?_) u
    exact mul_nonneg (cubeRootPartTupleWeight_nonneg x p part t ht) (hWindow _ _)
/-- The sum of the arity contributions to a nonnegative window's density is nonnegative. -/
theorem cubeRootWindowDensity_nonneg (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hWindow : ∀ k θ, 0 ≤ window k (fun _ => 1) θ) (u : ℝ) :
    0 ≤ cubeRootWindowDensity x p part window u :=
  Finset.sum_nonneg (fun k _ => cubeRootDensityAtArity_window_nonneg x p part hWindow k u)
/-- A pointwise nonnegative mark has nonnegative continuous density. -/
theorem cubeRootMarkedDensity_nonneg (x : Scale) (p : CubeRootParameters c)
    (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hMark : ∀ k I θ, 0 ≤ mark k I θ) (u : ℝ) :
    0 ≤ cubeRootMarkedDensity x p mark u := by
  unfold cubeRootMarkedDensity
  refine Finset.sum_nonneg fun k _ => Finset.sum_nonneg fun I _ => ?_
  cases k with
  | zero => exact le_rfl
  | succ k =>
    have hCut (i : Fin (k + 1)) : 1 < cubeRootMarkedCutoff x p p.compensationRoughExponent I i := by
      apply Real.one_lt_rpow (by linarith only [x.two_le])
      split_ifs
      · exact p.roughExponent_pos
      · exact p.roughExponent_pos.trans p.compensationRoughExponent_bounds.1
    rw [cubeRootDensityAtArity]
    exact cubeRootContinuousTupleDensity_nonneg x _ hCut
      (fun t ht => cubeRootMarkedTupleWeight_nonneg x p hMark I _ t ht) u
/-- The product of the continuous coordinate measures after omitting the first coordinate. -/
private def tupleTailMeasure (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ) : Measure (Fin k → ℝ) :=
  Measure.pi (fun j => groupedContinuousCoordinate x (cutoff ((0 : Fin (k + 1)).succAbove j)))
/-- The integrand for the density at u after recovering the first coordinate from u and the remaining product. -/
private def tupleFiberIntegrand (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    (weight : (Fin (k + 1) → ℝ) → ℝ) (u : ℝ) (t : Fin k → ℝ) : ℝ :=
  let i : Fin (k + 1) := 0
  let a := ∏ j, t j
  a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) (u / a) : ℝ) * weight (i.insertNth (u / a) t))
/-- The tail coordinates almost surely lie between one and the scale times the squared logarithm. -/
private theorem ae_tupleTail_mem_Icc (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    (hCut : ∀ i, 1 < cutoff i) : ∀ᵐ t ∂tupleTailMeasure x cutoff,
      t ∈ Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2) := by
  let i : Fin (k + 1) := 0
  let ν (j : Fin k) := groupedContinuousCoordinate x (cutoff (i.succAbove j))
  let hFinite (j : Fin k) := finite_groupedContinuousCoordinate x _ (hCut (i.succAbove j))
  have hCoord (j : Fin k) : ∀ᵐ t ∂ν j, t ∈ Set.Icc 1 (x.X * x.log ^ 2) :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_Icc)
  have hAll : ∀ᵐ t ∂Measure.pi ν, ∀ j, t j ∈ Set.Icc 1 (x.X * x.log ^ 2) :=
    Filter.eventually_all.mpr (fun j => Measure.tendsto_eval_ae_ae.eventually (hCoord j))
  exact hAll.mono fun _ ht => ⟨fun j => (ht j).1, fun j => (ht j).2⟩
/-- Bounds a continuous coordinate density by the reciprocal logarithm of its cutoff. -/
private theorem groupedCoordinateDensity_le_logInv (x : Scale) {cutoff : ℝ}
    (hCut : 1 < cutoff) (v : ℝ) : (groupedContinuousCoordinateDensity x cutoff v : ℝ) ≤ (Real.log cutoff)⁻¹ := by
  have hLog := Real.log_pos hCut
  have hInv := inv_nonneg.mpr hLog.le
  unfold groupedContinuousCoordinateDensity
  by_cases hv : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · rw [Set.indicator_of_mem hv, Real.coe_toNNReal']
    refine max_le ?_ hInv
    by_cases hLow : v ≤ cutoff
    · have hRatio := (div_le_one (zero_lt_one.trans hCut)).mpr hLow
      rw [groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hRatio), zero_div]
      exact hInv
    · have hLogV := Real.log_le_log (zero_lt_one.trans hCut) (lt_of_not_ge hLow).le
      calc
        _ ≤ 1 / Real.log v := div_le_div_of_nonneg_right (Real.smoothTransition.le_one _) (hLog.le.trans hLogV)
        _ ≤ _ := by simpa only [one_div] using one_div_le_one_div_of_le hLog hLogV
  · simp only [Set.indicator_of_notMem hv, NNReal.coe_zero]
    exact hInv

/-- The integrand defining the tuple density is integrable on every product fiber. -/
private theorem tupleFiberIntegrand_integrable (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    (hCut : ∀ i, 1 < cutoff i) {weight : (Fin (k + 1) → ℝ) → ℝ} (hMeas : Measurable weight)
    (hCont : ContinuousOn weight (Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2))) (u : ℝ) :
    Integrable (tupleFiberIntegrand x cutoff weight u) (tupleTailMeasure x cutoff) := by
  let i : Fin (k + 1) := 0
  let hFinite (j : Fin k) := finite_groupedContinuousCoordinate x _ (hCut (i.succAbove j))
  let _ : IsFiniteMeasure (tupleTailMeasure x cutoff) := by
    unfold tupleTailMeasure
    infer_instance
  let a (t : Fin k → ℝ) := ∏ j, t j
  let v (t : Fin k → ℝ) := u / a t
  let T (t : Fin k → ℝ) := i.insertNth (α := fun _ => ℝ) (v t) t
  have ha : Measurable a := Finset.measurable_fun_prod _ (fun j _ => measurable_pi_apply j)
  have hv : Measurable v := measurable_const.div ha
  have hT : Measurable T := by
    apply Measurable.of_eval
    refine i.forall_iff_succAbove.mpr ⟨?_, ?_⟩
    · simpa only [T, Fin.insertNth_apply_same] using hv
    · intro j
      simpa only [T, Fin.insertNth_apply_succAbove] using measurable_pi_apply j
  have hd : Measurable (fun t => (groupedContinuousCoordinateDensity x (cutoff i) (v t) : ℝ)) :=
    (measurable_groupedContinuousCoordinateDensity x (cutoff i)).coe_nnreal_real.comp hv
  have hF : Measurable (tupleFiberIntegrand x cutoff weight u) := ha.inv.mul (hd.mul (hMeas.comp hT))
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn hCont
  have hLogInv : 0 ≤ (Real.log (cutoff i))⁻¹ := inv_nonneg.mpr (Real.log_pos (hCut i)).le
  refine Integrable.of_bound hF.aestronglyMeasurable ((Real.log (cutoff i))⁻¹ * max 0 C) ?_
  filter_upwards [ae_tupleTail_mem_Icc x cutoff hCut] with t ht
  change ‖(a t)⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) (v t) : ℝ) * weight (T t))‖ ≤ _
  by_cases hv' : v t ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · have hTuple : T t ∈ Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2) :=
      ⟨Fin.le_insertNth_iff.mpr ⟨hv'.1, ht.1⟩, Fin.insertNth_le_iff.mpr ⟨hv'.2, ht.2⟩⟩
    have hAt : 1 ≤ a t := one_le_prod₀ (fun j _ => ht.1 j)
    have hInv : (a t)⁻¹ ≤ 1 := by
      simpa only [one_div, inv_one] using one_div_le_one_div_of_le zero_lt_one hAt
    rw [norm_mul, norm_mul, Real.norm_of_nonneg (inv_nonneg.mpr (zero_le_one.trans hAt)),
      Real.norm_of_nonneg (NNReal.coe_nonneg _)]
    exact (mul_le_of_le_one_left (mul_nonneg (NNReal.coe_nonneg _) (norm_nonneg _)) hInv).trans
      (mul_le_mul (groupedCoordinateDensity_le_logInv x (hCut i) (v t))
        ((hC _ hTuple).trans (le_max_right _ _)) (norm_nonneg _) hLogInv)
  · simp only [groupedContinuousCoordinateDensity, Set.indicator_of_notMem hv', NNReal.coe_zero,
      zero_mul, mul_zero, norm_zero]
    exact mul_nonneg hLogInv (le_max_left _ _)
/-- The product-fiber integrand for a smooth window is integrable with respect to the tail-coordinate measure. -/
private theorem windowTupleFiber_integrable (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ)
    (hSmooth : ContDiff ℝ ∞ (window (k + 1) (fun _ => 1))) (u : ℝ) :
    Integrable (tupleFiberIntegrand x (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ : Fin (k + 1) => 1)) u)
      (tupleTailMeasure x (fun _ => x.X ^ p.roughExponent)) := by
  refine tupleFiberIntegrand_integrable x _
    (fun _ => Real.one_lt_rpow (by linarith only [x.two_le]) p.roughExponent_pos)
    (measurable_cubeRootWindowTupleWeight x p part _ hSmooth.continuous.measurable) ?_ u
  exact (continuousOn_cubeRootWindowTupleWeight x p part _ window hSmooth).mono
    (fun t ht i _ => ⟨ht.1 i, ht.2 i⟩)

/-- Smooth direct windows preserve their pointwise order on every product fiber. -/
theorem cubeRootWindowDensity_le_of_window_le (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {window₁ window₂ : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hSmooth₁ : ∀ k, ContDiff ℝ ∞ (window₁ k (fun _ => 1)))
    (hSmooth₂ : ∀ k, ContDiff ℝ ∞ (window₂ k (fun _ => 1)))
    (hWindow : ∀ k θ, window₁ k (fun _ => 1) θ ≤ window₂ k (fun _ => 1) θ) (u : ℝ) :
    cubeRootWindowDensity x p part window₁ u ≤ cubeRootWindowDensity x p part window₂ u := by
  unfold cubeRootWindowDensity
  refine Finset.sum_le_sum fun k _ => ?_
  cases k with
  | zero => exact le_rfl
  | succ k =>
    let cutoff (_ : Fin (k + 1)) := x.X ^ p.roughExponent
    let i : Fin (k + 1) := 0
    let f₁ := tupleFiberIntegrand x cutoff (cubeRootWindowTupleWeight x p part window₁ (fun _ => 1)) u
    let f₂ := tupleFiberIntegrand x cutoff (cubeRootWindowTupleWeight x p part window₂ (fun _ => 1)) u
    change (∫ t, f₁ t ∂tupleTailMeasure x cutoff) ≤ ∫ t, f₂ t ∂tupleTailMeasure x cutoff
    refine integral_mono_ae (windowTupleFiber_integrable x p part window₁ (hSmooth₁ _) u)
      (windowTupleFiber_integrable x p part window₂ (hSmooth₂ _) u) ?_
    have hCut (j : Fin (k + 1)) : 1 < cutoff j :=
      Real.one_lt_rpow (by linarith only [x.two_le]) p.roughExponent_pos
    filter_upwards [ae_tupleTail_mem_Icc x cutoff hCut] with t ht
    let a := ∏ j, t j
    let v := u / a
    let T := i.insertNth (α := fun _ => ℝ) v t
    have ha : 1 ≤ a := one_le_prod₀ (fun j _ => ht.1 j)
    change a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) v : ℝ) *
      (cubeRootPartTupleWeight x p part T * window₁ _ _ _)) ≤
      a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) v : ℝ) *
        (cubeRootPartTupleWeight x p part T * window₂ _ _ _))
    by_cases hv : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
    · have hProd : 1 ≤ ∏ j, T j := by
        rw [i.prod_univ_succAbove]
        simpa only [T, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove] using
          one_le_mul_of_one_le_of_one_le hv.1 ha
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (hWindow _ _) (cubeRootPartTupleWeight_nonneg x p part T hProd))
        (NNReal.coe_nonneg _)) (inv_nonneg.mpr (zero_le_one.trans ha))
    · simp only [groupedContinuousCoordinateDensity, Set.indicator_of_notMem hv, NNReal.coe_zero,
        zero_mul, mul_zero, le_refl]

/-- The signed density is the difference of the two direct densities with full windows. -/
theorem cubeRootLogDensity_eq_window_parts (x : Scale) (p : CubeRootParameters c) (u : ℝ) :
    cubeRootLogDensity x p u = cubeRootWindowDensity x p .positive (fun _ _ _ => 1) u -
      cubeRootWindowDensity x p .negative (fun _ _ _ => 1) u := by
  unfold cubeRootLogDensity cubeRootWindowDensity
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  cases k with
  | zero => simp only [cubeRootDensityAtArity, sub_zero]
  | succ k =>
    let cutoff (_ : Fin (k + 1)) := x.X ^ p.roughExponent
    let F (part : RoughLogPart) := tupleFiberIntegrand x cutoff
      (cubeRootWindowTupleWeight x p part (fun _ _ _ => 1) (fun _ => 1)) u
    let H := tupleFiberIntegrand x cutoff (cubeRootLogTupleWeight x p) u
    change (∫ t, H t ∂tupleTailMeasure x cutoff) =
      (∫ t, F .positive t ∂tupleTailMeasure x cutoff) - ∫ t, F .negative t ∂tupleTailMeasure x cutoff
    calc
      _ = ∫ t, F .positive t - F .negative t ∂tupleTailMeasure x cutoff := by
        refine integral_congr_ae (Filter.Eventually.of_forall (fun t => ?_))
        simp only [F, H, tupleFiberIntegrand, cubeRootLogTupleWeight_eq_parts, cubeRootWindowTupleWeight,
          mul_one, mul_sub]
      _ = _ := integral_sub (windowTupleFiber_integrable x p .positive _ contDiff_const u)
        (windowTupleFiber_integrable x p .negative _ contDiff_const u)
/-- At each arity the density with constant window splits into the mode densities and the residual boundary density. -/
private theorem windowDensityAtArity_partition (x : Scale) (p : CubeRootParameters c)
    (s : CubeRootMarkedSide ι) (hSmooth : s.SmoothWeights) (part : RoughLogPart) (k : ℕ) (u : ℝ) :
    cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part (fun _ _ _ => 1) (fun _ => 1)) u =
      (∑ i ∈ s.modes, cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
        (cubeRootWindowTupleWeight x p part (s.window i) (fun _ => 1)) u) +
      cubeRootDensityAtArity x (fun _ : Fin k => x.X ^ p.roughExponent)
        (cubeRootWindowTupleWeight x p part s.boundary (fun _ => 1)) u := by
  cases k with
  | zero => simp only [cubeRootDensityAtArity, sum_const_zero, add_zero]
  | succ k =>
    let cutoff (_ : Fin (k + 1)) := x.X ^ p.roughExponent
    let F (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ) :=
      tupleFiberIntegrand x cutoff (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u
    have hMode (i : ι) (hi : i ∈ s.modes) : Integrable (F (s.window i)) (tupleTailMeasure x cutoff) :=
      windowTupleFiber_integrable x p part _ ((hSmooth.1 i hi).1 _ _) u
    have hBoundary : Integrable (F s.boundary) (tupleTailMeasure x cutoff) :=
      windowTupleFiber_integrable x p part _ (hSmooth.2 _ _) u
    change (∫ t, F (fun _ _ _ => 1) t ∂tupleTailMeasure x cutoff) =
      (∑ i ∈ s.modes, ∫ t, F (s.window i) t ∂tupleTailMeasure x cutoff) +
      ∫ t, F s.boundary t ∂tupleTailMeasure x cutoff
    calc
      _ = ∫ t, (∑ i ∈ s.modes, F (s.window i) t) + F s.boundary t ∂tupleTailMeasure x cutoff := by
        refine integral_congr_ae (Filter.Eventually.of_forall (fun t => ?_))
        simp only [F, tupleFiberIntegrand, cubeRootWindowTupleWeight, ← mul_assoc, ← Finset.mul_sum,
          ← mul_add, s.partition, mul_one]
      _ = _ := by
        rw [integral_add (integrable_finsetSum s.modes hMode) hBoundary, integral_finsetSum s.modes hMode]

/-- A side's mode and boundary windows partition the full sign density at each product. -/
theorem CubeRootMarkedSide.windowDensity_partition (x : Scale) (p : CubeRootParameters c)
    (s : CubeRootMarkedSide ι) (hSmooth : s.SmoothWeights) (part : RoughLogPart) (u : ℝ) :
    cubeRootWindowDensity x p part (fun _ _ _ => 1) u =
      (∑ i ∈ s.modes, cubeRootWindowDensity x p part (s.window i) u) +
      cubeRootWindowDensity x p part s.boundary u := by
  unfold cubeRootWindowDensity
  simp_rw [windowDensityAtArity_partition x p s hSmooth part]
  rw [Finset.sum_add_distrib, Finset.sum_comm]

/-- Both sides of an actual comparison give an exact decomposition of the signed density. -/
theorem cubeRootLogDensity_eq_markedSide_densities (x : Scale) (p : CubeRootParameters c)
    (pos : CubeRootMarkedSide ι) (neg : CubeRootMarkedSide κ)
    (hPos : pos.SmoothWeights) (hNeg : neg.SmoothWeights) (u : ℝ) :
    cubeRootLogDensity x p u =
      ((∑ i ∈ pos.modes, cubeRootWindowDensity x p .positive (pos.window i) u) +
        cubeRootWindowDensity x p .positive pos.boundary u) -
      ((∑ j ∈ neg.modes, cubeRootWindowDensity x p .negative (neg.window j) u) +
        cubeRootWindowDensity x p .negative neg.boundary u) := by
  rw [cubeRootLogDensity_eq_window_parts, pos.windowDensity_partition x p hPos .positive,
    neg.windowDensity_partition x p hNeg .negative]

end LeanGoldbach
