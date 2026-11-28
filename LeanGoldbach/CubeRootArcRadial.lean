/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcWeights

/-! A uniformly smooth normalization of the product factor in the actual arc weights. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ContDiff Topology FourierTransform SchwartzMap

namespace LeanGoldbach
/-- Smooth positive extension of the radial coordinate used as an argument of the logarithm. -/
private def safeRadialArg (u : ℝ) : ℝ :=
  1 / 4 + Real.smoothTransition (4 * u - 1) * (u - 1 / 4)
/-- The extended radial coordinate is strictly positive everywhere. -/
private theorem safeRadialArg_pos (u : ℝ) : 0 < safeRadialArg u := by
  by_cases hu : u ≤ 1 / 4
  · rw [safeRadialArg, Real.smoothTransition.zero_of_nonpos (by linarith only [hu]), zero_mul]
    norm_num
  · exact add_pos_of_pos_of_nonneg (by norm_num)
      (mul_nonneg (Real.smoothTransition.nonneg _) (sub_nonneg.mpr (le_of_not_ge hu)))
/-- The extended coordinate agrees with the original radius from one half onward. -/
private theorem safeRadialArg_eq {u : ℝ} (hu : 1 / 2 ≤ u) : safeRadialArg u = u := by
  rw [safeRadialArg, Real.smoothTransition.one_of_one_le (by linarith only [hu]), one_mul]
  ring
/-- The positive extension of the radial coordinate is infinitely differentiable. -/
private theorem contDiff_safeRadialArg : ContDiff ℝ ∞ safeRadialArg :=
  contDiff_const.add
    ((Real.smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)).mul
      (contDiff_id.sub contDiff_const))
