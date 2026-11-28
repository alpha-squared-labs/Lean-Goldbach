/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.MajorArcCoefficients
import LeanGoldbach.SingularSeries
import LeanGoldbach.CubeRootArcs
import LeanGoldbach.CubeRootDensity
import Mathlib.Analysis.Fourier.Convolution

/-! The Ramanujan and Fourier tails in the continuous major-arc replacement. -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.Moebius ENNReal FourierTransform

namespace LeanGoldbach

/-- Eliminate one continuous coordinate from a product reference. The other
coordinates can carry arbitrary measures, including finite sums of atoms. -/
theorem fourierInv_product_density {ι : Type*} [MeasurableSpace ι]
    (ν : Measure ι) [SFinite ν] {a : ι → ℝ} {w : ι → ℝ → ℝ}
    (ha : Measurable a) (haPos : ∀ᵐ t ∂ν, 0 < a t)
    (hw : Measurable (Function.uncurry w))
    (hwInt : Integrable (Function.uncurry w) (ν.prod volume)) :
    let density (u : ℝ) := ∫ t, (a t)⁻¹ * w t (u / a t) ∂ν
    Integrable density ∧ ∀ β : ℝ, (𝓕⁻ (fun u => (density u : ℂ))) β =
      ∫ z : ι × ℝ, (w z.1 z.2 : ℂ) * e (β * (a z.1 * z.2)) ∂ν.prod volume := by
  intro density
  let W (z : ι × ℝ) := (a z.1)⁻¹ * w z.1 (z.2 / a z.1)
  have ha' : Measurable fun z : ι × ℝ => a z.1 := ha.comp measurable_fst
  have hW : Measurable W :=
    ha'.inv.mul (hw.comp (measurable_fst.prodMk (measurable_snd.div ha')))
  have hWInt : Integrable W (ν.prod volume) := by
    apply (integrable_prod_iff hW.aestronglyMeasurable).mpr
    constructor
    · filter_upwards [hwInt.prod_right_ae, haPos] with t ht hPos
      change Integrable (fun u => w t u) at ht
      simpa only [W, div_eq_mul_inv, mul_comm (a t)⁻¹] using (ht.comp_mul_left' (inv_ne_zero hPos.ne')).const_mul (a t)⁻¹
    · refine hwInt.integral_norm_prod_left.congr ?_
      filter_upwards [haPos] with t hPos
      change (∫ u : ℝ, ‖w t u‖) = ∫ u : ℝ, ‖W (t, u)‖
      simp_rw [W, norm_mul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hPos)]
      rw [integral_const_mul, Measure.integral_comp_div (fun u => |w t u|) (a t), abs_of_pos hPos, smul_eq_mul, ← mul_assoc,
        inv_mul_cancel₀ hPos.ne', one_mul]
  refine ⟨hWInt.integral_prod_right, fun β => ?_⟩
  let phase (u : ℝ) := e (β * u)
  have hPhase : Continuous phase := by unfold phase e; fun_prop
  have hNorm (u : ℝ) : ‖phase u‖ = 1 := by
    simp [phase, e, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  let K (z : ι × ℝ) : ℂ := (W z : ℂ) * phase z.2
  let G (z : ι × ℝ) : ℂ := (w z.1 z.2 : ℂ) * phase (a z.1 * z.2)
  have hK : Integrable K (ν.prod volume) :=
    (Complex.ofRealCLM.integrable_comp hWInt).mul_bdd
      (hPhase.measurable.comp measurable_snd).aestronglyMeasurable
      (Filter.Eventually.of_forall fun z => (hNorm z.2).le)
  have hG : Integrable G (ν.prod volume) :=
    (Complex.ofRealCLM.integrable_comp hwInt).mul_bdd
      (hPhase.measurable.comp (ha'.mul measurable_snd)).aestronglyMeasurable
      (Filter.Eventually.of_forall fun z => (hNorm (a z.1 * z.2)).le)
  calc
    _ = ∫ u : ℝ, (density u : ℂ) * phase u := by
      rw [Real.fourierInv_eq']
      apply integral_congr_ae
      filter_upwards with u
      rw [smul_eq_mul, mul_comm]
      congr 2
      simp only [RCLike.inner_apply', RCLike.conj_to_real]
      push_cast
      ring
    _ = ∫ z, K z ∂ν.prod volume := by
      rw [integral_prod_symm K hK]
      apply integral_congr_ae
      filter_upwards with u
      simp only [K, density, W, integral_mul_const, integral_complex_ofReal]
    _ = ∫ z, G z ∂ν.prod volume := by
      rw [integral_prod K hK, integral_prod G hG]
      apply integral_congr_ae
      filter_upwards [haPos] with t hPos
      let F (u : ℝ) : ℂ := (w t (u / a t) : ℂ) * phase u
      have hEq (v : ℝ) : G (t, v) = F (a t * v) := by simp [G, F, hPos.ne']
      simp_rw [hEq]
      rw [Measure.integral_comp_mul_left, abs_of_pos (inv_pos.mpr hPos), Complex.real_smul,
        ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with u
      simp only [K, W, F, Complex.ofReal_mul, Complex.ofReal_inv, mul_assoc]
    _ = _ := rfl

/-- The density formula for a tuple with a selected continuous coordinate.
The factors left in the integral retain their original measures. -/
theorem fourierInv_pi_product_density {k : ℕ} (i : Fin (k + 1))
    (ν : Fin (k + 1) → Measure ℝ) [∀ j, SigmaFinite (ν j)]
    {ρ : ℝ → NNReal} (hρ : Measurable ρ)
    (hCont : ν i = volume.withDensity (fun u => (ρ u : ℝ≥0∞)))
    (hPos : ∀ j ≠ i, ∀ᵐ u ∂ν j, 0 < u)
    {w : (Fin (k + 1) → ℝ) → ℝ} (hw : Measurable w) (hwInt : Integrable w (Measure.pi ν)) :
    let rest := Measure.pi (fun j => ν (i.succAbove j))
    let a (t : Fin k → ℝ) := ∏ j, t j
    let density (u : ℝ) := ∫ t, (a t)⁻¹ * ((ρ (u / a t) : ℝ) * w (i.insertNth (u / a t) t)) ∂rest
    Integrable density ∧ ∀ β : ℝ, (𝓕⁻ (fun u => (density u : ℂ))) β =
      ∫ t : Fin (k + 1) → ℝ, (w t : ℂ) * e (β * ∏ j, t j) ∂Measure.pi ν := by
  intro rest a density
  let Q : ((Fin k → ℝ) × ℝ) ≃ᵐ (Fin (k + 1) → ℝ) :=
    MeasurableEquiv.prodComm.trans (MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) i).symm
  have hSwap : MeasurePreserving Prod.swap (rest.prod (ν i)) ((ν i).prod rest) := Measure.measurePreserving_swap
  have hQ : MeasurePreserving Q (rest.prod (ν i)) (Measure.pi ν) :=
    (measurePreserving_piFinSuccAbove ν i).symm.comp hSwap
  have hInsert (t : Fin k → ℝ) (u : ℝ) : Q (t, u) = i.insertNth u t := rfl
  have hProd (t : Fin k → ℝ) (u : ℝ) : (∏ j, Q (t, u) j) = a t * u := by
    rw [hInsert, i.prod_univ_succAbove]
    simp [a, mul_comm]
  have hMeasure : rest.prod (ν i) = (rest.prod volume).withDensity
      (fun z : (Fin k → ℝ) × ℝ => (ρ z.2 : ℝ≥0∞)) := by
    rw [hCont, prod_withDensity_right hρ.coe_nnreal_ennreal]
  let W (t : Fin k → ℝ) (u : ℝ) := (ρ u : ℝ) * w (i.insertNth u t)
  have hW : Measurable (Function.uncurry W) :=
    (hρ.coe_nnreal_real.comp measurable_snd).mul (hw.comp Q.measurable)
  have hWInt : Integrable (Function.uncurry W) (rest.prod volume) := by
    have h := hQ.integrable_comp_of_integrable hwInt
    rw [hMeasure] at h
    exact (integrable_withDensity_iff_integrable_smul (hρ.comp measurable_snd)).mp h
  have ha : Measurable a := Finset.measurable_fun_prod _ (fun j _ => measurable_pi_apply j)
  have haPos : ∀ᵐ t ∂rest, 0 < a t := by
    have h (j : Fin k) : ∀ᵐ t ∂rest, 0 < t j :=
      Measure.tendsto_eval_ae_ae.eventually (hPos _ (i.succAbove_ne j))
    exact (Filter.eventually_all.mpr h).mono fun t ht => Finset.prod_pos fun j _ => ht j
  obtain ⟨hDensity, hFourier⟩ := fourierInv_product_density rest ha haPos hW hWInt
  refine ⟨hDensity, fun β => (hFourier β).trans ?_⟩
  let G (t : Fin (k + 1) → ℝ) : ℂ := (w t : ℂ) * e (β * ∏ j, t j)
  calc
    _ = ∫ z, ρ z.2 • G (Q z) ∂rest.prod volume := by
      apply integral_congr_ae
      filter_upwards with z
      rcases z with ⟨t, u⟩
      have hPhase : (∏ j, i.insertNth u t j) = a t * u := by rw [← hInsert, hProd]
      simp only [W, G, hInsert, hPhase, NNReal.smul_def, Complex.real_smul, Complex.ofReal_mul, mul_assoc]
    _ = ∫ z, G (Q z) ∂rest.prod (ν i) := by
      rw [hMeasure]
      have hMeas : Measurable (fun z : (Fin k → ℝ) × ℝ => ρ z.2) := hρ.comp measurable_snd
      exact (integral_withDensity_eq_integral_smul hMeas (fun z => G (Q z))).symm
    _ = _ := hQ.integral_comp' G
/-- Nonnegative prime-coordinate density given by the smooth prime window divided by log t on the truncated interval. -/
def groupedContinuousCoordinateDensity (x : Scale) (cutoff : ℝ) : ℝ → NNReal :=
  (Set.Icc 1 (x.X * x.log ^ 2)).indicator
    (fun t => (groupedPrimeWindow cutoff t / Real.log t).toNNReal)
/-- The truncated prime-coordinate density is measurable. -/
theorem measurable_groupedContinuousCoordinateDensity (x : Scale) (cutoff : ℝ) :
    Measurable (groupedContinuousCoordinateDensity x cutoff) := by
  refine Measurable.indicator ?_ measurableSet_Icc
  have h : Continuous (groupedPrimeWindow cutoff) := by unfold groupedPrimeWindow; fun_prop
  exact (h.measurable.div Real.measurable_log).real_toNNReal
/-- Identifies the continuous prime-coordinate measure with Lebesgue measure weighted by its explicit density. -/
theorem groupedContinuousCoordinate_eq_withDensity (x : Scale) (cutoff : ℝ) :
    groupedContinuousCoordinate x cutoff =
      volume.withDensity (fun t => (groupedContinuousCoordinateDensity x cutoff t : ℝ≥0∞)) := by
  unfold groupedContinuousCoordinate
  rw [← withDensity_indicator measurableSet_Icc]
  congr 1
  funext t
  by_cases ht : t ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · rw [Set.indicator_of_mem ht, groupedContinuousCoordinateDensity, Set.indicator_of_mem ht]
    rfl
  · rw [Set.indicator_of_notMem ht, groupedContinuousCoordinateDensity, Set.indicator_of_notMem ht]
    rfl
/-- Almost every coordinate for the continuous prime measure is positive. -/
private theorem ae_groupedContinuousCoordinate_pos (x : Scale) (cutoff : ℝ) :
    ∀ᵐ t ∂groupedContinuousCoordinate x cutoff, 0 < t := by
  unfold groupedContinuousCoordinate
  exact ((ae_restrict_mem measurableSet_Icc).mono
    (fun _ ht => zero_lt_one.trans_le ht.1)).filter_mono (withDensity_absolutelyContinuous _ _).ae_le

/-- The real product density of the same tuple used in the continuous reference.
One factor is determined by the product and the other factors. -/
def cubeRootContinuousTupleDensity (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    (weight : (Fin (k + 1) → ℝ) → ℝ) (u : ℝ) : ℝ :=
  let i : Fin (k + 1) := 0
  ∫ t : Fin k → ℝ,
    let a := ∏ j, t j
    a⁻¹ * ((groupedContinuousCoordinateDensity x (cutoff i) (u / a) : ℝ) * weight (i.insertNth (u / a) t))
    ∂Measure.pi (fun j => groupedContinuousCoordinate x (cutoff (i.succAbove j)))
/-- The continuous tuple density is integrable and its inverse Fourier transform is the tuple reference. -/
theorem cubeRootContinuousTupleReference_eq_fourierInv (x : Scale) {k : ℕ} (cutoff : Fin (k + 1) → ℝ)
    {weight : (Fin (k + 1) → ℝ) → ℝ} (hw : Measurable weight)
    (hInt : Integrable weight (Measure.pi (fun j => groupedContinuousCoordinate x (cutoff j)))) :
    Integrable (cubeRootContinuousTupleDensity x cutoff weight) ∧
      ∀ β : ℝ, cubeRootContinuousTupleReference x cutoff weight β =
        (𝓕⁻ (fun u => (cubeRootContinuousTupleDensity x cutoff weight u : ℂ))) β := by
  let i : Fin (k + 1) := 0
  let ν (j : Fin (k + 1)) := groupedContinuousCoordinate x (cutoff j)
  let hSigma (j : Fin (k + 1)) : SigmaFinite (ν j) := by
    unfold ν groupedContinuousCoordinate
    infer_instance
  obtain ⟨hDensity, hRef⟩ := fourierInv_pi_product_density i ν
    (measurable_groupedContinuousCoordinateDensity x (cutoff i))
    (groupedContinuousCoordinate_eq_withDensity x (cutoff i))
    (fun j _ => ae_groupedContinuousCoordinate_pos x (cutoff j)) hw hInt
  exact ⟨hDensity, fun β => (hRef β).symm⟩
/-- Fourier coefficient integral restricted to the major interval for denominator q. -/
def majorArcIntegral (x : Scale) (q N : ℕ) (F : ℝ → ℂ) : ℂ :=
  ∫ β in Set.Icc (-x.majorRadius q) (x.majorRadius q),
    F β * frequency (-(N : ℤ)) (β : Circle)
/-- Sum of the major-interval integrals weighted by their Ramanujan sums. -/
def majorArcFiniteSum (x : Scale) (ref : ℕ → ℝ → ℂ) (N : ℕ) : ℂ :=
  ∑ q ∈ Icc 1 x.Q0, TauCeti.ramanujanSum q (N : ℤ) * majorArcIntegral x q N (ref q)
/-- Full real-line Fourier coefficient of the continuous reference at integer N. -/
def majorArcContinuousCoefficient (F : ℝ → ℂ) (N : ℕ) : ℂ :=
  ∫ β : ℝ, F β * frequency (-(N : ℤ)) (β : Circle)
/-- Identifies the continuous coefficient with the Fourier transform evaluated at N. -/
theorem majorArcContinuousCoefficient_eq_fourier (F : ℝ → ℂ) (N : ℕ) :
    majorArcContinuousCoefficient F N = 𝓕 F (N : ℝ) := by
  rw [majorArcContinuousCoefficient, Real.fourier_real_eq_integral_exp_smul]
  apply integral_congr_ae
  filter_upwards with β
  rw [smul_eq_mul, mul_comm (Complex.exp _) (F β)]
  congr 1
  simp only [frequency, fourier_coe_apply, Complex.ofReal_one, div_one]
  congr 1
  push_cast
  ring

/-- The phase in the major-arc coefficient evaluates an inverse transform. -/
theorem majorArcContinuousCoefficient_fourierInv {F : ℝ → ℂ} (hF : Integrable F)
    (hInv : Integrable (𝓕⁻ F)) (N : ℕ) (hCont : ContinuousAt F (N : ℝ)) :
    majorArcContinuousCoefficient (𝓕⁻ F) N = F N := by
  have hForward : Integrable (𝓕 F) := by
    have h := (Measure.measurePreserving_neg (volume : Measure ℝ)).integrable_comp_of_integrable hInv
    simpa only [Function.comp_def, Real.fourierInv_eq_fourier_neg, neg_neg] using h
  rw [majorArcContinuousCoefficient_eq_fourier]
  exact hF.fourier_fourierInv_eq hForward hCont

/-- Fourier inversion of a pair of real-axis density transforms. -/
theorem majorArcContinuousCoefficient_mul_fourierInv {F G : ℝ → ℂ}
    (hF : Integrable F) (hG : Integrable G) (hInv : Integrable (fun β => (𝓕⁻ F) β * (𝓕⁻ G) β))
    (N : ℕ) (hCont : ContinuousAt (fun n : ℝ => ∫ u : ℝ, F u * G (n - u)) (N : ℝ)) :
    majorArcContinuousCoefficient (fun β => (𝓕⁻ F) β * (𝓕⁻ G) β) N =
      ∫ u : ℝ, F u * G ((N : ℝ) - u) := by
  let C (n : ℝ) := ∫ u : ℝ, F u * G (n - u)
  have hC : Integrable C := hF.integrable_convolution (ContinuousLinearMap.mul ℂ ℂ) hG
  have hEq : (𝓕⁻ C) = fun β => (𝓕⁻ F) β * (𝓕⁻ G) β := by
    funext β
    simp only [Real.fourierInv_eq_fourier_neg]
    exact Real.fourier_mul_convolution_eq hF hG (-β)
  rw [← hEq] at hInv ⊢
  exact majorArcContinuousCoefficient_fourierInv hC hInv N hCont

/-- The unconstrained von Mangoldt main density gives the exact Laplace factor. -/
theorem fourierInv_dampedPositiveDensity (x : Scale) (β : ℝ) :
    (𝓕⁻ (fun u : ℝ => (dampedPositiveDensity x u : ℂ))) β = 1 / laplaceZ x β := by
  let a := -laplaceZ x β
  have hX : 0 < x.X := by linarith [x.two_le]
  have ha : a.re < 0 := by
    simpa [a, laplaceZ, Complex.mul_re, Complex.mul_im] using inv_pos.mpr hX
  rw [Real.fourierInv_eq']
  have hPhase (u : ℝ) :
      Complex.exp ((↑(2 * Real.pi * inner ℝ u β) : ℂ) * Complex.I) • (dampedPositiveDensity x u : ℂ) =
        (Set.Ioi (0 : ℝ)).indicator (fun t : ℝ => Complex.exp (a * (t : ℂ))) u := by
    by_cases hu : 0 < u
    · have hu' : u ∈ Set.Ioi (0 : ℝ) := hu
      rw [Set.indicator_of_mem hu', dampedPositiveDensity, ite_eq_left hu, Scale.damping, Complex.ofReal_exp,
        smul_eq_mul, ← Complex.exp_add]
      congr 1
      simp only [a, laplaceZ, RCLike.inner_apply', RCLike.conj_to_real]
      push_cast
      ring
    · simp [dampedPositiveDensity, hu]
  simp_rw [hPhase]
  rw [integral_indicator measurableSet_Ioi, integral_exp_mul_complex_Ioi ha]
  simp [a]
/-- Expresses the Mangoldt reference as the principal Gauss factor times an inverse Fourier transform. -/
theorem mangoldtReference_eq_gaussPrincipal_mul_fourierInv (x : Scale) (q : ℕ) (β : ℝ) :
    mangoldtReference x q β =
      gaussPrincipal q * (𝓕⁻ (fun u : ℝ => (dampedPositiveDensity x u : ℂ))) β := by
  rw [fourierInv_dampedPositiveDensity, mangoldtReference, one_div, div_eq_mul_inv]
/-- The inverse transform of the damped positive density decays as X divided by one plus X times the frequency. -/
theorem norm_fourierInv_dampedPositiveDensity_le (x : Scale) (β : ℝ) :
    ‖(𝓕⁻ (fun u : ℝ => (dampedPositiveDensity x u : ℂ))) β‖ ≤
      2 * x.X / (1 + x.X * |β|) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hRe : (laplaceZ x β).re = x.X⁻¹ := by
    simp [laplaceZ, Complex.mul_re, Complex.mul_im]
  have hIm : (laplaceZ x β).im = -(2 * Real.pi) * β := by
    simp [laplaceZ, Complex.mul_re, Complex.mul_im]
  have h₁ : x.X⁻¹ ≤ ‖laplaceZ x β‖ := hRe ▸ Complex.re_le_norm _
  have h₂ : |β| ≤ ‖laplaceZ x β‖ := calc
    _ ≤ (2 * Real.pi) * |β| :=
      le_mul_of_one_le_left (abs_nonneg _) (by linarith [Real.pi_gt_three])
    _ ≤ _ := by
      simpa [hIm, abs_mul, abs_of_nonneg (show 0 ≤ 2 * Real.pi by positivity)] using
        Complex.abs_im_le_norm (laplaceZ x β)
  have hz : 0 < ‖laplaceZ x β‖ := (inv_pos.mpr hX).trans_le h₁
  rw [fourierInv_dampedPositiveDensity, norm_div, norm_one,
    div_le_div_iff₀ hz (by positivity : 0 < 1 + x.X * |β|), one_mul]
  calc
    _ = x.X * (x.X⁻¹ + |β|) := by rw [mul_add, mul_inv_cancel₀ hX.ne']
    _ ≤ x.X * (‖laplaceZ x β‖ + ‖laplaceZ x β‖) :=
      mul_le_mul_of_nonneg_left (add_le_add h₁ h₂) hX.le
    _ = _ := by ring
/-- The Ramanujan sum times the squared principal Gauss factor is the corresponding singular-series term. -/
theorem ramanujanSum_mul_gaussPrincipal_sq (N q : ℕ) :
    TauCeti.ramanujanSum q (N : ℤ) * gaussPrincipal q ^ 2 = (singularTerm N q : ℂ) := by
  have hR : TauCeti.ramanujanSum q (N : ℤ) = ((TauCeti.ramanujanSum q (N : ℤ)).re : ℂ) := by
    apply Complex.ext
    · simp
    · simp [TauCeti.ramanujanSum_im]
  let g : ℝ := (μ q : ℝ) / (q.totient : ℝ)
  have hG : gaussPrincipal q = Complex.ofReal g := by simp [gaussPrincipal, g]
  have hGsq : gaussPrincipal q ^ 2 = Complex.ofReal (g ^ 2) := by
    exact (congrArg (fun z : ℂ => z ^ 2) hG).trans (Complex.ofReal_pow g 2).symm
  calc
    _ = Complex.ofReal ((TauCeti.ramanujanSum q (N : ℤ)).re * g ^ 2) := by
      rw [hGsq, Complex.ofReal_mul, ← hR]
    _ = _ := by
      apply congrArg Complex.ofReal
      dsimp [g, singularTerm]
      rw [div_pow]
      ring
/-- The denominator-one contribution to the singular series equals one. -/
private theorem singularTerm_at_one (N : ℕ) : singularTerm N 1 = 1 := by
  simp [singularTerm, TauCeti.ramanujanSum_one_left]

/-- The signed truncation can be controlled by the absolute Ramanujan tail. -/
theorem binarySingularSeries_partial_sub_le_tail (N Q : ℕ) (hN : 1 ≤ N) :
    |(∑ q ∈ Icc 1 Q, singularTerm N q) - singularSeries N| ≤
      ∑' q : ℕ, if Q < q then |singularTerm N q| else 0 := by
  let U := Icc 1 Q
  let t (q : ℕ) := if Q < q then singularTerm N q else 0
  let s (q : ℕ) := if q ∈ U then singularTerm N q else 0
  have hAll := (binarySingularSeries_eulerProduct N hN).1
  have ht : Summable (fun q => ‖t q‖) := hAll.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun q => by dsimp [t]; split_ifs <;> simp)
  have hs : Summable s := summable_of_ne_finset_zero (s := U) (fun q hq => ite_eq_right hq)
  have hSplit (q : ℕ) : singularTerm N q = s q + t q := by
    by_cases hq : Q < q
    · have hqu : q ∉ U := fun hm => (not_le_of_gt hq) (Finset.mem_Icc.mp hm).2
      simp [s, t, hq, hqu]
    · rcases Nat.eq_zero_or_pos q with rfl | hq₁
      · simp [s, t, U, singularTerm]
      · have hqu : q ∈ U := Finset.mem_Icc.mpr ⟨hq₁, le_of_not_gt hq⟩
        simp [s, t, hq, hqu]
  have hSum : singularSeries N = (∑ q ∈ U, singularTerm N q) + ∑' q, t q := by
    calc
      _ = ∑' q : ℕ, (s q + t q) := tsum_congr hSplit
      _ = (∑' q : ℕ, s q) + ∑' q : ℕ, t q := Summable.tsum_add hs ht.of_norm
      _ = _ := by
        rw [tsum_eq_sum (s := U) (fun q hq => ite_eq_right hq)]
        congr 1
        exact Finset.sum_congr rfl (fun q hq => ite_eq_left hq)
  rw [hSum, sub_add_cancel_left, abs_neg]
  simpa only [Real.norm_eq_abs, t, apply_ite, abs_zero] using norm_tsum_le_tsum_norm ht

/-- Absolute summation over a finite block costs at most a divisor-sized factor. -/
theorem absoluteSingularSeries_sum_le (η : ℝ) (hη : 0 < η) (hη₁ : η < 1 / 2) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N Q : ℕ), 1 ≤ N →
      (∑ q ∈ Icc 1 Q, |singularTerm N q|) ≤ C * (N : ℝ) ^ η := by
  obtain ⟨C, hC, hTail⟩ := binarySingularSeries_tail η hη hη₁
  refine ⟨1 + C, by positivity, fun N Q hN => ?_⟩
  let t (q : ℕ) := if 1 < q then |singularTerm N q| else 0
  have ht : Summable t := ((binarySingularSeries_eulerProduct N hN).1).of_nonneg_of_le
    (fun q => by dsimp [t]; split_ifs <;> positivity)
    (fun q => by dsimp [t]; split_ifs <;> simp)
  have ht₁ : (∑' q : ℕ, t q) ≤ C * (N : ℝ) ^ η := by
    simpa using hTail N 1 hN le_rfl
  have hN₁ : (1 : ℝ) ≤ (N : ℝ) ^ η :=
    Real.one_le_rpow (by exact_mod_cast hN) hη.le
  calc
    _ ≤ ∑ q ∈ Icc 1 Q, ((if q = 1 then (1 : ℝ) else 0) + t q) := by
      apply Finset.sum_le_sum
      intro q hq
      by_cases hq₁ : q = 1
      · simp [hq₁, t, singularTerm_at_one]
      · have hq₂ : 1 < q := lt_of_le_of_ne (Finset.mem_Icc.mp hq).1 (Ne.symm hq₁)
        simp [hq₁, hq₂, t]
    _ = (∑ q ∈ Icc 1 Q, if q = 1 then (1 : ℝ) else 0) + ∑ q ∈ Icc 1 Q, t q := by
      rw [Finset.sum_add_distrib]
    _ ≤ 1 + ∑' q : ℕ, t q := by
      apply add_le_add
      · simp
        split_ifs <;> norm_num
      · exact ht.sum_le_tsum _ (fun q _ => by dsimp [t]; split_ifs <;> positivity)
    _ ≤ 1 + C * (N : ℝ) ^ η := add_le_add le_rfl ht₁
    _ ≤ _ := by rw [add_mul, one_mul]; exact add_le_add hN₁ le_rfl
/-- Summable inverse-power constant used in the Ramanujan gcd estimate. -/
def ramanujanGcdSumConstant : ℝ := ∑' q : ℕ, ((q : ℝ) ^ (3 / 2 : ℝ))⁻¹
/-- The inverse-power constant in the gcd estimate is nonnegative. -/
theorem ramanujanGcdSumConstant_nonneg : 0 ≤ ramanujanGcdSumConstant :=
  tsum_nonneg fun _ => by positivity

/-- A uniform positive-denominator tail bound, also applicable to references
whose large-modulus bound has a denominator (q^2) without a Möbius factor. -/
theorem sum_gcd_div_sq_le (N : ℕ) (hN : 1 ≤ N) (I : Finset ℕ) {Q : ℝ} (hQ : 1 ≤ Q)
    (hI : ∀ q ∈ I, Q ≤ (q : ℝ)) :
    (∑ q ∈ I, (N.gcd q : ℝ) / (q : ℝ) ^ 2) ≤
      (N.divisors.card : ℝ) * ramanujanGcdSumConstant / Real.sqrt Q := by
  have hQ₀ : 0 < Q := zero_lt_one.trans_le hQ
  let A := (Real.sqrt Q)⁻¹
  have hA : 0 ≤ A := by dsimp [A]; positivity
  have hPoint (q : ℕ) (hq : q ∈ I) :
      (N.gcd q : ℝ) / (q : ℝ) ^ 2 ≤ A * ((N.gcd q : ℝ) / (q : ℝ) ^ (3 / 2 : ℝ)) := by
    have hq₀ : 0 < (q : ℝ) := hQ₀.trans_le (hI q hq)
    have hD : ((q : ℝ) ^ (1 / 2 : ℝ))⁻¹ ≤ A := by
      dsimp [A]
      rw [← Real.sqrt_eq_rpow]
      exact inv_anti₀ (Real.sqrt_pos.mpr hQ₀) (Real.sqrt_le_sqrt (hI q hq))
    calc
      _ = ((q : ℝ) ^ (1 / 2 : ℝ))⁻¹ * ((N.gcd q : ℝ) / (q : ℝ) ^ (3 / 2 : ℝ)) := by
        rw [← Real.rpow_natCast,
          show ((2 : ℕ) : ℝ) = 1 / 2 + 3 / 2 by norm_num, Real.rpow_add hq₀]
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hD (by positivity)
  calc
    _ ≤ ∑ q ∈ I, A * ((N.gcd q : ℝ) / (q : ℝ) ^ (3 / 2 : ℝ)) := Finset.sum_le_sum hPoint
    _ = A * ∑ q ∈ I, (N.gcd q : ℝ) / (q : ℝ) ^ (3 / 2 : ℝ) := (Finset.mul_sum _ _ _).symm
    _ ≤ A * ((N.divisors.card : ℝ) * ramanujanGcdSumConstant) :=
      mul_le_mul_of_nonneg_left (sum_gcd_div_rpow_le (by norm_num) N hN I) hA
    _ = _ := by dsimp [A]; ring
/-- Multiplication by the major-arc phase preserves integrability. -/
private theorem integrable_mul_majorArcPhase (N : ℕ) {ν : Measure ℝ} {F : ℝ → ℂ}
    (hf : Integrable F ν) :
    Integrable (fun t : ℝ => F t * frequency (-(N : ℤ)) (t : Circle)) ν :=
  hf.mul_bdd
    (((fourier (-(N : ℤ))).continuous.comp (AddCircle.continuous_mk' 1)).aestronglyMeasurable)
    (Filter.Eventually.of_forall fun t => (norm_frequency (-(N : ℤ)) (t : Circle)).le)

/-- The signed square and the selected products on the continuous side invert
to the corresponding signed sum of real-axis convolutions. -/
theorem majorArcContinuousCoefficient_signed_fourierInv {ι : Type*} (I : Finset ι)
    (N : ℕ) {F T : ℝ → ℂ} {U V : ι → ℝ → ℂ}
    (hF : Integrable F ∧ Integrable (fun β => (𝓕⁻ F) β ^ 2) ∧
      ContinuousAt (fun n : ℝ => ∫ u : ℝ, F u * F (n - u)) (N : ℝ))
    (hT : Integrable T ∧ Integrable (fun β => (𝓕⁻ T) β ^ 2) ∧
      ContinuousAt (fun n : ℝ => ∫ u : ℝ, T u * T (n - u)) (N : ℝ))
    (hPairs : ∀ i ∈ I, Integrable (U i) ∧ Integrable (V i) ∧
      Integrable (fun β => (𝓕⁻ (U i)) β * (𝓕⁻ (V i)) β) ∧
      ContinuousAt (fun n : ℝ => ∫ u : ℝ, U i u * V i (n - u)) (N : ℝ)) :
    majorArcContinuousCoefficient (fun β =>
      (𝓕⁻ F) β ^ 2 - ((𝓕⁻ T) β ^ 2 + 2 * ∑ i ∈ I, (𝓕⁻ (U i)) β * (𝓕⁻ (V i)) β)) N =
        (∫ u : ℝ, F u * F ((N : ℝ) - u)) -
          ((∫ u : ℝ, T u * T ((N : ℝ) - u)) + 2 * ∑ i ∈ I, ∫ u : ℝ, U i u * V i ((N : ℝ) - u)) := by
  let P (β : ℝ) := (𝓕⁻ F) β * (𝓕⁻ F) β
  let Q (β : ℝ) := (𝓕⁻ T) β * (𝓕⁻ T) β
  let R (i : ι) (β : ℝ) := (𝓕⁻ (U i)) β * (𝓕⁻ (V i)) β
  have hP : Integrable P := by simpa only [P, pow_two] using hF.2.1
  have hQ : Integrable Q := by simpa only [Q, pow_two] using hT.2.1
  have hR (i : ι) (hi : i ∈ I) : Integrable (R i) := (hPairs i hi).2.2.1
  have hSum : Integrable (fun β => ∑ i ∈ I, R i β) := integrable_finsetSum I hR
  have hSplit :
      majorArcContinuousCoefficient (fun β => P β - (Q β + 2 * ∑ i ∈ I, R i β)) N =
        majorArcContinuousCoefficient P N -
          (majorArcContinuousCoefficient Q N + 2 * ∑ i ∈ I, majorArcContinuousCoefficient (R i) N) := by
    unfold majorArcContinuousCoefficient
    have hQ' := integrable_mul_majorArcPhase N hQ
    have hSum' := (integrable_mul_majorArcPhase N hSum).const_mul (2 : ℂ)
    have hSub := integral_sub (integrable_mul_majorArcPhase N hP) (hQ'.add hSum')
    simp only [Pi.add_apply] at hSub
    simp only [sub_mul, add_mul, mul_assoc]
    rw [hSub, integral_add hQ' hSum', integral_const_mul]
    simp_rw [Finset.sum_mul]
    rw [integral_finsetSum I (fun i hi => integrable_mul_majorArcPhase N (hR i hi))]
  simp only [pow_two]
  rw [hSplit, majorArcContinuousCoefficient_mul_fourierInv hF.1 hF.1 hP N hF.2.2,
    majorArcContinuousCoefficient_mul_fourierInv hT.1 hT.1 hQ N hT.2.2]
  congr 3
  exact Finset.sum_congr rfl fun i hi =>
    majorArcContinuousCoefficient_mul_fourierInv (hPairs i hi).1 (hPairs i hi).2.1
      (hR i hi) N (hPairs i hi).2.2.2
/-- Convolution of the indicated densities varies continuously with the centre. -/
private theorem continuous_density_convolution {F G : ℝ → ℂ}
    (hF : Integrable F) (hG : Integrable G) {C : ℝ} (hBound : ∀ᵐ u, ‖G u‖ ≤ C) :
    Continuous (fun n : ℝ => ∫ u : ℝ, F u * G (n - u)) := by
  let B := max 1 C
  have hB : 0 < B := zero_lt_one.trans_le (le_max_left _ _)
  have hReflected (n : ℝ) : ∀ᵐ u, ‖G (n - u)‖ ≤ B :=
    ((volume : Measure ℝ).measurePreserving_sub_left n).quasiMeasurePreserving.ae
      (hBound.mono fun _ hu => hu.trans (le_max_right _ _))
  have hProd (f : ℝ → ℂ) (hf : Integrable f) (n : ℝ) : Integrable (fun u => f u * G (n - u)) := by
    have hM : AEStronglyMeasurable (fun u => G (n - u)) volume :=
      hG.aestronglyMeasurable.comp_measurePreserving ((volume : Measure ℝ).measurePreserving_sub_left n)
    exact hf.mul_bdd hM (hReflected n)
  apply continuous_of_uniform_approx_of_continuous
  intro s hs
  obtain ⟨ε, hε, hεs⟩ := Metric.mem_uniformity_dist.mp hs
  obtain ⟨f, hSupport, hClose, hCont, hInt⟩ :=
    hF.exists_hasCompactSupport_integral_sub_le (div_pos (half_pos hε) hB)
  refine ⟨fun n => ∫ u : ℝ, f u * G (n - u), ?_, fun n => hεs ?_⟩
  · exact hSupport.continuous_convolution_left (L := ContinuousLinearMap.mul ℂ ℂ)
      hCont hG.locallyIntegrable
  · change dist (∫ u : ℝ, F u * G (n - u)) (∫ u : ℝ, f u * G (n - u)) < ε
    rw [dist_eq_norm, ← integral_sub (hProd F hF n) (hProd f hInt n)]
    simp only [← sub_mul]
    have hDiff := (hF.sub hInt).norm
    calc
      _ ≤ ∫ u : ℝ, ‖(F u - f u) * G (n - u)‖ := norm_integral_le_integral_norm _
      _ ≤ ∫ u : ℝ, ‖F u - f u‖ * B :=
        integral_mono_ae (hProd (F - f) (hF.sub hInt) n).norm (hDiff.mul_const B) <|
          (hReflected n).mono fun u hu => by
            change ‖(F u - f u) * G (n - u)‖ ≤ ‖F u - f u‖ * B
            rw [norm_mul]
            exact mul_le_mul_of_nonneg_left hu (norm_nonneg _)
      _ = (∫ u : ℝ, ‖F u - f u‖) * B := integral_mul_const _ _
      _ ≤ ε / 2 := (le_div_iff₀ hB).mp hClose
      _ < ε := half_lt_self hε
/-- An integrable essentially bounded density has a square-integrable inverse Fourier transform. -/
private theorem memLp_two_fourierInv_of_ae_bounded {F : ℝ → ℂ} {C : ℝ}
    (hF : Integrable F) (hBound : ∀ᵐ u, ‖F u‖ ≤ C) : MemLp (𝓕⁻ F) 2 := by
  have hSquare : Integrable (fun u => ‖F u‖ ^ 2) := by
    have hNorm := hF.aestronglyMeasurable.norm
    have hMeas : AEStronglyMeasurable (fun u => ‖F u‖ ^ 2) volume := by
      rw [show (fun u => ‖F u‖ ^ 2) = (fun u => ‖F u‖) * (fun u => ‖F u‖) from funext fun _ => pow_two _]
      exact hNorm.mul hNorm
    refine (hF.norm.mul_const C).mono' hMeas ?_
    filter_upwards [hBound] with u hu
    rw [Real.norm_of_nonneg (sq_nonneg _), pow_two]
    exact mul_le_mul_of_nonneg_left hu (norm_nonneg _)
  have hTwo := (memLp_two_iff_integrable_sq_norm hF.aestronglyMeasurable).mpr hSquare
  rw [show (𝓕⁻ F) = fun u => 𝓕 F (-u) from funext fun u => Real.fourierInv_eq_fourier_neg ..]
  simpa only [Function.comp_def] using
    (realFourier_memLp_and_energy hF hTwo).1.comp_measurePreserving
      (Measure.measurePreserving_neg (volume : Measure ℝ))
/-- The product of the two inverse transforms is integrable and the density convolution is continuous. -/
private theorem density_product_fourier_data {F G : ℝ → ℂ} {A B : ℝ}
    (hF : Integrable F) (hG : Integrable G)
    (hA : ∀ᵐ u, ‖F u‖ ≤ A) (hB : ∀ᵐ u, ‖G u‖ ≤ B) :
    Integrable (fun β => (𝓕⁻ F) β * (𝓕⁻ G) β) ∧
      Continuous (fun n : ℝ => ∫ u : ℝ, F u * G (n - u)) :=
  ⟨(memLp_two_fourierInv_of_ae_bounded hF hA).integrable_mul (memLp_two_fourierInv_of_ae_bounded hG hB),
    continuous_density_convolution hF hG hB⟩

/-- Real-axis inversion of the complete comparison, including the two products
supported on boundary modes. The density functions may be discontinuous. -/
theorem majorArcContinuousCoefficient_re_signed_density {ι : Type*} (x : Scale)
    (I : Finset ι) (N : ℕ) {T : ℝ → ℝ} {U V : ι → ℝ → ℝ}
    (hT : Integrable T ∧ ∃ C : ℝ, ∀ᵐ u, |T u| ≤ C)
    (hU : ∀ k ∈ I, Integrable (U k) ∧ ∃ C : ℝ, ∀ᵐ u, |U k u| ≤ C)
    (hV : ∀ k ∈ I, Integrable (V k) ∧ ∃ C : ℝ, ∀ᵐ u, |V k u| ≤ C) :
    (majorArcContinuousCoefficient (fun β =>
      (1 / laplaceZ x β) ^ 2 -
        ((𝓕⁻ (fun u => (T u : ℂ))) β ^ 2 +
          2 * ∑ k ∈ I, (𝓕⁻ (fun u => (U k u : ℂ))) β * (𝓕⁻ (fun u => (V k u : ℂ))) β)) N).re =
      cubeRootSignedConvolution x T (fun u v => ∑ k ∈ I, U k u * V k v) N := by
  let F (u : ℝ) : ℂ := dampedPositiveDensity x u
  let f (u : ℝ) : ℂ := T u
  let g (k : ι) (u : ℝ) : ℂ := U k u
  let h (k : ι) (u : ℝ) : ℂ := V k u
  have hData (a b : ℝ → ℝ)
      (ha : Integrable a ∧ ∃ C : ℝ, ∀ᵐ u, |a u| ≤ C)
      (hb : Integrable b ∧ ∃ C : ℝ, ∀ᵐ u, |b u| ≤ C) :
      Integrable (fun u => (a u : ℂ)) ∧ Integrable (fun u => (b u : ℂ)) ∧
        Integrable (fun β => (𝓕⁻ (fun u => (a u : ℂ))) β * (𝓕⁻ (fun u => (b u : ℂ))) β) ∧
        ContinuousAt (fun n : ℝ => ∫ u : ℝ, (a u : ℂ) * (b (n - u) : ℂ)) (N : ℝ) := by
    obtain ⟨h₁, A, hA⟩ := ha
    obtain ⟨h₂, B, hB⟩ := hb
    have h₁' := Complex.ofRealCLM.integrable_comp h₁
    have h₂' := Complex.ofRealCLM.integrable_comp h₂
    have h := density_product_fourier_data h₁' h₂'
      (by simpa only [Complex.ofRealCLM_apply, Complex.norm_real, Real.norm_eq_abs] using hA)
      (by simpa only [Complex.ofRealCLM_apply, Complex.norm_real, Real.norm_eq_abs] using hB)
    exact ⟨h₁', h₂', h.1, h.2.continuousAt⟩
  have hBase : Integrable (dampedPositiveDensity x) ∧ ∃ C : ℝ, ∀ᵐ u, |dampedPositiveDensity x u| ≤ C :=
    ⟨integrable_dampedPositiveDensity x, 1, Filter.Eventually.of_forall fun u => by
      rw [abs_of_nonneg (dampedPositiveDensity_nonneg x u)]
      exact dampedPositiveDensity_le_one x u⟩
  have hF' := hData _ _ hBase hBase
  have hf' := hData _ _ hT hT
  have hEq := majorArcContinuousCoefficient_signed_fourierInv I N (F := F) (T := f) (U := g) (V := h)
    ⟨hF'.1, by simpa only [pow_two] using hF'.2.2.1, hF'.2.2.2⟩
    ⟨hf'.1, by simpa only [pow_two] using hf'.2.2.1, hf'.2.2.2⟩
    (fun k hk => hData _ _ (hU k hk) (hV k hk))
  simp_rw [show ∀ β, (𝓕⁻ F) β = 1 / laplaceZ x β from fourierInv_dampedPositiveDensity x] at hEq
  change (majorArcContinuousCoefficient (fun β =>
    (1 / laplaceZ x β) ^ 2 - ((𝓕⁻ f) β ^ 2 + 2 * ∑ k ∈ I, (𝓕⁻ (g k)) β * (𝓕⁻ (h k)) β)) N).re = _
  rw [hEq]
  have hInt (a b : ℝ → ℝ) (ha : Integrable a) (hb : Integrable b)
      (hB : ∃ C : ℝ, ∀ᵐ u, |b u| ≤ C) : Integrable (fun u => a u * b ((N : ℝ) - u)) := by
    obtain ⟨C, hC⟩ := hB
    have h := (volume : Measure ℝ).measurePreserving_sub_left (N : ℝ)
    exact ha.mul_bdd (hb.aestronglyMeasurable.comp_measurePreserving h)
      (h.quasiMeasurePreserving.ae (by simpa only [Real.norm_eq_abs] using hC))
  have hSigned := hInt T T hT.1 hT.1 hT.2
  have hCross (k : ι) (hk : k ∈ I) := hInt (U k) (V k) (hU k hk).1 (hV k hk).1 (hV k hk).2
  have hSum := integrable_finsetSum I hCross
  unfold cubeRootSignedConvolution
  rw [integral_sub
    (f := fun u => dampedPositiveDensity x u * dampedPositiveDensity x ((N : ℝ) - u) - T u * T ((N : ℝ) - u))
    (g := fun u => 2 * ∑ k ∈ I, U k u * V k ((N : ℝ) - u))
    ((integrable_dampedPositiveDensity_mul x N).sub hSigned) (hSum.const_mul 2),
    integral_sub (integrable_dampedPositiveDensity_mul x N) hSigned, integral_const_mul,
    integral_finsetSum I hCross]
  dsimp only [F, f, g, h]
  simp only [← Complex.ofReal_mul, integral_complex_ofReal, ← Complex.ofReal_sum,
    ← Complex.ofReal_ofNat (n := 2), ← Complex.ofReal_add, ← Complex.ofReal_sub, Complex.ofReal_re]
  ring
/-- The norm of a phase-weighted integral is bounded by the integral of the amplitude norm. -/
private theorem norm_integral_mul_majorArcPhase_le (N : ℕ) (F : ℝ → ℂ) (ν : Measure ℝ) :
    ‖∫ t : ℝ, F t * frequency (-(N : ℤ)) (t : Circle) ∂ν‖ ≤ ∫ t : ℝ, ‖F t‖ ∂ν := by
  simpa only [norm_mul, norm_frequency, mul_one] using
    norm_integral_le_integral_norm («μ» := ν) (fun t : ℝ => F t * frequency (-(N : ℤ)) (t : Circle))
/-- A constant factor pulls out of the major-arc coefficient integral. -/
theorem majorArcIntegral_const_mul (x : Scale) (q N : ℕ) (c : ℂ) (F : ℝ → ℂ) :
    majorArcIntegral x q N (fun β => c * F β) = c * majorArcIntegral x q N F := by
  simp only [majorArcIntegral, mul_assoc, integral_const_mul]
/-- Bounds the change in a restricted coefficient by the integrated norm of the reference difference. -/
theorem norm_majorArcIntegral_sub_le (x : Scale) (q N : ℕ) (F G : ℝ → ℂ)
    (hF : IntegrableOn F (Set.Icc (-x.majorRadius q) (x.majorRadius q)))
    (hG : IntegrableOn G (Set.Icc (-x.majorRadius q) (x.majorRadius q))) :
    ‖majorArcIntegral x q N F - majorArcIntegral x q N G‖ ≤
      ∫ β in Set.Icc (-x.majorRadius q) (x.majorRadius q), ‖F β - G β‖ := by
  unfold majorArcIntegral
  rw [← integral_sub (integrable_mul_majorArcPhase N hF) (integrable_mul_majorArcPhase N hG)]
  simp_rw [← sub_mul]
  exact norm_integral_mul_majorArcPhase_le N (fun t => F t - G t) _
/-- Bounds the error from restricting a full coefficient by the integral outside the major interval. -/
theorem norm_majorArcIntegral_sub_full_le (x : Scale) (q N : ℕ) (F : ℝ → ℂ) (hF : Integrable F) :
    ‖majorArcIntegral x q N F - majorArcContinuousCoefficient F N‖ ≤
      ∫ β in (Set.Icc (-x.majorRadius q) (x.majorRadius q))ᶜ, ‖F β‖ := by
  unfold majorArcIntegral majorArcContinuousCoefficient
  rw [← integral_add_compl measurableSet_Icc (integrable_mul_majorArcPhase N hF),
    sub_add_cancel_left, norm_neg]
  exact norm_integral_mul_majorArcPhase_le N F _
/-- Even quadratic-decay kernel used to bound the discarded Fourier tails. -/
private def inverseAffineSquare (X t : ℝ) : ℝ := ((1 + X * |t|) ^ 2)⁻¹
/-- Evaluates the right tail of the quadratic-decay kernel at a nonnegative radius. -/
private theorem inverseAffineSquare_integral_Ioi {X R : ℝ} (hX : 0 < X) (hR : 0 ≤ R) :
    IntegrableOn (inverseAffineSquare X) (Set.Ioi R) ∧
      (∫ t in Set.Ioi R, inverseAffineSquare X t) = 1 / (X * (1 + X * R)) := by
  let d := X⁻¹
  let f (t : ℝ) := t ^ (-2 : ℝ)
  have hRd : 0 < R + d := add_pos_of_nonneg_of_pos hR (inv_pos.mpr hX)
  have hShift : (fun t : ℝ => t + d) ⁻¹' Set.Ioi (R + d) = Set.Ioi R := by
    ext t
    simp
  have hAdd := measurePreserving_add_right (volume : Measure ℝ) d
  have hEmb : MeasurableEmbedding (fun t : ℝ => t + d) :=
    (Homeomorph.addRight d).isClosedEmbedding.measurableEmbedding
  have hInt : IntegrableOn (fun t => f (t + d)) (Set.Ioi R) := by
    rw [← hShift]
    exact (hAdd.integrableOn_comp_preimage hEmb).2 (integrableOn_Ioi_rpow_of_lt (by norm_num) hRd)
  have hEq (t : ℝ) (ht : t ∈ Set.Ioi R) :
      inverseAffineSquare X t = (X ^ 2)⁻¹ * f (t + d) := by
    have ht₀ : 0 ≤ t := hR.trans (Set.mem_Ioi.mp ht).le
    dsimp [inverseAffineSquare, f]
    rw [abs_of_nonneg ht₀, Real.rpow_neg (add_nonneg ht₀ (inv_nonneg.mpr hX.le)) (2 : ℝ),
      Real.rpow_ofNat, ← mul_inv, ← mul_pow]
    congr 2
    change 1 + X * t = X * (t + X⁻¹)
    field_simp [hX.ne']
    ring
  have hScaled : IntegrableOn (fun t => (X ^ 2)⁻¹ * f (t + d)) (Set.Ioi R) := hInt.const_mul _
  refine ⟨hScaled.congr_fun (fun t ht => (hEq t ht).symm) measurableSet_Ioi, ?_⟩
  calc
    _ = (X ^ 2)⁻¹ * (∫ t in Set.Ioi R, f (t + d)) := by
      rw [← integral_const_mul]
      exact setIntegral_congr_fun measurableSet_Ioi hEq
    _ = (X ^ 2)⁻¹ * (∫ t in Set.Ioi (R + d), f t) := by
      congr 1
      rw [← hShift]
      exact hAdd.setIntegral_preimage_emb hEmb f _
    _ = (X ^ 2)⁻¹ * (R + d)⁻¹ := by
      congr 1
      dsimp [f]
      rw [integral_Ioi_rpow_of_lt (by norm_num) hRd, show (-2 : ℝ) + 1 = -1 by norm_num,
        Real.rpow_neg_one]
      ring
    _ = _ := by
      dsimp [d]
      field_simp [hX.ne']
      ring
/-- Evaluates the matching left tail of the quadratic-decay kernel. -/
private theorem inverseAffineSquare_integral_Iic {X R : ℝ} (hX : 0 < X) (hR : 0 ≤ R) :
    IntegrableOn (inverseAffineSquare X) (Set.Iic (-R)) ∧
      (∫ t in Set.Iic (-R), inverseAffineSquare X t) = 1 / (X * (1 + X * R)) := by
  obtain ⟨hInt, hIntegral⟩ := inverseAffineSquare_integral_Ioi hX hR
  have hNeg : ∀ t, inverseAffineSquare X (-t) = inverseAffineSquare X t := by
    intro t
    simp [inverseAffineSquare]
  constructor
  · rw [integrableOn_Iic_iff_integrableOn_Iio]
    have h := ((Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (Homeomorph.neg ℝ).measurableEmbedding).2 hInt
    simpa only [Function.comp_def, hNeg, Set.neg_preimage, Set.neg_Ioi] using h
  · rw [← integral_comp_neg_Ioi R]
    simpa only [hNeg] using hIntegral

/-- Quadratic frequency decay controls the full real-axis integral and both tails. -/
theorem norm_integral_bounds_of_quadraticDecay {X B : ℝ} (hX : 0 < X) {F : ℝ → ℂ}
    (hF : Measurable F) (hDecay : ∀ t, ‖F t‖ ≤ B / (1 + X * |t|) ^ 2) :
    Integrable F ∧ (∫ t : ℝ, ‖F t‖) ≤ 2 * B / X ∧
      ∀ R : ℝ, 0 ≤ R → (∫ t in (Set.Icc (-R) R)ᶜ, ‖F t‖) ≤ 2 * B / (X * (1 + X * R)) := by
  obtain ⟨hIntL, hIntegralL⟩ := inverseAffineSquare_integral_Iic hX (le_refl (0 : ℝ))
  obtain ⟨hIntR, hIntegralR⟩ := inverseAffineSquare_integral_Ioi hX (le_refl (0 : ℝ))
  rw [neg_zero] at hIntL hIntegralL
  have hInt : Integrable (inverseAffineSquare X) := by
    rw [← integrableOn_univ, ← Set.Iic_union_Ioi (a := (0 : ℝ)), integrableOn_union]
    exact ⟨hIntL, hIntR⟩
  have hCmp (t : ℝ) : ‖F t‖ ≤ B * inverseAffineSquare X t := by
    simpa only [inverseAffineSquare, div_eq_mul_inv] using hDecay t
  have hIntF : Integrable F :=
    (hInt.const_mul B).mono' hF.aestronglyMeasurable (Filter.Eventually.of_forall hCmp)
  refine ⟨hIntF, ?_, fun R hR => ?_⟩
  · refine (integral_mono hIntF.norm (hInt.const_mul B) hCmp).trans_eq ?_
    have hSplit := setIntegral_union (Set.Iic_disjoint_Ioi (a := (0 : ℝ)) le_rfl)
      measurableSet_Ioi hIntL hIntR
    rw [Set.Iic_union_Ioi, Measure.restrict_univ, hIntegralL, hIntegralR] at hSplit
    rw [integral_const_mul, hSplit]
    ring
  · refine (setIntegral_mono_on hIntF.norm.integrableOn (hInt.const_mul B).integrableOn
      measurableSet_Icc.compl (fun t _ => hCmp t)).trans_eq ?_
    obtain ⟨hL, hLInt⟩ := inverseAffineSquare_integral_Iic hX hR
    obtain ⟨hR', hRInt⟩ := inverseAffineSquare_integral_Ioi hX hR
    have hComplement : (Set.Icc (-R) R)ᶜ = Set.Iio (-R) ∪ Set.Ioi R := by
      ext t
      simp only [Set.mem_compl_iff, Set.mem_Icc, Set.mem_union, Set.mem_Iio, Set.mem_Ioi,
        not_and_or, not_le]
    have hDisjoint : Disjoint (Set.Iio (-R)) (Set.Ioi R) := Set.disjoint_left.mpr fun _ htL htR =>
      (not_lt_of_ge ((neg_nonpos.mpr hR).trans hR)) ((Set.mem_Ioi.mp htR).trans (Set.mem_Iio.mp htL))
    rw [integral_const_mul, hComplement,
      setIntegral_union hDisjoint measurableSet_Ioi (hL.mono_set Set.Iio_subset_Iic_self) hR',
      ← integral_Iic_eq_integral_Iio, hLInt, hRInt]
    ring
/-- Pointwise quadratic decay implies integrability on the set and an integral bound of twice the amplitude over X. -/
theorem norm_setIntegral_le_of_quadraticDecay {X B : ℝ} (hX : 0 < X) (hB : 0 ≤ B)
    {F : ℝ → ℂ} {S : Set ℝ} (hS : MeasurableSet S) (hF : Measurable F)
    (hDecay : ∀ t ∈ S, ‖F t‖ ≤ B / (1 + X * |t|) ^ 2) :
    IntegrableOn F S ∧ (∫ t in S, ‖F t‖) ≤ 2 * B / X := by
  have hInd (t : ℝ) : ‖S.indicator F t‖ ≤ B / (1 + X * |t|) ^ 2 := by
    by_cases ht : t ∈ S
    · simpa only [Set.indicator_of_mem ht] using hDecay t ht
    · simp only [Set.indicator_of_notMem ht, norm_zero]
      positivity
  obtain ⟨hInt, hIntegral, _⟩ := norm_integral_bounds_of_quadraticDecay hX (hF.indicator hS) hInd
  simp_rw [norm_indicator_eq_indicator_norm, integral_indicator hS] at hIntegral
  exact ⟨(integrable_indicator_iff hS).mp hInt, hIntegral⟩

/-- The continuous von Mangoldt square has coefficient (N e^{-N/X}). -/
theorem majorArcContinuousCoefficient_dampedPositiveDensity_square (x : Scale) (N : ℕ) :
    majorArcContinuousCoefficient (fun β => (1 / laplaceZ x β) ^ 2) N =
      ((N : ℝ) * x.damping N : ℝ) := by
  let F (u : ℝ) : ℂ := dampedPositiveDensity x u
  have hX : 0 < x.X := by linarith [x.two_le]
  have hF : Integrable F := Complex.ofRealCLM.integrable_comp (integrable_dampedPositiveDensity x)
  have hInv (β : ℝ) : (𝓕⁻ F) β = 1 / laplaceZ x β := fourierInv_dampedPositiveDensity x β
  have hSquare : Integrable (fun β => (1 / laplaceZ x β) ^ 2) := by
    have hMeas : Measurable (fun β => 1 / laplaceZ x β) := by
      have hEq : (fun β => 1 / laplaceZ x β) = mangoldtReference x 1 := by
        funext β
        simp [mangoldtReference, gaussPrincipal]
      rw [hEq]
      exact (continuous_mangoldtReference x 1).measurable
    refine (norm_integral_bounds_of_quadraticDecay (B := 4 * x.X ^ 2)
      hX (hMeas.pow_const 2) (fun β => ?_)).1
    have hBound := norm_fourierInv_dampedPositiveDensity_le x β
    rw [hInv] at hBound
    calc
      _ = ‖1 / laplaceZ x β‖ ^ 2 := norm_pow _ _
      _ ≤ (2 * x.X / (1 + x.X * |β|)) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hBound 2
      _ = _ := by rw [div_pow, mul_pow]; norm_num
  have hConv (n : ℝ) :
      (∫ u : ℝ, F u * F (n - u)) = ((max n 0 * x.damping n : ℝ) : ℂ) := by
    simp only [F, ← Complex.ofReal_mul, integral_complex_ofReal]
    by_cases hn : 0 ≤ n
    · rw [max_eq_left hn, dampedPositiveDensity_convolution x hn]
    · rw [max_eq_right (le_of_not_ge hn), zero_mul]
      have hZero (u : ℝ) : dampedPositiveDensity x u * dampedPositiveDensity x (n - u) = 0 := by
        by_cases hu : 0 < u
        · have hnu : ¬ 0 < n - u := by linarith
          simp [dampedPositiveDensity, hnu]
        · simp [dampedPositiveDensity, hu]
      simp [hZero]
  have hCont : Continuous (fun n : ℝ => ∫ u : ℝ, F u * F (n - u)) := by
    simp_rw [hConv]
    unfold Scale.damping
    fun_prop
  have hProduct : Integrable (fun β => (𝓕⁻ F) β * (𝓕⁻ F) β) := by
    simpa only [hInv, pow_two] using hSquare
  have h := majorArcContinuousCoefficient_mul_fourierInv hF hF hProduct N hCont.continuousAt
  simpa only [hInv, ← pow_two, hConv, max_eq_left (Nat.cast_nonneg N)] using h

set_option maxHeartbeats 650000 in
/-- Separate the low-modulus reference replacement, the large-modulus tail,
the real-frequency tail, and the absolute singular-series tail. -/
theorem majorArcFiniteSum_approx_of_integralBounds (x : Scale) (N Q : ℕ)
    (hN : 1 ≤ N) (hQ : 1 ≤ Q) (hQ₀ : Q ≤ x.Q0) (ref : ℕ → ℝ → ℂ) (K : ℝ → ℂ)
    {small large tail total : ℝ} (hs₀ : 0 ≤ small) (hl₀ : 0 ≤ large)
    (href : ∀ q ∈ Icc 1 x.Q0, IntegrableOn (ref q) (Set.Icc (-x.majorRadius q) (x.majorRadius q)))
    (hK : Integrable K)
    (hSmall : ∀ q ∈ Icc 1 Q, (∫ β in Set.Icc (-x.majorRadius q) (x.majorRadius q),
      ‖ref q β - gaussPrincipal q ^ 2 * K β‖) ≤ small / (q : ℝ) ^ 2)
    (hLarge : ∀ q ∈ Ioc Q x.Q0, (∫ β in Set.Icc (-x.majorRadius q) (x.majorRadius q),
      ‖ref q β‖) ≤ large / (q : ℝ) ^ 2)
    (hTail : ∀ q ∈ Icc 1 Q, (∫ β in (Set.Icc (-x.majorRadius q) (x.majorRadius q))ᶜ, ‖K β‖) ≤ tail)
    (hTotal : (∫ β : ℝ, ‖K β‖) ≤ total) :
    ‖majorArcFiniteSum x ref N - (singularSeries N : ℂ) * majorArcContinuousCoefficient K N‖ ≤
      small * ((N.divisors.card : ℝ) * ramanujanGcdSumConstant) +
      large * ((N.divisors.card : ℝ) * ramanujanGcdSumConstant / Real.sqrt Q) +
      tail * (∑ q ∈ Icc 1 Q, |singularTerm N q|) +
      total * (∑' q : ℕ, if Q < q then |singularTerm N q| else 0) := by
  let L := majorArcContinuousCoefficient K N
  let U := Icc 1 Q
  let V := Ioc Q x.Q0
  let R (q : ℕ) := TauCeti.ramanujanSum q (N : ℤ)
  let F (q : ℕ) := R q * majorArcIntegral x q N (ref q)
  let G (q : ℕ) := (singularTerm N q : ℂ) * majorArcIntegral x q N K
  let J (q : ℕ) := (singularTerm N q : ℂ) * L
  let S := (singularSeries N : ℂ) * L
  have hU : U ⊆ Icc 1 x.Q0 := Finset.Icc_subset_Icc le_rfl hQ₀
  have hSplit : Icc 1 x.Q0 = U ∪ V := by
    ext q
    simp only [U, V, Finset.mem_union, Finset.mem_Icc, Finset.mem_Ioc]
    omega
  have hDisjoint : Disjoint U V := Finset.disjoint_left.mpr fun q hq hn =>
    (not_lt_of_ge (Finset.mem_Icc.mp hq).2) (Finset.mem_Ioc.mp hn).1
  have hsum : majorArcFiniteSum x ref N = (∑ q ∈ U, F q) + ∑ q ∈ V, F q := by
    unfold majorArcFiniteSum
    rw [hSplit, Finset.sum_union hDisjoint]
  have hRam (q : ℕ) : ‖R q‖ ≤ (N.gcd q : ℝ) := TauCeti.norm_ramanujanSum_le q (N : ℤ)
  have hSmallNorm (q : ℕ) (hq : q ∈ U) :
      ‖F q - G q‖ ≤ small * ((N.gcd q : ℝ) / (q : ℝ) ^ 2) := by
    have hEq : G q = R q * majorArcIntegral x q N (fun β => gaussPrincipal q ^ 2 * K β) := by
      dsimp only [G, R]
      rw [majorArcIntegral_const_mul, ← mul_assoc, ramanujanSum_mul_gaussPrincipal_sq]
    have hDiff : ‖majorArcIntegral x q N (ref q) -
        majorArcIntegral x q N (fun β => gaussPrincipal q ^ 2 * K β)‖ ≤ small / (q : ℝ) ^ 2 :=
      (norm_majorArcIntegral_sub_le x q N _ _ (href q (hU hq))
        ((hK.const_mul _).integrableOn)).trans (hSmall q hq)
    rw [hEq, show F q = R q * majorArcIntegral x q N (ref q) from rfl, ← mul_sub, norm_mul]
    exact (mul_le_mul (hRam q) hDiff (norm_nonneg _) (Nat.cast_nonneg _)).trans_eq (by ring)
  have hLargeNorm (q : ℕ) (hq : q ∈ V) :
      ‖F q‖ ≤ large * ((N.gcd q : ℝ) / (q : ℝ) ^ 2) := by
    have hI : ‖majorArcIntegral x q N (ref q)‖ ≤ large / (q : ℝ) ^ 2 :=
      (norm_integral_mul_majorArcPhase_le N (ref q) _).trans (hLarge q hq)
    rw [show F q = R q * majorArcIntegral x q N (ref q) from rfl, norm_mul]
    exact (mul_le_mul (hRam q) hI (norm_nonneg _) (Nat.cast_nonneg _)).trans_eq (by ring)
  have hSmallBudget :
      ‖(∑ q ∈ U, F q) - ∑ q ∈ U, G q‖ ≤ small * ((N.divisors.card : ℝ) * ramanujanGcdSumConstant) := by
    rw [← Finset.sum_sub_distrib]
    refine (norm_sum_le _ _).trans ?_
    calc
      _ ≤ ∑ q ∈ U, small * ((N.gcd q : ℝ) / (q : ℝ) ^ 2) := Finset.sum_le_sum hSmallNorm
      _ = small * ∑ q ∈ U, (N.gcd q : ℝ) / (q : ℝ) ^ 2 := (Finset.mul_sum _ _ _).symm
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ hs₀
        simpa using sum_gcd_div_sq_le N hN U (Q := 1) le_rfl
          (fun q hq => by exact_mod_cast (Finset.mem_Icc.mp hq).1)
  have hLargeBudget :
      ‖∑ q ∈ V, F q‖ ≤ large * ((N.divisors.card : ℝ) * ramanujanGcdSumConstant / Real.sqrt Q) := by
    refine (norm_sum_le _ _).trans ?_
    calc
      _ ≤ ∑ q ∈ V, large * ((N.gcd q : ℝ) / (q : ℝ) ^ 2) := Finset.sum_le_sum hLargeNorm
      _ = large * ∑ q ∈ V, (N.gcd q : ℝ) / (q : ℝ) ^ 2 := (Finset.mul_sum _ _ _).symm
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (sum_gcd_div_sq_le N hN V (by exact_mod_cast hQ)
          (fun q hq => by exact_mod_cast (Finset.mem_Ioc.mp hq).1.le)) hl₀
  have hBetaBudget :
      ‖(∑ q ∈ U, G q) - ∑ q ∈ U, J q‖ ≤ tail * (∑ q ∈ U, |singularTerm N q|) := by
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun q hq => ?_)
    dsimp only [G, J, L]
    rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_eq_abs, mul_comm tail]
    exact mul_le_mul_of_nonneg_left
      ((norm_majorArcIntegral_sub_full_le x q N K hK).trans (hTail q hq)) (abs_nonneg _)
  have hSeriesBudget :
      ‖(∑ q ∈ U, J q) - S‖ ≤ total * (∑' q : ℕ, if Q < q then |singularTerm N q| else 0) := by
    have hS : (∑ q ∈ U, J q) - S =
        (((∑ q ∈ U, singularTerm N q) - singularSeries N : ℝ) : ℂ) * L := by
      dsimp only [J, S]
      push_cast
      rw [sub_mul, Finset.sum_mul]
    have hL : ‖L‖ ≤ total := (norm_integral_mul_majorArcPhase_le N K volume).trans hTotal
    have hTail₀ : 0 ≤ ∑' q : ℕ, if Q < q then |singularTerm N q| else 0 :=
      tsum_nonneg fun q => by split_ifs <;> positivity
    rw [hS, norm_mul, Complex.norm_real, Real.norm_eq_abs, mul_comm total]
    exact mul_le_mul (binarySingularSeries_partial_sub_le_tail N Q hN) hL (norm_nonneg _) hTail₀
  rw [hsum]
  change ‖((∑ q ∈ U, F q) + ∑ q ∈ V, F q) - S‖ ≤ _
  let a := ∑ q ∈ U, F q
  let b := ∑ q ∈ V, F q
  let c := ∑ q ∈ U, G q
  let d := ∑ q ∈ U, J q
  change ‖a + b - S‖ ≤ _
  have hEq : a + b - S = ((a - c + b) + (c - d)) + (d - S) := by abel
  rw [hEq]
  refine (norm_add_le _ _).trans (add_le_add ?_ hSeriesBudget)
  refine (norm_add_le _ _).trans (add_le_add ?_ hBetaBudget)
  exact (norm_add_le _ _).trans (add_le_add hSmallBudget hLargeBudget)
/-- The product of two arc references has quadratic decay in the denominator and scaled frequency. -/
private theorem ArcSignal.HasArcBounds.majorReference_product_le {f g : ArcSignal}
    (hf : f.HasArcBounds) (hg : g.HasArcBounds) (η : ℝ) (hη : 0 < η) :
    ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 x.Q0, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖f.reference x q β * g.reference x q β‖ ≤
          C * x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
  obtain ⟨C, Y, hC, hY, hF⟩ := hf (η / 2) (half_pos hη)
  obtain ⟨D, Z, hD, _, hG⟩ := hg (η / 2) (half_pos hη)
  refine ⟨C * D, max Y Z, mul_pos hC hD, hY.trans (le_max_left _ _), fun x hx q hq β hβ => ?_⟩
  have hX : 0 < x.X := by linarith [x.two_le]
  have hq₁ := (Finset.mem_Icc.mp hq).1
  have hqD := (Finset.mem_Icc.mp hq).2.trans x.Q0_le_D
  have hqX : (q : ℝ) ≤ 2 * x.X := (Nat.cast_le.mpr hqD).trans
    (x.D_le_sqrt.trans (x.sqrt_le_X.trans (by linarith)))
  have hβ₁ : |β| ≤ 1 := (abs_le.mpr hβ).trans
    ((x.majorRadius_le_dirichletRadius hq₁).trans (x.dirichletRadius_le_one hq₁))
  have hF' := (hF x ((le_max_left _ _).trans hx)).reference_le hq₁ hqX hβ₁
  have hG' := (hG x ((le_max_right _ _).trans hx)).reference_le hq₁ hqX hβ₁
  rw [norm_mul]
  refine (mul_le_mul hF' hG' (norm_nonneg _) ((norm_nonneg _).trans hF')).trans_eq ?_
  rw [div_mul_div_comm, ← pow_two ((q : ℝ) * (1 + x.X * |β|)), mul_pow,
    show 2 + η = (1 + η / 2) + (1 + η / 2) by ring,
    Real.rpow_add hX (1 + η / 2) (1 + η / 2)]
  ring
/-- A finite sum of reference terms with a common decay profile retains that profile. -/
private theorem majorReference_finsetSum_le {ι : Type*} (I : Finset ι)
    (F : ι → Scale → ℕ → ℝ → ℂ) (η : ℝ)
    (hF : ∀ i ∈ I, ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 x.Q0, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖F i x q β‖ ≤ C * x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2)) :
    ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 x.Q0, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖∑ i ∈ I, F i x q β‖ ≤ C * x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
  classical
  induction I using Finset.induction_on with
  | empty =>
      refine ⟨1, 2, by norm_num, le_rfl, fun x _ q _ β _ => ?_⟩
      rw [Finset.sum_empty, norm_zero]
      positivity
  | insert i I hi ih =>
      obtain ⟨C, Y, hC, hY, hBound⟩ := hF i (Finset.mem_insert_self _ _)
      obtain ⟨D, Z, hD, _, hSum⟩ := ih (fun j hj => hF j (Finset.mem_insert_of_mem hj))
      refine ⟨C + D, max Y Z, add_pos hC hD, hY.trans (le_max_left _ _), fun x hx q hq β hβ => ?_⟩
      rw [Finset.sum_insert hi]
      exact (norm_add_le _ _).trans ((add_le_add
        (hBound x ((le_max_left _ _).trans hx) q hq β hβ)
        (hSum x ((le_max_right _ _).trans hx) q hq β hβ)).trans_eq (by rw [← add_div, ← add_mul]))

/-- The pointwise reference estimate for the signals gives quadratic decay of the
actual mixed reference, including all the selected compensation products. -/
theorem CubeRootComparison.localMajorReference_decay {ι κ : Type*} (m : CubeRootComparison ι κ)
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hCross : ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (η : ℝ) (hη : 0 < η) :
    ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 x.Q0, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖m.localMajorReference x q β‖ ≤ C * x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2) := by
  obtain ⟨C, Y, hC, hY, hFF⟩ := hF.majorReference_product_le hF η hη
  obtain ⟨D, Z, hD, _, hTT⟩ := hT.majorReference_product_le hT η hη
  obtain ⟨B, W, hB, _, hSum⟩ := majorReference_finsetSum_le m.crossIndices
    (fun k x q β => (m.crossFactors k).1.reference x q β * (m.crossFactors k).2.reference x q β)
    η (fun k hk => (hCross k hk).1.majorReference_product_le (hCross k hk).2 η hη)
  refine ⟨C + D + 2 * B, max Y (max Z W), by positivity, hY.trans (le_max_left _ _), ?_⟩
  intro x hx q hq β hβ
  have hY' := (le_max_left Y (max Z W)).trans hx
  have hZ' := (le_max_left Z W).trans ((le_max_right Y (max Z W)).trans hx)
  have hW' := (le_max_right Z W).trans ((le_max_right Y (max Z W)).trans hx)
  let L := x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2)
  have hF' : ‖mangoldtReference x q β ^ 2‖ ≤ C * L := by
    simpa only [pow_two, mangoldtSignal, L, mul_div_assoc] using hFF x hY' q hq β hβ
  have hT' : ‖m.comparisonSignal.reference x q β ^ 2‖ ≤ D * L := by
    simpa only [pow_two, L, mul_div_assoc] using hTT x hZ' q hq β hβ
  have hS' : ‖m.localCrossReference x q β‖ ≤ B * L := by
    simpa only [localCrossReference, L, mul_div_assoc] using hSum x hW' q hq β hβ
  have h2 : ‖(2 : ℂ) * m.localCrossReference x q β‖ ≤ 2 * (B * L) := by
    rw [norm_mul, Complex.norm_ofNat]
    exact mul_le_mul_of_nonneg_left hS' (by norm_num)
  unfold localMajorReference
  refine (norm_sub_le _ _).trans ((add_le_add (le_refl _) (norm_add_le _ _)).trans ?_)
  refine (add_le_add hF' (add_le_add hT' h2)).trans_eq ?_
  simp only [L, mul_div_assoc]
  ring

set_option maxHeartbeats 850000 in
/-- Pointwise decay of the references and small-modulus replacement gives a
uniform power saving in the main coefficient on the dyadic interval. -/
theorem majorArcFiniteSum_approx_of_decay {κ ρ : ℝ} (hκ : 0 < κ) (hκ₁ : κ < 1 / 3) (hρ : 0 < ρ)
    (ref : Scale → ℕ → ℝ → ℂ) (K : Scale → ℝ → ℂ)
    (href : ∀ x q, Measurable (ref x q)) (hK : ∀ x, Measurable (K x))
    (hBounds : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ 16 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      (∀ β : ℝ, ‖K x β‖ ≤ C * x.X ^ (2 + η) / (1 + x.X * |β|) ^ 2) ∧
      (∀ q ∈ Icc 1 x.Q0, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖ref x q β‖ ≤ C * x.X ^ (2 + η) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2)) ∧
      (∀ q ∈ Icc 1 ⌊x.X ^ κ⌋₊, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖ref x q β - gaussPrincipal q ^ 2 * K x β‖ ≤
          C * x.X ^ (2 - ρ) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2))) :
    ∃ A σ Y : ℝ, 0 < A ∧ 0 < σ ∧ 16 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      (∀ q ∈ Icc 1 x.Q0, IntegrableOn (ref x q) (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
        ‖majorArcFiniteSum x (ref x) N - (singularSeries N : ℂ) * majorArcContinuousCoefficient (K x) N‖ ≤
          A * x.X ^ (1 - σ) := by
  let d := min ρ (min (κ / 2) (1 / 3 - κ))
  let η := d / 4
  let σ := d / 2
  have hd : 0 < d := lt_min hρ (lt_min (by linarith) (by linarith))
  have hdρ : d ≤ ρ := min_le_left _ _
  have hdκ : d ≤ κ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hdQ : d ≤ 1 / 3 - κ := (min_le_right _ _).trans (min_le_right _ _)
  have hη : 0 < η := by dsimp [η]; positivity
  have hη₁ : η < 1 / 2 := by dsimp [η]; linarith
  obtain ⟨C, Y, hC, hY, hBound⟩ := hBounds η hη
  obtain ⟨D, hD, hDiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  obtain ⟨B, hB, hAbs⟩ := absoluteSingularSeries_sum_le η hη hη₁
  obtain ⟨T, hT, hSeries⟩ := binarySingularSeries_tail η hη hη₁
  let G := ramanujanGcdSumConstant
  let E := (2 : ℝ) ^ η
  have hG : 0 ≤ G := ramanujanGcdSumConstant_nonneg
  refine ⟨2 * C * E * (3 * D * G + 2 * B + 2 * T), σ, Y, by positivity, by dsimp [σ]; positivity, hY, ?_⟩
  intro x hx
  let Q := ⌊x.X ^ κ⌋₊
  let S (q : ℕ) := Set.Icc (-x.majorRadius q) (x.majorRadius q)
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hQ : 1 ≤ Q := Nat.le_floor (by simpa using Real.one_le_rpow hX₁ hκ.le)
  have hQ₁ : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hQ₀ : Q ≤ x.Q0 := Nat.floor_mono (Real.rpow_le_rpow_of_exponent_le hX₁ hκ₁.le)
  have hQcast : (Q : ℝ) ≤ x.X ^ κ := Nat.floor_le (by positivity)
  obtain ⟨hDecay, hLocal, hSmall⟩ := hBound x hx
  obtain ⟨hKint, hKtotal, hKtail⟩ := norm_integral_bounds_of_quadraticDecay hX (hK x) hDecay
  have hScale (a : ℝ) (q : ℕ) :
      2 * (C * x.X ^ a / (q : ℝ) ^ 2) / x.X = (2 * C * x.X ^ (a - 1)) / (q : ℝ) ^ 2 := by
    rw [Real.rpow_sub hX, Real.rpow_one]
    ring
  have hLocalBudget (q : ℕ) (hq : q ∈ Icc 1 x.Q0) :
      IntegrableOn (ref x q) (S q) ∧
        (∫ β in S q, ‖ref x q β‖) ≤ 2 * C * x.X ^ (1 + η) / (q : ℝ) ^ 2 := by
    have h := norm_setIntegral_le_of_quadraticDecay hX
      (B := C * x.X ^ (2 + η) / (q : ℝ) ^ 2) (by positivity) measurableSet_Icc (href x q)
      (fun β hβ => by simpa only [div_div] using hLocal q hq β hβ)
    rwa [hScale, show 2 + η - 1 = 1 + η by ring] at h
  have hSmallBudget (q : ℕ) (hq : q ∈ Icc 1 Q) :
      (∫ β in S q, ‖ref x q β - gaussPrincipal q ^ 2 * K x β‖) ≤
        2 * C * x.X ^ (1 - ρ) / (q : ℝ) ^ 2 := by
    have h := (norm_setIntegral_le_of_quadraticDecay hX
      (B := C * x.X ^ (2 - ρ) / (q : ℝ) ^ 2) (by positivity) measurableSet_Icc
      (F := fun β => ref x q β - gaussPrincipal q ^ 2 * K x β)
      ((href x q).sub (measurable_const.mul (hK x)))
      (fun β hβ => by simpa only [div_div] using hSmall q hq β hβ)).2
    rwa [hScale, show 2 - ρ - 1 = 1 - ρ by ring] at h
  have hScaleTotal : 2 * (C * x.X ^ (2 + η)) / x.X = 2 * C * x.X ^ (1 + η) := by
    have h := hScale (2 + η) 1
    rwa [Nat.cast_one, one_pow, div_one, div_one, show 2 + η - 1 = 1 + η by ring] at h
  have hTotal : (∫ β : ℝ, ‖K x β‖) ≤ 2 * C * x.X ^ (1 + η) := by
    exact hKtotal.trans_eq hScaleTotal
  have hTail (q : ℕ) (hq : q ∈ Icc 1 Q) :
      (∫ β in (S q)ᶜ, ‖K x β‖) ≤ 4 * C * x.X ^ (1 + η + κ - 1 / 3) := by
    have hq₀ : 0 < (q : ℝ) := Nat.cast_pos.mpr (Finset.mem_Icc.mp hq).1
    have hqX : (q : ℝ) ≤ x.X ^ κ := (Nat.cast_le.mpr (Finset.mem_Icc.mp hq).2).trans hQcast
    have hQ' : 0 < (x.Q0 : ℝ) := Nat.cast_pos.mpr x.Q0_pos
    have hRad : x.X * x.majorRadius q = (x.Q0 : ℝ) / (q : ℝ) := by
      unfold Scale.majorRadius
      field_simp
    have hInv : (1 + x.X * x.majorRadius q)⁻¹ ≤ 2 * x.X ^ (κ - 1 / 3) := calc
      _ ≤ ((x.Q0 : ℝ) / (q : ℝ))⁻¹ := inv_anti₀ (div_pos hQ' hq₀) (by rw [hRad]; linarith)
      _ = (q : ℝ) / (x.Q0 : ℝ) := inv_div _ _
      _ ≤ x.X ^ κ / (x.Q0 : ℝ) := div_le_div_of_nonneg_right hqX hQ'.le
      _ = (2 * x.X ^ κ) / (2 * (x.Q0 : ℝ)) := by field_simp
      _ ≤ (2 * x.X ^ κ) / x.X ^ (1 / 3 : ℝ) :=
        div_le_div_of_nonneg_left (by positivity) (by positivity) x.cubeRoot_le_two_mul_Q0
      _ = _ := by rw [Real.rpow_sub hX]; ring
    calc
      _ ≤ 2 * (C * x.X ^ (2 + η)) / (x.X * (1 + x.X * x.majorRadius q)) :=
        hKtail _ (by unfold Scale.majorRadius; positivity)
      _ = (2 * C * x.X ^ (1 + η)) * (1 + x.X * x.majorRadius q)⁻¹ := by
        rw [← hScaleTotal, div_eq_mul_inv, mul_inv_rev]
        ring
      _ ≤ (2 * C * x.X ^ (1 + η)) * (2 * x.X ^ (κ - 1 / 3)) :=
        mul_le_mul_of_nonneg_left hInv (by positivity)
      _ = _ := by
        rw [show 1 + η + κ - 1 / 3 = (1 + η) + (κ - 1 / 3) by ring,
          Real.rpow_add hX (1 + η) (κ - 1 / 3)]
        ring
  have hLocalInt : ∀ q ∈ Icc 1 x.Q0, IntegrableOn (ref x q) (S q) :=
    fun q hq => (hLocalBudget q hq).1
  refine ⟨hLocalInt, fun N hNlo hNhi => ?_⟩
  have hNreal : 1 ≤ (N : ℝ) := hX₁.trans hNlo.le
  have hN : 1 ≤ N := by exact_mod_cast hNreal
  have hNη : (N : ℝ) ^ η ≤ E * x.X ^ η := by
    dsimp [E]
    rw [← Real.mul_rpow (by norm_num) hX.le]
    exact Real.rpow_le_rpow (Nat.cast_nonneg _) hNhi hη.le
  have hBoundG : (N.divisors.card : ℝ) * G ≤ D * E * G * x.X ^ η := by
    refine (mul_le_mul_of_nonneg_right ((hDiv N).trans (mul_le_mul_of_nonneg_left hNη hD.le)) hG).trans_eq ?_
    ring
  have hBoundAbs : (∑ q ∈ Icc 1 Q, |singularTerm N q|) ≤ B * E * x.X ^ η :=
    (hAbs N Q hN).trans ((mul_le_mul_of_nonneg_left hNη hB.le).trans_eq (by ring))
  have hSqrt : x.X ^ (κ / 2) ≤ 2 * Real.sqrt Q := by
    have hFloor := Nat.lt_floor_add_one (x.X ^ κ)
    have hQlo : x.X ^ κ ≤ 2 * (Q : ℝ) := by change x.X ^ κ < (Q : ℝ) + 1 at hFloor; linarith
    have hs : Real.sqrt (2 : ℝ) ≤ 2 := by nlinarith [Real.sq_sqrt (by norm_num : 0 ≤ (2 : ℝ))]
    rw [show κ / 2 = κ * (1 / 2) by ring, Real.rpow_mul hX.le, ← Real.sqrt_eq_rpow]
    calc
      _ ≤ Real.sqrt (2 * (Q : ℝ)) := Real.sqrt_le_sqrt hQlo
      _ = Real.sqrt 2 * Real.sqrt Q := Real.sqrt_mul (by norm_num) _
      _ ≤ _ := mul_le_mul_of_nonneg_right hs (Real.sqrt_nonneg _)
  have hSqrt₀ : 0 < Real.sqrt (Q : ℝ) := Real.sqrt_pos.mpr (zero_lt_one.trans_le hQ₁)
  have hDivSqrt {a r : ℝ} (ha : 0 ≤ a) :
      (a * x.X ^ r) / Real.sqrt Q ≤ 2 * a * x.X ^ (r - κ / 2) := calc
    _ = (2 * (a * x.X ^ r)) / (2 * Real.sqrt Q) := by field_simp
    _ ≤ (2 * (a * x.X ^ r)) / x.X ^ (κ / 2) := div_le_div_of_nonneg_left (by positivity) (by positivity) hSqrt
    _ = _ := by rw [Real.rpow_sub hX]; ring
  have hBoundGtail : (N.divisors.card : ℝ) * G / Real.sqrt Q ≤ 2 * D * E * G * x.X ^ (η - κ / 2) :=
    (div_le_div_of_nonneg_right hBoundG hSqrt₀.le).trans
      ((hDivSqrt (a := D * E * G) (by positivity)).trans_eq (by ring))
  have hBoundSeries : (∑' q : ℕ, if Q < q then |singularTerm N q| else 0) ≤
      2 * T * E * x.X ^ (η - κ / 2) := by
    have hQpow : Real.sqrt (Q : ℝ) ≤ (Q : ℝ) ^ (1 - η) := by
      rw [Real.sqrt_eq_rpow]
      exact Real.rpow_le_rpow_of_exponent_le hQ₁ (by linarith)
    calc
      _ ≤ T * (N : ℝ) ^ η / (Q : ℝ) ^ (1 - η) := hSeries N Q hN hQ
      _ ≤ T * (E * x.X ^ η) / Real.sqrt Q := div_le_div₀ (by positivity)
        (mul_le_mul_of_nonneg_left hNη hT.le) hSqrt₀ hQpow
      _ = (T * E * x.X ^ η) / Real.sqrt Q := by rw [mul_assoc]
      _ ≤ _ := (hDivSqrt (a := T * E) (by positivity)).trans_eq (by ring)
  have hProduct {a b r s : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hExp : r + s ≤ 1 - σ) :
      (a * x.X ^ r) * (b * x.X ^ s) ≤ (a * b) * x.X ^ (1 - σ) := by
    calc
      _ = (a * b) * x.X ^ (r + s) := by rw [Real.rpow_add hX]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ hExp) (mul_nonneg ha hb)
  have hSavingSmall : 1 - ρ + η ≤ 1 - σ := by dsimp [η, σ]; linarith
  have hSavingLarge : 1 + η + (η - κ / 2) ≤ 1 - σ := by dsimp [η, σ]; linarith
  have hSavingBeta : 1 + η + κ - 1 / 3 + η ≤ 1 - σ := by dsimp [η, σ]; linarith
  have hApprox := majorArcFiniteSum_approx_of_integralBounds x N Q hN hQ hQ₀ (ref x) (K x)
    (by positivity) (by positivity) hLocalInt hKint hSmallBudget
    (fun q hq => (hLocalBudget q (Finset.mem_Icc.mpr ⟨hQ.trans (Finset.mem_Ioc.mp hq).1.le,
      (Finset.mem_Ioc.mp hq).2⟩)).2) hTail hTotal
  refine hApprox.trans ?_
  calc
    _ ≤ (2 * C * x.X ^ (1 - ρ)) * (D * E * G * x.X ^ η) +
        (2 * C * x.X ^ (1 + η)) * (2 * D * E * G * x.X ^ (η - κ / 2)) +
        (4 * C * x.X ^ (1 + η + κ - 1 / 3)) * (B * E * x.X ^ η) +
        (2 * C * x.X ^ (1 + η)) * (2 * T * E * x.X ^ (η - κ / 2)) := by
      exact add_le_add (add_le_add (add_le_add
        (mul_le_mul_of_nonneg_left hBoundG (by positivity))
        (mul_le_mul_of_nonneg_left hBoundGtail (by positivity)))
        (mul_le_mul_of_nonneg_left hBoundAbs (by positivity)))
        (mul_le_mul_of_nonneg_left hBoundSeries (by positivity))
    _ ≤ (2 * C * (D * E * G)) * x.X ^ (1 - σ) +
        (2 * C * (2 * D * E * G)) * x.X ^ (1 - σ) +
        (4 * C * (B * E)) * x.X ^ (1 - σ) +
        (2 * C * (2 * T * E)) * x.X ^ (1 - σ) :=
      add_le_add (add_le_add (add_le_add
        (hProduct (by positivity) (by positivity) hSavingSmall)
        (hProduct (by positivity) (by positivity) hSavingLarge))
        (hProduct (by positivity) (by positivity) hSavingBeta))
        (hProduct (by positivity) (by positivity) hSavingLarge)
    _ = _ := by ring

/-- Replace the main-arc coefficient of the same signed comparison by its
real-axis coefficient, with an arbitrarily small error relative to the scale. -/
theorem CubeRootComparison.majorArcFiniteSum_approx_of_decay {ι j : Type*} (m : CubeRootComparison ι j)
    {κ ρ : ℝ} (hκ : 0 < κ) (hκ₁ : κ < 1 / 3) (hρ : 0 < ρ) (K : Scale → ℝ → ℂ)
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hCross : ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hK : ∀ x, Measurable (K x))
    (hDecay : ∀ η : ℝ, 0 < η → ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ β : ℝ, ‖K x β‖ ≤ C * x.X ^ (2 + η) / (1 + x.X * |β|) ^ 2)
    (hSmall : ∃ C Y : ℝ, 0 < C ∧ ∀ x : Scale, Y ≤ x.X →
      ∀ q ∈ Icc 1 ⌊x.X ^ κ⌋₊, ∀ β ∈ Set.Icc (-x.majorRadius q) (x.majorRadius q),
        ‖m.localMajorReference x q β - gaussPrincipal q ^ 2 * K x β‖ ≤
          C * x.X ^ (2 - ρ) / ((q : ℝ) ^ 2 * (1 + x.X * |β|) ^ 2))
    (ε : ℝ) (hε : 0 < ε) :
    ∃ Y : ℝ, 16 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X →
      (∀ q ∈ Icc 1 x.Q0, IntegrableOn (m.localMajorReference x q) (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
        ‖majorArcFiniteSum x (m.localMajorReference x) N -
          (singularSeries N : ℂ) * majorArcContinuousCoefficient (K x) N‖ ≤ ε * x.X := by
  obtain ⟨A, σ, Y, hA, hσ, hY, hApprox⟩ := LeanGoldbach.majorArcFiniteSum_approx_of_decay
    hκ hκ₁ hρ m.localMajorReference K m.measurable_localMajorReference hK (by
      intro η hη
      obtain ⟨D, V, hD, hBoundK⟩ := hDecay η hη
      obtain ⟨B, W, hB, _, hBoundLocal⟩ := m.localMajorReference_decay hF hT hCross η hη
      obtain ⟨C, Z, hC, hBoundSmall⟩ := hSmall
      have hD' : D ≤ D + B + C := by linarith
      have hB' : B ≤ D + B + C := by linarith
      have hC' : C ≤ D + B + C := by linarith
      refine ⟨D + B + C, max 16 (max V (max W Z)), by positivity, le_max_left _ _, ?_⟩
      intro x hx
      have hX : 0 ≤ x.X := by linarith [x.two_le]
      simp only [max_le_iff] at hx
      refine ⟨fun β => (hBoundK x hx.2.1 β).trans ?_,
        fun q hq β hβ => (hBoundLocal x hx.2.2.1 q hq β hβ).trans ?_,
        fun q hq β hβ => (hBoundSmall x hx.2.2.2 q hq β hβ).trans ?_⟩
      · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hD' (by positivity)) (by positivity)
      · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hB' (by positivity)) (by positivity)
      · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hC' (by positivity)) (by positivity))
  have hSmallPower : ∀ᶠ X : ℝ in Filter.atTop, A * X ^ (-σ) < ε :=
    ((tendsto_rpow_neg_atTop hσ).const_mul A).eventually_lt_const (by simpa using hε)
  obtain ⟨Z, hPower⟩ := Filter.eventually_atTop.mp hSmallPower
  refine ⟨max Y Z, hY.trans (le_max_left _ _), fun x hx => ?_⟩
  obtain ⟨hInt, hN⟩ := hApprox x ((le_max_left _ _).trans hx)
  refine ⟨hInt, fun N hlo hhi => (hN N hlo hhi).trans ?_⟩
  have hX : 0 < x.X := by linarith [x.two_le]
  calc
    _ = (A * x.X ^ (-σ)) * x.X := by rw [sub_eq_add_neg, Real.rpow_add hX, Real.rpow_one]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (hPower x.X ((le_max_right _ _).trans hx)).le hX.le
/-- A coefficient approximation transfers the retained main-term lower bound to the real part of the finite major-arc sum. -/
theorem majorArcFiniteSum_re_lower_of_approx {x : Scale} {N : ℕ} {ref : ℕ → ℝ → ℂ} {L : ℂ}
    {retained error : ℝ} (hSeries : 0 ≤ singularSeries N)
    (hApprox : ‖majorArcFiniteSum x ref N - (singularSeries N : ℂ) * L‖ ≤ error)
    (hMain : retained * ((N : ℝ) * x.damping N) ≤ L.re) :
    retained * ((N : ℝ) * x.damping N * singularSeries N) - error ≤ (majorArcFiniteSum x ref N).re := by
  have hErr := (Complex.abs_re_le_norm (majorArcFiniteSum x ref N - (singularSeries N : ℂ) * L)).trans hApprox
  have hLower := (abs_le.mp hErr).1
  simp only [Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] at hLower
  nlinarith only [hLower, mul_le_mul_of_nonneg_left hMain hSeries]

/-- The finite coefficient formula to use when the arithmetic and real tails
are estimated before returning to the circle. -/
theorem coefficient_piecewiseReference_eq_majorArcFiniteSum (x : Scale) (hX : 16 ≤ x.X)
    (ref : ℕ → ℝ → ℂ) (href : ∀ q, Measurable (ref q))
    (hint : ∀ q ∈ Icc 1 x.Q0, IntegrableOn (ref q) (Set.Icc (-x.majorRadius q) (x.majorRadius q)))
    (N : ℕ) :
    coefficient (piecewiseReference x.Q0 x.majorRadius ref) N = majorArcFiniteSum x ref N := by
  exact coefficient_piecewiseReference x.Q0 x.majorRadius ref
    (fun _ hq => x.majorRadius_lt_half hX (Finset.mem_Icc.mp hq).1) href hint N

end LeanGoldbach
