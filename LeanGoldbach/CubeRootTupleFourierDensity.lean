/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMajorReplacement

/-! Integrable and bounded densities for the full continuous tuple references. -/

noncomputable section

open Finset MeasureTheory
open scoped FourierTransform

namespace LeanGoldbach
/-- An integrable bounded real density together with its pointwise inverse-transform formula for the reference. -/
structure CubeRootFourierDensity (d : ℝ → ℝ) (F : ℝ → ℂ) : Prop where
  integrable : Integrable d
  bounded : ∃ C : ℝ, ∀ u, |d u| ≤ C
  reference : ∀ β, F β = (𝓕⁻ (fun u => (d u : ℂ))) β
/-- The product of continuous prime measures is supported almost everywhere on the coordinate truncation box. -/
private theorem ae_groupedContinuousTuple_mem_Icc (x : Scale) {k : ℕ} (cutoff : Fin k → ℝ)
    (hCut : ∀ i, 1 < cutoff i) :
    ∀ᵐ t ∂Measure.pi (fun i => groupedContinuousCoordinate x (cutoff i)),
      t ∈ Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2) := by
  let hFinite (i : Fin k) := finite_groupedContinuousCoordinate x (cutoff i) (hCut i)
  have hCoord (i : Fin k) : ∀ᵐ t ∂groupedContinuousCoordinate x (cutoff i),
      t ∈ Set.Icc 1 (x.X * x.log ^ 2) :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_Icc)
  have hAll : ∀ᵐ t ∂Measure.pi (fun i => groupedContinuousCoordinate x (cutoff i)),
      ∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2) :=
    Filter.eventually_all.mpr (fun i => Measure.tendsto_eval_ae_ae.eventually (hCoord i))
  exact hAll.mono fun _ ht => ⟨fun i => (ht i).1, fun i => (ht i).2⟩
/-- The prime-coordinate density is at most the reciprocal logarithm of its lower cutoff. -/
private theorem groupedContinuousCoordinateDensity_le_inv_log (x : Scale) {cutoff : ℝ}
    (hCut : 1 < cutoff) (v : ℝ) :
    (groupedContinuousCoordinateDensity x cutoff v : ℝ) ≤ (Real.log cutoff)⁻¹ := by
  have hLog := Real.log_pos hCut
  have hInv := inv_nonneg.mpr hLog.le
  unfold groupedContinuousCoordinateDensity
  by_cases hIcc : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · rw [Set.indicator_of_mem hIcc, Real.coe_toNNReal']
    refine max_le ?_ hInv
    by_cases hv : v ≤ cutoff
    · have hRatio := (div_le_one (zero_lt_one.trans hCut)).mpr hv
      rw [groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hRatio), zero_div]
      exact hInv
    · have hLogV := Real.log_le_log (zero_lt_one.trans hCut) (le_of_lt (lt_of_not_ge hv))
      calc
        _ ≤ 1 / Real.log v := div_le_div_of_nonneg_right (Real.smoothTransition.le_one _) (hLog.le.trans hLogV)
        _ ≤ _ := by simpa only [one_div] using one_div_le_one_div_of_le hLog hLogV
  · rw [Set.indicator_of_notMem hIcc, NNReal.coe_zero]
    exact hInv

/-- The full continuous reference is the inverse Fourier transform of its
integrable product density, which is bounded on the entire real line. -/
theorem cubeRootContinuousTuple_fourierDensity (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    {weight : (Fin (k + 1) → ℝ) → ℝ} (hCut : ∀ i, 1 < cutoff i) (hMeas : Measurable weight)
    (hCont : ContinuousOn weight (Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2))) :
    CubeRootFourierDensity (cubeRootContinuousTupleDensity x cutoff weight)
      (cubeRootContinuousTupleReference x cutoff weight) := by
  let hFinite (i : Fin (k + 1)) := finite_groupedContinuousCoordinate x (cutoff i) (hCut i)
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn hCont
  have hWeight : Integrable weight (Measure.pi (fun i => groupedContinuousCoordinate x (cutoff i))) :=
    Integrable.of_bound hMeas.aestronglyMeasurable C
      ((ae_groupedContinuousTuple_mem_Icc x cutoff hCut).mono hC)
  obtain ⟨hDensity, hReference⟩ := cubeRootContinuousTupleReference_eq_fourierInv x cutoff hMeas hWeight
  let i : Fin (k + 1) := 0
  let rest := Measure.pi (fun j => groupedContinuousCoordinate x (cutoff (i.succAbove j)))
  have : IsFiniteMeasure rest := inferInstanceAs
    (IsFiniteMeasure (Measure.pi (fun j => groupedContinuousCoordinate x (cutoff (i.succAbove j)))))
  have hLogInv : 0 ≤ (Real.log (cutoff i))⁻¹ := inv_nonneg.mpr (Real.log_pos (hCut i)).le
  refine ⟨hDensity, ⟨(Real.log (cutoff i))⁻¹ * max 0 C * rest.real Set.univ, ?_⟩, hReference⟩
  intro u
  rw [← Real.norm_eq_abs]
  change ‖∫ t : Fin k → ℝ, let a := ∏ j, t j
      a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) (u / a) : ℝ) * weight (i.insertNth (u / a) t))
      ∂rest‖ ≤ _
  apply norm_integral_le_of_norm_le_const
  filter_upwards [ae_groupedContinuousTuple_mem_Icc x (fun j => cutoff (i.succAbove j))
    (fun j => hCut (i.succAbove j))] with t ht
  let a := ∏ j, t j
  let v := u / a
  change ‖a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) v : ℝ) * weight (i.insertNth v t))‖ ≤ _
  by_cases hV : v ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · have hTuple : i.insertNth v t ∈ Set.Icc (fun _ => 1) (fun _ => x.X * x.log ^ 2) :=
      ⟨Fin.le_insertNth_iff.mpr ⟨hV.1, ht.1⟩, Fin.insertNth_le_iff.mpr ⟨hV.2, ht.2⟩⟩
    have ha : 1 ≤ a := one_le_prod₀ (fun j _ => ht.1 j)
    have haInv : a⁻¹ ≤ 1 := by
      simpa only [one_div, inv_one] using one_div_le_one_div_of_le zero_lt_one ha
    rw [norm_mul, norm_mul, Real.norm_of_nonneg (inv_nonneg.mpr (zero_le_one.trans ha)),
      Real.norm_of_nonneg (NNReal.coe_nonneg _)]
    exact (mul_le_of_le_one_left (mul_nonneg (NNReal.coe_nonneg _) (norm_nonneg _)) haInv).trans
      (mul_le_mul (groupedContinuousCoordinateDensity_le_inv_log x (hCut i) v)
        ((hC _ hTuple).trans (le_max_right _ _)) (norm_nonneg _) hLogInv)
  · simp only [groupedContinuousCoordinateDensity, Set.indicator_of_notMem hV, NNReal.coe_zero,
      zero_mul, mul_zero, norm_zero]
    exact mul_nonneg hLogInv (le_max_left _ _)

end LeanGoldbach