/-- Complex-valued logarithm of the positive radial extension. -/
private def safeRadialLog (u : ℝ) : ℂ := (Real.log (safeRadialArg u) : ℂ)
/-- The extended radial logarithm is smooth on the full real line. -/
private theorem contDiff_safeRadialLog : ContDiff ℝ ∞ safeRadialLog := by
  apply Complex.ofRealCLM.contDiff.comp
  apply contDiff_iff_contDiffAt.mpr
  intro u
  exact (Real.contDiffAt_log.mpr (safeRadialArg_pos u).ne').comp u contDiff_safeRadialArg.contDiffAt
/-- Affine function of the extended logarithm appearing in the radial kernel. -/
private def radialLogFactor (a b : ℝ) (u : ℝ) : ℂ :=
  (a : ℂ) + (b : ℂ) * safeRadialLog u
/-- The affine logarithmic factor is smooth in the radius. -/
private theorem contDiff_radialLogFactor (a b : ℝ) : ContDiff ℝ ∞ (radialLogFactor a b) :=
  contDiff_const.add (contDiff_const.mul contDiff_safeRadialLog)
/-- Bound each derivative on the dyadic interval uniformly over bounded affine logarithmic coefficients. -/
private theorem radialLogFactor_derivatives (A B : ℝ) :
    ∃ D : ℕ → ℝ, ∀ (a b : ℝ) (n : ℕ) (u : ℝ), |a| ≤ A → |b| ≤ B →
      u ∈ Set.Icc (1 / 2 : ℝ) 2 → ‖iteratedDeriv n (radialLogFactor a b) u‖ ≤ D n := by
  have h (n : ℕ) : ∃ D : ℝ, ∀ u ∈ Set.Icc (1 / 2 : ℝ) 2, ‖iteratedDeriv n safeRadialLog u‖ ≤ D :=
    isCompact_Icc.exists_bound_of_continuousOn
      (contDiff_safeRadialLog.continuous_iteratedDeriv n (by simp)).continuousOn
  choose D hD using h
  refine ⟨fun n => max 0 A + max 0 B * max 0 (D n), ?_⟩
  intro a b n u ha hb hu
  change ‖iteratedDeriv n ((fun _ : ℝ => (a : ℂ)) + fun u => (b : ℂ) * safeRadialLog u) u‖ ≤ _
  have hL : ContDiff ℝ n (fun t => (b : ℂ) * safeRadialLog t) :=
    contDiff_const.mul (contDiff_safeRadialLog.of_le (by simp))
  rw [iteratedDeriv_add (contDiff_const.contDiffAt) hL.contDiffAt,
    iteratedDeriv_const_mul (b : ℂ) ((contDiff_safeRadialLog.of_le (by simp)).contDiffAt)]
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
  · cases n with
    | zero =>
        simpa only [iteratedDeriv_zero, Complex.norm_real, Real.norm_eq_abs] using ha.trans (le_max_right _ _)
    | succ n => simp [iteratedDeriv_const]
  · rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
    exact mul_le_mul (hb.trans (le_max_right _ _)) ((hD n u hu).trans (le_max_right _ _))
      (norm_nonneg _) (le_max_left _ _)
/-- Iterated differentiation commutes with casting a smooth real function to the complex numbers. -/
private theorem iteratedDeriv_real_cast {f : ℝ → ℝ} {n : ℕ} {y : ℝ} (hf : ContDiffAt ℝ n f y) :
    iteratedDeriv n (fun u => (f u : ℂ)) y = ((iteratedDeriv n f y : ℝ) : ℂ) := by
  rw [iteratedDeriv_eq_iteratedFDeriv, iteratedDeriv_eq_iteratedFDeriv]
  change iteratedFDeriv ℝ n (Complex.ofRealCLM ∘ f) y (fun _ => 1) = _
  rw [Complex.ofRealCLM.iteratedFDeriv_comp_left hf le_rfl]
  rfl
/-- Radial exponential damping at the specified rate. -/
private def radialDampingFactor (rate : ℝ) (u : ℝ) : ℂ := (Real.exp (-rate * u) : ℂ)
/-- The radial exponential damping is smooth for every rate. -/
private theorem contDiff_radialDampingFactor (rate : ℝ) : ContDiff ℝ ∞ (radialDampingFactor rate) :=
  Complex.ofRealCLM.contDiff.comp (Real.contDiff_exp.comp (contDiff_const.mul contDiff_id))
/-- Bound every derivative of nonnegative-rate damping uniformly on radii at least one half. -/
private theorem radialDampingFactor_derivatives (rate : ℝ) (hRate : 0 ≤ rate) (n : ℕ) {u : ℝ}
    (hu : (1 / 2 : ℝ) ≤ u) :
    ‖iteratedDeriv n (radialDampingFactor rate) u‖ ≤ (2 : ℝ) ^ n * (n.factorial : ℝ) := by
  unfold radialDampingFactor
  have hDiff : ContDiff ℝ n (fun t : ℝ => Real.exp (-rate * t)) :=
    Real.contDiff_exp.comp (contDiff_const.mul contDiff_id)
  rw [iteratedDeriv_real_cast (f := fun t : ℝ => Real.exp (-rate * t)) hDiff.contDiffAt,
    iteratedDeriv_exp_const_mul, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_pow, abs_neg,
    abs_of_nonneg hRate, abs_of_nonneg (Real.exp_nonneg _)]
  have h : 0 ≤ rate * u := mul_nonneg hRate (by linarith only [hu])
  have h' := (div_le_iff₀ (by positivity : (0 : ℝ) < n.factorial)).mp
    (Real.pow_div_factorial_le_exp (rate * u) h n)
  calc
    rate ^ n * Real.exp (-rate * u) ≤ (2 * (rate * u)) ^ n * Real.exp (-rate * u) := by
      apply mul_le_mul_of_nonneg_right _ (Real.exp_nonneg _)
      exact pow_le_pow_left₀ hRate (by nlinarith only [mul_nonneg hRate (sub_nonneg.mpr hu)]) _
    _ = (2 : ℝ) ^ n * ((rate * u) ^ n / Real.exp (rate * u)) := by rw [mul_pow, neg_mul, Real.exp_neg]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left ((div_le_iff₀ (Real.exp_pos _)).mpr
      (by simpa only [mul_comm (n.factorial : ℝ)] using h')) (by positivity)
/-- Smooth transition cutting off the radial argument at the scale set by ρ. -/
private def radialCutoffFactor (ρ : ℝ) (u : ℝ) : ℂ :=
  (Real.smoothTransition (2 - 2 * ρ * u) : ℂ)
/-- The radial cutoff is infinitely differentiable in its argument. -/
private theorem contDiff_radialCutoffFactor (ρ : ℝ) : ContDiff ℝ ∞ (radialCutoffFactor ρ) :=
  Complex.ofRealCLM.contDiff.comp (Real.smoothTransition.contDiff.comp
    (contDiff_const.sub (contDiff_const.mul contDiff_id)))
/-- On the dyadic interval all derivatives of the radial cutoff have uniform bounds in the stated parameter range. -/
private theorem radialCutoffFactor_derivatives :
    ∃ D : ℕ → ℝ, ∀ (ρ : ℝ) (n : ℕ) (u : ℝ), ρ ∈ Set.Icc 0 2 →
      u ∈ Set.Icc (1 / 2 : ℝ) 2 → ‖iteratedDeriv n (radialCutoffFactor ρ) u‖ ≤ D n := by
  let F (u : ℝ) := Real.smoothTransition u
  have hF : ContDiff ℝ ∞ F := Real.smoothTransition.contDiff
  have h (n : ℕ) : ∃ D : ℝ, ∀ u ∈ Set.Icc (-6 : ℝ) 2, ‖iteratedDeriv n F u‖ ≤ D :=
    isCompact_Icc.exists_bound_of_continuousOn (hF.continuous_iteratedDeriv n (by simp)).continuousOn
  choose D hD using h
  refine ⟨fun n => (4 : ℝ) ^ n * max 0 (D n), ?_⟩
  intro ρ n u hρ hu
  have hA : |(-2 * ρ : ℝ)| ≤ 4 := by rw [abs_of_nonpos (by linarith only [hρ.1])]; linarith only [hρ.2]
  have hMem : 2 + (-2 * ρ) * u ∈ Set.Icc (-6 : ℝ) 2 := by
    have hU : ρ * u ≤ 2 * 2 :=
      mul_le_mul hρ.2 hu.2 (by linarith only [hu.1]) (by norm_num)
    refine ⟨by linarith only [hU], ?_⟩
    nlinarith only [mul_nonneg hρ.1 (by linarith only [hu.1] : 0 ≤ u)]
  have hDiff : ContDiff ℝ n (fun v : ℝ => F (2 + v)) :=
    (hF.of_le (by simp)).comp (contDiff_const.add contDiff_id)
  have hCut : radialCutoffFactor ρ = fun v => (F (2 + (-2 * ρ) * v) : ℂ) := by
    funext v
    unfold radialCutoffFactor
    rw [show 2 - 2 * ρ * v = 2 + (-2 * ρ) * v by ring]
  have hDiff' : ContDiff ℝ n (fun v : ℝ => F (2 + (-2 * ρ) * v)) :=
    hDiff.comp (contDiff_const.mul contDiff_id)
  rw [hCut, iteratedDeriv_real_cast (f := fun v : ℝ => F (2 + (-2 * ρ) * v)) hDiff'.contDiffAt,
    iteratedDeriv_comp_const_mul hDiff, iteratedDeriv_comp_const_add, Complex.norm_real, norm_mul,
    norm_pow, Real.norm_eq_abs (-2 * ρ)]
  exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hA _) ((hD n _ hMem).trans (le_max_right _ _))
    (norm_nonneg _) (by positivity)
/-- Leibniz convolution of two derivative majorants for a product of radial weights. -/
private def radialBoxProductBounds (bounds factors : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (n + 1), (n.choose i : ℝ) * max 0 (bounds i) * max 0 (factors (n - i))
/-- Multiplying a smooth box by a controlled radial factor preserves the smooth-box bounds. -/
private theorem smoothBox_mul_radial {bounds factors : ℕ → ℝ} {w f : ℝ → ℂ}
    (hw : SmoothBoxWeight bounds w) (hf : ContDiff ℝ ∞ f)
    (hF : ∀ j u, u ∈ Set.Icc (1 / 2 : ℝ) 2 → ‖iteratedDeriv j f u‖ ≤ factors j) :
    SmoothBoxWeight (radialBoxProductBounds bounds factors) (w * f) := by
  refine ⟨hw.1.mul hf, fun u hu => by simp only [Pi.mul_apply, hw.2.1 u hu, zero_mul], ?_⟩
  intro n u
  by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
  · rw [iteratedDeriv_mul (hw.1.contDiffAt.of_le (by simp)) (hf.contDiffAt.of_le (by simp))]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum (fun i hi => ?_))
    simp only [norm_mul, Complex.norm_natCast]
    exact mul_le_mul
      (mul_le_mul_of_nonneg_left ((hw.2.2 i u).trans (le_max_right _ _)) (Nat.cast_nonneg _))
      ((hF _ u hu).trans (le_max_right _ _)) (norm_nonneg _) (by positivity)
  · have hZ : w * f =ᶠ[𝓝 u] (0 : ℝ → ℂ) := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hu] with t ht
      simp only [Pi.mul_apply, hw.2.1 t ht, zero_mul, Pi.zero_apply]
    rw [hZ.iteratedDeriv_eq n, iteratedDeriv_const_zero, norm_zero]
    exact Finset.sum_nonneg (fun _ _ => by positivity)

/-- The radial factor is normalized by the single logarithm of the main scale. -/
def cubeRootRadialKernel (x : Scale) (A : ℝ) : ℝ → ℂ :=
  smoothDyadicBox * radialLogFactor (roughAtomScale x A) (Real.log x.X)⁻¹ *
    radialDampingFactor (A / x.X) * radialCutoffFactor (A / (x.X * x.log ^ 2))
/-- On a positive scale the radial kernel has the original log, damping and cutoff factors multiplied by the dyadic weight. -/
theorem cubeRootRadialKernel_eq (x : Scale) {A : ℝ} (hA : 0 < A) (u : ℝ) :
    cubeRootRadialKernel x A u =
      smoothDyadicBox u * ((Real.log (A * u) / Real.log x.X * x.damping (A * u) *
        roughProductWindow x (A * u) : ℝ) : ℂ) := by
  obtain ⟨bounds, hB⟩ := smoothDyadicBox_has_bounds
  by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
  · have hu₀ : 0 < u := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hu.1
    have hLog : Real.log (A * u) / Real.log x.X =
        roughAtomScale x A + (Real.log x.X)⁻¹ * Real.log u := by
      rw [roughAtomScale, Real.log_mul hA.ne' hu₀.ne']
      ring
    have hD : -(A / x.X) * u = -(A * u) / x.X := by ring
    have hW : 2 - 2 * ((A / (x.X * x.log ^ 2)) * u) =
        2 - 2 * (A * u) / (x.X * x.log ^ 2) := by ring
    simp only [cubeRootRadialKernel, Pi.mul_apply, radialLogFactor, radialDampingFactor, radialCutoffFactor,
      safeRadialLog, safeRadialArg_eq hu.1, hLog, hD, hW, Scale.damping, roughProductWindow,
      Complex.ofReal_mul, Complex.ofReal_add, Complex.ofReal_inv, mul_assoc]
  · simp only [cubeRootRadialKernel, Pi.mul_apply, hB.2.1 u hu, zero_mul]
/-- The ordinary logarithm of the ambient scale X is positive. -/
private theorem scale_log_pos_nat (x : Scale) : 0 < Real.log x.X :=
  Real.log_pos ((by norm_num : (1 : ℝ) < 2).trans_le x.two_le)
/-- The auxiliary factor log(2X) in the radial product cutoff is at least one. -/
private theorem one_le_radial_scale_log (x : Scale) : 1 ≤ x.log := by
  calc
    1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith only [x.two_le])
/-- For the permitted radial scales the absolute normalized logarithm is at most the larger of k and six. -/
private theorem abs_radial_log_le (k : ℕ) (x : Scale) {A : ℝ}
    (hA : 1 / (2 : ℝ) ^ k ≤ A) (hUpper : A ≤ 2 * (x.X * x.log ^ 2)) :
    |roughAtomScale x A| ≤ max (k : ℝ) 6 := by
  have hA₀ : 0 < A := (by positivity : 0 < 1 / (2 : ℝ) ^ k).trans_le hA
  have hLog := scale_log_pos_nat x
  have hLog₂ : Real.log 2 ≤ Real.log x.X := Real.log_le_log (by norm_num) x.two_le
  have hU : 1 ≤ x.X * x.log ^ 2 :=
    one_le_mul_of_one_le_of_one_le ((by norm_num : (1 : ℝ) ≤ 2).trans x.two_le)
      (one_le_pow₀ (one_le_radial_scale_log x))
  have hL : -(k : ℝ) * Real.log 2 ≤ Real.log A := by
    have h := Real.log_le_log (by positivity : 0 < 1 / (2 : ℝ) ^ k) hA
    rw [one_div, Real.log_inv, Real.log_pow] at h
    simpa only [neg_mul] using h
  have hUpper' := Real.log_le_log hA₀ hUpper
  have hScale := (roughAtomScale_mem_Icc x (show x.X * x.log ^ 2 ∈ Set.Icc 1 (x.X * x.log ^ 2) from ⟨hU, le_rfl⟩)).2
  have hUpper'' : Real.log A ≤ 6 * Real.log x.X := by
    rw [Real.log_mul (by norm_num : (2 : ℝ) ≠ 0) (zero_lt_one.trans_le hU).ne'] at hUpper'
    have h := (div_le_iff₀ hLog).mp hScale
    linarith only [hUpper', h, hLog₂]
  change |Real.log A / Real.log x.X| ≤ _
  apply abs_le.mpr
  constructor
  · apply (le_div_iff₀ hLog).mpr
    exact (mul_le_mul_of_nonneg_right (neg_le_neg (le_max_left _ _)) hLog.le).trans
      ((mul_le_mul_of_nonpos_left hLog₂ (neg_nonpos.mpr (Nat.cast_nonneg k))).trans hL)
  · exact ((div_le_iff₀ hLog).mpr hUpper'').trans (le_max_right _ _)

/-- For fixed arity k the normalized radial kernel has uniform smooth-box bounds for all product scales A ≥ 2⁻ᵏ. -/
theorem cubeRootRadialKernel_has_bounds (k : ℕ) :
    ∃ bounds : ℕ → ℝ, ∀ (x : Scale) (A : ℝ), 1 / (2 : ℝ) ^ k ≤ A →
      SmoothBoxWeight bounds (cubeRootRadialKernel x A) := by
  obtain ⟨S, hS⟩ := smoothDyadicBox_has_bounds
  obtain ⟨L, hL⟩ := radialLogFactor_derivatives (max (k : ℝ) 6) (Real.log 2)⁻¹
  obtain ⟨C, hC⟩ := radialCutoffFactor_derivatives
  let D (n : ℕ) := (2 : ℝ) ^ n * (n.factorial : ℝ)
  let B := radialBoxProductBounds (radialBoxProductBounds (radialBoxProductBounds S L) D) C
  refine ⟨B, ?_⟩
  intro x A hA
  have hX : 0 < x.X := (by norm_num : (0 : ℝ) < 2).trans_le x.two_le
  have hULog : 0 < x.log := zero_lt_one.trans_le (one_le_radial_scale_log x)
  have hU : 0 < x.X * x.log ^ 2 := by positivity
  have hA₀ : 0 < A := (by positivity : 0 < 1 / (2 : ℝ) ^ k).trans_le hA
  by_cases h : A ≤ 2 * (x.X * x.log ^ 2)
  · have hb : |(Real.log x.X)⁻¹| ≤ (Real.log 2)⁻¹ := by
      rw [abs_of_nonneg (by have := scale_log_pos_nat x; positivity)]
      exact inv_anti₀ (Real.log_pos (by norm_num)) (Real.log_le_log (by norm_num) x.two_le)
    have hLog := smoothBox_mul_radial hS (contDiff_radialLogFactor _ _)
      (fun n u hu => hL _ _ n u (abs_radial_log_le k x hA h) hb hu)
    have hDamp := smoothBox_mul_radial hLog (contDiff_radialDampingFactor _)
      (fun n _ hu => radialDampingFactor_derivatives _ (div_nonneg hA₀.le hX.le) n hu.1)
    exact smoothBox_mul_radial hDamp (contDiff_radialCutoffFactor _)
      (fun n u hu => hC _ n u ⟨div_nonneg hA₀.le hU.le, (div_le_iff₀ hU).mpr h⟩ hu)
  · have hz : cubeRootRadialKernel x A = 0 := by
      funext u
      rw [cubeRootRadialKernel_eq x hA₀ u]
      by_cases hu : u ∈ Set.Icc (1 / 2 : ℝ) 2
      · have hAu : x.X * x.log ^ 2 ≤ A * u := by
          have hLarge := lt_of_not_ge h
          have hScale := mul_nonneg hA₀.le (sub_nonneg.mpr hu.1)
          nlinarith only [hLarge, hScale]
        have hW : roughProductWindow x (A * u) = 0 := by
          unfold roughProductWindow
          apply Real.smoothTransition.zero_of_nonpos
          have hRatio : 1 ≤ A * u / (x.X * x.log ^ 2) := (le_div_iff₀ hU).mpr (by simpa only [one_mul] using hAu)
          linarith only [hRatio, show 2 * (A * u) / (x.X * x.log ^ 2) = 2 * (A * u / (x.X * x.log ^ 2)) by ring]
        rw [hW, mul_zero, Complex.ofReal_zero, mul_zero]
        rfl
      · rw [hS.2.1 u hu, zero_mul]
        rfl
    rw [hz]
    refine ⟨contDiff_const, fun _ _ => rfl, ?_⟩
    intro j u
    rw [iteratedDeriv_const_zero, norm_zero]
    exact Finset.sum_nonneg (fun _ _ => by positivity)

/-- A finite partition of the normalized product puts each radial kernel on `[1/2,2]`. -/
theorem cubeRootRadialKernel_partition (x : Scale) (k : ℕ) {A u : ℝ} (hA : 0 < A)
    (hu : u ∈ Set.Icc (1 / (2 : ℝ) ^ k) ((2 : ℝ) ^ k)) :
    (∑ j ∈ Finset.range (2 * k + 1),
      cubeRootRadialKernel x (A * ((2 : ℝ) ^ j / (2 : ℝ) ^ k))
        (u / ((2 : ℝ) ^ j / (2 : ℝ) ^ k))) =
      ((Real.log (A * u) / Real.log x.X * x.damping (A * u) *
        roughProductWindow x (A * u) : ℝ) : ℂ) := by
  let s (j : ℕ) := (2 : ℝ) ^ j / (2 : ℝ) ^ k
  let L : ℂ := (Real.log (A * u) / Real.log x.X * x.damping (A * u) *
    roughProductWindow x (A * u) : ℝ)
  let v := u * (2 : ℝ) ^ k
  have hs (j : ℕ) : 0 < s j := by dsimp only [s]; positivity
  have hArg (j : ℕ) : A * s j * (u / s j) = A * u := by field_simp [(hs j).ne']
  have hScale (j : ℕ) : u / s j = v / (2 : ℝ) ^ j := by
    dsimp only [s, v]
    rw [div_div_eq_mul_div]
  have hV₁ : 1 ≤ v := (div_le_iff₀ (by positivity : 0 < (2 : ℝ) ^ k)).mp hu.1
  have hV₂ : v ≤ (2 : ℝ) ^ (2 * k) := by
    rw [two_mul, pow_add]
    exact mul_le_mul_of_nonneg_right hu.2 (by positivity)
  calc
    _ = ∑ j ∈ Finset.range (2 * k + 1), smoothDyadicBox (v / (2 : ℝ) ^ j) * L := by
      refine Finset.sum_congr rfl fun j _ => ?_
      change cubeRootRadialKernel x (A * s j) (u / s j) = _
      rw [cubeRootRadialKernel_eq x (mul_pos hA (hs j)), hArg j, hScale j]
    _ = _ := by rw [← Finset.sum_mul, smoothDyadicBox_partition v (2 * k) hV₁ hV₂, one_mul]
/-- On positive coordinates the Mellin phase converts multiplication into multiplication of phases. -/
private theorem mellinBoxPhase_mul_pos (t : ℝ) {u v : ℝ} (hu : 0 < u) (hv : 0 < v) :
    mellinBoxPhase t (u * v) = mellinBoxPhase t u * mellinBoxPhase t v := by
  unfold mellinBoxPhase
  rw [Real.log_mul hu.ne' hv.ne', mul_add, Complex.ofReal_add, add_mul, Complex.exp_add]

/-- A product-scale change contributes unit phases to the original coordinate twists. -/
theorem productBox_integral_eq_rescaled_schwartz_mellin {k : ℕ}
    (ν : Fin k → Measure ℝ) [∀ i, SigmaFinite (ν i)] (w : Fin k → ℝ → ℂ)
    (hw : ∀ i, Measurable (w i)) (hW : ∀ i, Integrable (w i) (ν i))
    (hPos : ∀ i, ∀ᵐ y ∂ν i, 0 < y) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (x : Scale) (Y r : Fin k → ℝ) (hY : ∀ i, 0 < Y i) (hr : ∀ i, 0 < r i)
    {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} (hψ : SmoothBoxWeight bounds ψ) (v : ℝ) :
    (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ ((∏ i, y i) / ∏ i, r i) * e (v * ∏ i, y i) *
      g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) ∂Measure.pi ν) =
        (1 / (2 * (Real.pi : ℂ))) *
          ∫ s : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x (fun i => Y i * r i) s *
            fullMellinBox ψ (fun t => ∏ i, mellinBoxPhase (t + logWindowMellinHeight x s i) (r i)⁻¹ *
              mellinBoxCoordinate (ν i) (w i) (t + logWindowMellinHeight x s i)) (v * ∏ i, r i) := by
  let R := ∏ i, r i
  have hR : 0 < R := Finset.prod_pos (fun i _ => hr i)
  let T (i : Fin k) : ℝ ≃ᵐ ℝ := MeasurableEquiv.mulLeft₀ (r i)⁻¹ (inv_ne_zero (hr i).ne')
  let Tπ := MeasurableEquiv.piCongrRight T
  let ν' (i : Fin k) := (ν i).map (T i)
  let W (i : Fin k) (u : ℝ) := w i (r i * u)
  let Z (i : Fin k) := Y i * r i
  have hT (i : Fin k) (u : ℝ) : T i u = (r i)⁻¹ * u := rfl
  have hTπ (y : Fin k → ℝ) (i : Fin k) : Tπ y i = T i (y i) := rfl
  have hCancel (i : Fin k) (u : ℝ) : r i * T i u = u := by
    rw [hT, ← mul_assoc, mul_inv_cancel₀ (hr i).ne', one_mul]
  have hProd (y : Fin k → ℝ) : (∏ i, T i (y i)) = (∏ i, y i) / R := by
    simp only [hT, Finset.prod_mul_distrib, ← Finset.prod_inv_distrib, R, div_eq_mul_inv]
    exact mul_comm _ _
  have hZ (i : Fin k) : 0 < Z i := mul_pos (hY i) (hr i)
  let hSigma (i : Fin k) : SigmaFinite (ν' i) := (T i).sigmaFinite_map
  have hM (i : Fin k) : Measurable (W i) := (hw i).comp (measurable_const_mul _)
  have hInt (i : Fin k) : Integrable (W i) (ν' i) :=
    (integrable_map_equiv (T i) (W i)).mpr (by simpa only [W, Function.comp_def, hCancel] using hW i)
  have hPos' (i : Fin k) : ∀ᵐ y ∂ν' i, 0 < y :=
    (T i).measurableEmbedding.ae_map_iff.mpr
      ((hPos i).mono fun u hu => by rw [hT]; exact mul_pos (inv_pos.mpr (hr i)) hu)
  have hMap : Measure.map Tπ (Measure.pi ν) = Measure.pi ν' :=
    Measure.pi_map_pi (μ := ν) (f := fun i => T i) (hμ := hSigma)
      (fun i => (T i).measurable.aemeasurable)
  have hNorm :
      (∫ y : Fin k → ℝ, (∏ i, W i (y i)) * ψ (∏ i, y i) * e ((v * R) * ∏ i, y i) *
        g (WithLp.toLp 2 (fun i => roughAtomScale x (Z i * y i))) ∂Measure.pi ν') =
      (∫ y : Fin k → ℝ, (∏ i, w i (y i)) * ψ ((∏ i, y i) / R) * e (v * ∏ i, y i) *
        g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) ∂Measure.pi ν) := by
    rw [← hMap, integral_map_equiv Tπ]
    apply integral_congr_ae
    exact Eventually.of_forall fun y => by
      have hPhase : v * (R * ((∏ i, y i) / R)) = v * ∏ i, y i := by field_simp [hR.ne']
      simp only [W, Z, hTπ, mul_assoc, hCancel, hProd, hPhase]
  rw [← hNorm, productBox_integral_eq_schwartz_mellin ν' W hM hInt hPos' g x Z hZ hψ (v * R)]
  have hMellin (i : Fin k) (t : ℝ) :
      mellinBoxCoordinate (ν' i) (W i) t =
        mellinBoxPhase t (r i)⁻¹ * mellinBoxCoordinate (ν i) (w i) t := by
    unfold mellinBoxCoordinate
    change (∫ u : ℝ, W i u * mellinBoxPhase t u ∂Measure.map (T i) (ν i)) = _
    rw [integral_map_equiv (T i), ← integral_const_mul]
    apply integral_congr_ae
    filter_upwards [hPos i] with u hu
    simp only [W, hCancel]
    simp only [hT, mellinBoxPhase_mul_pos t (inv_pos.mpr (hr i)) hu]
    ring
  simp only [hMellin, Z, R]
/-- The product of normalized box coordinates lies in the dyadic interval determined by their number. -/
private theorem product_normalizedBox_mem_Icc {k : ℕ} (y : Fin k → ℝ)
    (hy : ∀ i, y i ∈ Set.Icc (1 / 2 : ℝ) 2) :
    (∏ i, y i) ∈ Set.Icc (1 / (2 : ℝ) ^ k) ((2 : ℝ) ^ k) := by
  have hL := Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
    (f := fun _ => (1 / 2 : ℝ)) (g := y) (fun _ _ => by norm_num) (fun i _ => (hy i).1)
  have hU := Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
    (f := y) (g := fun _ => (2 : ℝ)) (fun i _ => (by norm_num : (0 : ℝ) ≤ 1 / 2).trans (hy i).1)
    (fun i _ => (hy i).2)
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, div_pow, one_pow] at hL hU
  exact ⟨hL, hU⟩

/-- The actual signed tuple weight on a normalized box is its fixed exponent window times
a finite sum of uniformly smooth product kernels. -/
theorem cubeRootLogTupleWeight_eq_radial_sum {c : CubeRootCase} (x : Scale) (p : CubeRootParameters c)
    {k : ℕ} (Y y : Fin k → ℝ) (hY : ∀ i, 1 ≤ Y i)
    (hy : ∀ i, y i ∈ Set.Icc (1 / 2 : ℝ) 2) (ht : ∀ i, 1 ≤ Y i * y i) :
    let A := ∏ i, Y i
    let u := ∏ i, y i
    (cubeRootLogTupleWeight x p (fun i => Y i * y i) : ℂ) =
      (Real.log x.X : ℂ) *
        (∑ j ∈ Finset.range (2 * k + 1),
          cubeRootRadialKernel x (A * ((2 : ℝ) ^ j / (2 : ℝ) ^ k))
            (u / ((2 : ℝ) ^ j / (2 : ℝ) ^ k))) *
          logWindowSchwartz (cubeRootLogWindow p) (contDiff_cubeRootLogWindow p k)
            (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) := by
  dsimp only
  let t (i : Fin k) := Y i * y i
  let A := ∏ i, Y i
  let u := ∏ i, y i
  have hN : ∏ i, t i = A * u := Finset.prod_mul_distrib
  have hAp : 0 < A := Finset.prod_pos (fun i _ => zero_lt_one.trans_le (hY i))
  rw [cubeRootRadialKernel_partition x k hAp (product_normalizedBox_mem_Icc y hy), ← hN]
  change (cubeRootLogTupleWeight x p t : ℂ) = _
  have hL : (Real.log x.X : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (Real.log_pos (by linarith only [x.two_le])).ne'
  by_cases hP : ∏ i, t i ≤ x.X * x.log ^ 2
  · have ht' (i : Fin k) : t i ∈ Set.Icc 1 (x.X * x.log ^ 2) := by
      refine ⟨ht i, ?_⟩
      refine (show t i ≤ ∏ l, t l from ?_).trans hP
      rw [← Finset.mul_prod_erase Finset.univ t (Finset.mem_univ i)]
      exact le_mul_of_one_le_right (zero_le_one.trans (ht i)) (Finset.one_le_prod₀ (fun l _ => ht l))
    rw [cubeRootLogTupleWeight_eq_logWindowSchwartz x p t ht']
    push_cast
    field_simp [hL]
    ring
  · rw [cubeRootLogTupleWeight_eq_zero_of_product_ge x p t (lt_of_not_ge hP).le]
    have hProdWindow : roughProductWindow x (∏ i, t i) = 0 := by
      have hU : 0 < x.X * x.log ^ 2 := by
        have hX : 0 < x.X := by linarith only [x.two_le]
        have hLog : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
        positivity
      have hRatio : 1 ≤ (∏ i, t i) / (x.X * x.log ^ 2) :=
        (le_div_iff₀ hU).mpr (by simpa only [one_mul] using (lt_of_not_ge hP).le)
      unfold roughProductWindow
      apply Real.smoothTransition.zero_of_nonpos
      rw [mul_div_assoc]
      linarith only [hRatio]
    simp only [hProdWindow, mul_zero, Complex.ofReal_zero, zero_mul]

end LeanGoldbach
