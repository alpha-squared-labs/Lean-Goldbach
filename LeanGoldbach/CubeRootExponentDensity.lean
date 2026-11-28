/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMajorReplacement
import LeanGoldbach.CubeRootArcWeights
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-! Continuous tuple densities in the exponent coordinates of (DLV-E58). -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal ContDiff

namespace LeanGoldbach
/-- A nonnegative product integrand over a finite product of measures integrates to the product of its integrals. -/
private theorem lintegral_finPi_prod {k : ℕ} (μ : Fin k → Measure ℝ) [∀ i, SigmaFinite (μ i)]
    (f : Fin k → ℝ → ℝ≥0∞) (hf : ∀ i, Measurable (f i)) :
    (∫⁻ t : Fin k → ℝ, ∏ i, f i (t i) ∂Measure.pi μ) = ∏ i, ∫⁻ s, f i s ∂μ i := by
  induction k with
  | zero =>
    have h : (Finset.univ : Finset (Fin 0)) = ∅ := Finset.univ_eq_empty_iff.mpr inferInstance
    simp only [h, Finset.prod_empty, lintegral_const, one_mul, Measure.pi_univ]
  | succ k ih =>
    let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (k + 1) => ℝ) 0
    let μ' (i : Fin k) := μ ((0 : Fin (k + 1)).succAbove i)
    let f' (i : Fin k) := f ((0 : Fin (k + 1)).succAbove i)
    have h := ((measurePreserving_piFinSuccAbove μ 0).symm e).lintegral_comp_emb e.symm.measurableEmbedding
      (fun t : Fin (k + 1) → ℝ => ∏ i, f i (t i))
    rw [← h, (0 : Fin (k + 1)).prod_univ_succAbove]
    have hProd (z : ℝ × (Fin k → ℝ)) : (∏ i, f i (e.symm z i)) = f 0 z.1 * ∏ i, f' i (z.2 i) := by
      rw [(0 : Fin (k + 1)).prod_univ_succAbove]
      rcases z with ⟨a, t⟩
      simp [e, f', MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    simp_rw [hProd]
    have hMeas : Measurable (fun t : Fin k → ℝ => ∏ i, f' i (t i)) :=
      Finset.measurable_fun_prod _ (fun i _ => (hf ((0 : Fin (k + 1)).succAbove i)).comp (measurable_pi_apply i))
    change (∫⁻ z : ℝ × (Fin k → ℝ), f 0 z.1 * (∏ i, f' i (z.2 i)) ∂(μ 0).prod (Measure.pi μ')) = _
    rw [lintegral_prod_mul (hf 0).aemeasurable hMeas.aemeasurable]
    rw [ih μ' f' (fun i => hf ((0 : Fin (k + 1)).succAbove i))]
/-- The product of coordinate measures with densities has density equal to the product of those densities. -/
private theorem pi_withDensity_eq {k : ℕ} (ρ : Fin k → ℝ → ℝ≥0∞)
    (hρ : ∀ i, Measurable (ρ i)) (hρFinite : ∀ i t, ρ i t ≠ ⊤) :
    Measure.pi (fun i => (volume : Measure ℝ).withDensity (ρ i)) =
      (volume : Measure (Fin k → ℝ)).withDensity (fun t => ∏ i, ρ i (t i)) := by
  let hSigma (i : Fin k) := (inferInstance : SigmaFinite (volume : Measure ℝ)).withDensity_of_ne_top' (hρFinite i)
  apply Measure.pi_eq
  intro S hS
  rw [withDensity_apply _ (MeasurableSet.univ_pi hS)]
  simp_rw [withDensity_apply _ (hS _)]
  rw [← lintegral_indicator (MeasurableSet.univ_pi hS)]
  have hProd (t : Fin k → ℝ) :
      (Set.univ.pi S).indicator (fun t => ∏ i, ρ i (t i)) t = ∏ i, (S i).indicator (ρ i) (t i) := by
    classical
    by_cases ht : t ∈ Set.univ.pi S
    · rw [Set.indicator_of_mem ht]
      exact Finset.prod_congr rfl fun i _ => (Set.indicator_of_mem ((Set.mem_univ_pi.mp ht) i) _).symm
    · obtain ⟨i, hi⟩ : ∃ i, t i ∉ S i := by simpa only [Set.mem_univ_pi, not_forall] using ht
      rw [Set.indicator_of_notMem ht]
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (Set.indicator_of_notMem hi _)).symm
  simp_rw [hProd, ← lintegral_indicator (hS _)]
  exact lintegral_finPi_prod (fun _ => volume) _ (fun i => (hρ i).indicator (hS i))
/-- The continuous rough-prime coordinate has nonnegative density. -/
private theorem groupedContinuousCoordinateDensity_nonneg (x : Scale) (cutoff u : ℝ) :
    0 ≤ (groupedContinuousCoordinateDensity x cutoff u : ℝ) := NNReal.coe_nonneg _
/-- Recover the continuous prime-coordinate measure by the exponential change of variables from the exponent coordinate. -/
private theorem map_rpow_groupedContinuousCoordinate (x : Scale) (cutoff u : ℝ) (hu : 1 < u) :
    Measure.map (fun s : ℝ => u ^ s) ((volume : Measure ℝ).withDensity (fun s =>
      ENNReal.ofReal (u ^ s * Real.log u * (groupedContinuousCoordinateDensity x cutoff (u ^ s) : ℝ)))) =
        groupedContinuousCoordinate x cutoff := by
  let E (s : ℝ) := u ^ s
  let ρ (t : ℝ) : ℝ≥0∞ := groupedContinuousCoordinateDensity x cutoff t
  have hu₀ : 0 < u := zero_lt_one.trans hu
  have hLog : 0 < Real.log u := Real.log_pos hu
  have hE : Continuous E := by
    simp only [E, Real.rpow_def_of_pos hu₀]
    fun_prop
  have hDer (s : ℝ) : HasDerivAt E (E s * Real.log u) s := by
    simp only [E, Real.rpow_def_of_pos hu₀]
    convert ((hasDerivAt_const s (Real.log u)).mul (hasDerivAt_id s)).exp using 1 <;> simp
  rw [groupedContinuousCoordinate_eq_withDensity]
  ext A hA
  rw [Measure.map_apply hE.measurable hA, withDensity_apply _ (hE.measurable hA), withDensity_apply _ hA]
  have hImg : E '' (E ⁻¹' A) = A ∩ Set.Ioi 0 := by
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨hs, Real.rpow_pos_of_pos hu₀ _⟩
    · intro ht
      exact ⟨Real.logb u t, by simpa only [Set.mem_preimage, E, Real.rpow_logb hu₀ hu.ne' ht.2] using ht.1,
        Real.rpow_logb hu₀ hu.ne' ht.2⟩
  have hCut : (∫⁻ t in A, ρ t) = ∫⁻ t in A ∩ Set.Ioi 0, ρ t := by
    rw [Set.inter_comm, ← Measure.restrict_restrict (measurableSet_Ioi (a := (0 : ℝ)))]
    rw [← lintegral_indicator measurableSet_Ioi]
    apply lintegral_congr
    intro t
    by_cases ht : 0 < t
    · simp [ht]
    · have ht' : t ∉ Set.Icc 1 (x.X * x.log ^ 2) := fun h => ht (zero_lt_one.trans_le h.1)
      simp [ht, ρ, groupedContinuousCoordinateDensity, Set.indicator_of_notMem ht']
  rw [hCut, ← hImg, lintegral_image_eq_lintegral_abs_deriv_mul (hE.measurable hA)
    (fun s _ => (hDer s).hasDerivWithinAt) (Real.strictMono_rpow_of_base_gt_one hu).injective.injOn]
  apply lintegral_congr
  intro s
  have hPos : 0 ≤ E s * Real.log u := mul_nonneg (Real.rpow_nonneg hu₀.le _) hLog.le
  change ENNReal.ofReal (E s * Real.log u * _) = ENNReal.ofReal |E s * Real.log u| * ρ (E s)
  rw [abs_of_nonneg hPos, show ρ (E s) = ENNReal.ofReal (groupedContinuousCoordinateDensity x cutoff (E s) : ℝ) from
    ENNReal.ofReal_coe_nnreal.symm,
    ← ENNReal.ofReal_mul hPos]

/-- Divide the prime cutoff weight at u^θ by θ after restricting u^θ to the interval from one to X log(2X)^2. -/
def cubeRootExponentCoordinateWeight (x : Scale) (cutoff u θ : ℝ) : ℝ :=
  (Set.Icc 1 (x.X * x.log ^ 2)).indicator (groupedPrimeWindow cutoff) (u ^ θ) / θ
/-- The exponent-coordinate weight vanishes when the corresponding prime coordinate u^θ is at or below the cutoff. -/
theorem cubeRootExponentCoordinateWeight_eq_zero_of_le_cutoff (x : Scale) {cutoff u θ : ℝ}
    (hcutoff : 0 < cutoff) (h : u ^ θ ≤ cutoff) : cubeRootExponentCoordinateWeight x cutoff u θ = 0 := by
  have hz : groupedPrimeWindow cutoff (u ^ θ) = 0 :=
    Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr ((div_le_one hcutoff).mpr h))
  by_cases hmem : u ^ θ ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · simp [cubeRootExponentCoordinateWeight, Set.indicator_of_mem hmem, hz]
  · simp [cubeRootExponentCoordinateWeight, Set.indicator_of_notMem hmem]
/-- The exponent weight is nonnegative and bounded by the positive part of the reciprocal exponent. -/
theorem cubeRootExponentCoordinateWeight_mem_Icc (x : Scale) (cutoff : ℝ) {u θ : ℝ}
    (hu : 1 < u) : cubeRootExponentCoordinateWeight x cutoff u θ ∈ Set.Icc 0 (max 0 θ⁻¹) := by
  have hE := Real.strictMono_rpow_of_base_gt_one hu
  by_cases hθ : 0 ≤ θ
  · by_cases hmem : u ^ θ ∈ Set.Icc 1 (x.X * x.log ^ 2)
    · rw [cubeRootExponentCoordinateWeight, Set.indicator_of_mem hmem]
      exact ⟨div_nonneg (Real.smoothTransition.nonneg _) hθ,
        (div_le_div_of_nonneg_right (Real.smoothTransition.le_one _) hθ).trans
          (by simpa only [one_div] using le_max_right (0 : ℝ) θ⁻¹)⟩
    · simp [cubeRootExponentCoordinateWeight, Set.indicator_of_notMem hmem]
  · have hlt : u ^ θ < 1 := by simpa only [Real.rpow_zero] using hE (lt_of_not_ge hθ)
    have hn : u ^ θ ∉ Set.Icc 1 (x.X * x.log ^ 2) := fun h => hlt.not_ge h.1
    simp [cubeRootExponentCoordinateWeight, Set.indicator_of_notMem hn]
/-- Identify the continuous prime density times the Jacobian of exponentiation with the exponent weight. -/
private theorem log_mul_groupedContinuousCoordinateDensity_rpow (x : Scale) (cutoff u θ : ℝ)
    (hu : 1 < u) :
    Real.log u * (groupedContinuousCoordinateDensity x cutoff (u ^ θ) : ℝ) =
      cubeRootExponentCoordinateWeight x cutoff u θ := by
  have hu₀ : 0 < u := zero_lt_one.trans hu
  by_cases h : u ^ θ ∈ Set.Icc 1 (x.X * x.log ^ 2)
  · have hW : 0 ≤ groupedPrimeWindow cutoff (u ^ θ) := Real.smoothTransition.nonneg _
    unfold cubeRootExponentCoordinateWeight groupedContinuousCoordinateDensity
    rw [Set.indicator_of_mem h, Set.indicator_of_mem h,
      Real.coe_toNNReal _ (div_nonneg hW (Real.log_nonneg h.1)), Real.log_rpow hu₀]
    by_cases hθ : θ = 0
    · simp [hθ]
    · field_simp [hθ, (Real.log_pos hu).ne']
  · simp [cubeRootExponentCoordinateWeight, groupedContinuousCoordinateDensity, Set.indicator_of_notMem h]

/-- Changing the remaining coordinates to powers of `u` yields precisely the harmonic
simplex weight. The zeroth exponent is forced by the other exponents and the product `u`. -/
theorem cubeRootContinuousTupleDensity_eq_exponentIntegral (x : Scale) {k : ℕ}
    (cutoff : Fin (k + 1) → ℝ) {w : (Fin (k + 1) → ℝ) → ℝ} (hW : Measurable w)
    {f : ℝ → ℝ} (hf : Measurable f) {u : ℝ} (hu : 1 < u) :
    cubeRootContinuousTupleDensity x cutoff
      (fun t => Real.log (∏ i, t i) * f (∏ i, t i) * w t) u =
    f u * ∫ θ : Fin k → ℝ,
      let t := (0 : Fin (k + 1)).insertNth (1 - ∑ i, θ i) θ
      w (fun i => u ^ t i) * ∏ i, cubeRootExponentCoordinateWeight x (cutoff i) u (t i) := by
  let i₀ : Fin (k + 1) := 0
  let E (s : ℝ) := u ^ s
  let d (i : Fin (k + 1)) (t : ℝ) := (groupedContinuousCoordinateDensity x (cutoff i) t : ℝ)
  let R (i : Fin k) (s : ℝ) := E s * Real.log u * d (i₀.succAbove i) (E s)
  let ν (i : Fin k) := (volume : Measure ℝ).withDensity (fun s => ENNReal.ofReal (R i s))
  let P (t : Fin k → ℝ) := ∏ i, t i
  let T (t : Fin k → ℝ) : Fin (k + 1) → ℝ := i₀.insertNth (u / P t) t
  let G (t : Fin k → ℝ) := (P t)⁻¹ *
    (d i₀ (u / P t) * (Real.log (∏ j, T t j) * f (∏ j, T t j) * w (T t)))
  have hu₀ : 0 < u := zero_lt_one.trans hu
  have hE : Measurable E := by
    simp only [E, Real.rpow_def_of_pos hu₀]
    fun_prop
  have hd (i : Fin (k + 1)) : Measurable (d i) :=
    (measurable_groupedContinuousCoordinateDensity x (cutoff i)).coe_nnreal_real
  have hR (i : Fin k) : Measurable (fun s => ENNReal.ofReal (R i s)) :=
    ((hE.mul_const _).mul ((hd _).comp hE)).ennreal_ofReal
  have hR₀ (i : Fin k) (s : ℝ) : 0 ≤ R i s :=
    mul_nonneg (mul_nonneg (Real.rpow_nonneg hu₀.le _) (Real.log_pos hu).le)
      (groupedContinuousCoordinateDensity_nonneg x _ _)
  have hP : Measurable P := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hT : Measurable T := by
    apply Measurable.of_eval
    refine i₀.forall_iff_succAbove.mpr ⟨?_, ?_⟩
    · simp only [T, Fin.insertNth_apply_same]
      exact measurable_const.div hP
    · intro j
      simpa only [T, Fin.insertNth_apply_succAbove] using measurable_pi_apply j
  have hProdT : Measurable (fun t => ∏ j, T t j) :=
    Finset.measurable_fun_prod _ (fun j _ => (measurable_pi_apply j).comp hT)
  have hG : Measurable G := hP.inv.mul (((hd _).comp (measurable_const.div hP)).mul
    (((Real.measurable_log.comp hProdT).mul (hf.comp hProdT)).mul (hW.comp hT)))
  have hMap (i : Fin k) : (ν i).map E = groupedContinuousCoordinate x (cutoff (i₀.succAbove i)) :=
    map_rpow_groupedContinuousCoordinate x _ u hu
  let hSigma (i : Fin k) : SigmaFinite ((ν i).map E) := by
    rw [hMap]
    unfold groupedContinuousCoordinate
    infer_instance
  have hMapPi : (Measure.pi ν).map (fun θ i => E (θ i)) =
      Measure.pi (fun i => groupedContinuousCoordinate x (cutoff (i₀.succAbove i))) := by
    rw [Measure.pi_map_pi (fun _ => hE.aemeasurable)]
    simp_rw [hMap]
  change (∫ t, G t ∂Measure.pi (fun i => groupedContinuousCoordinate x (cutoff (i₀.succAbove i)))) = _
  have hEprod : Measurable (fun (θ : Fin k → ℝ) i => E (θ i)) :=
    Measurable.of_eval (fun i => hE.comp (measurable_pi_apply i))
  rw [← hMapPi, integral_map (μ := Measure.pi ν) hEprod.aemeasurable hG.aestronglyMeasurable]
  unfold ν
  have hρ : Measurable (fun θ : Fin k → ℝ => ∏ i, ENNReal.ofReal (R i (θ i))) :=
    Finset.measurable_fun_prod _ (fun i _ => (hR i).comp (measurable_pi_apply i))
  have hρFin : ∀ θ : Fin k → ℝ, (∏ i, ENNReal.ofReal (R i (θ i))) < ⊤ :=
    fun _ => ENNReal.prod_lt_top (fun _ _ => ENNReal.ofReal_lt_top)
  rw [pi_withDensity_eq _ hR (fun _ _ => ENNReal.ofReal_ne_top),
    integral_withDensity_eq_integral_toReal_smul hρ (ae_of_all _ hρFin), ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with θ
  let s : Fin (k + 1) → ℝ := i₀.insertNth (1 - ∑ i, θ i) θ
  let t (i : Fin k) := E (θ i)
  have hE₀ (r : ℝ) : 0 < E r := Real.rpow_pos_of_pos hu₀ r
  have hP₀ : 0 < P t := Finset.prod_pos (fun _ _ => hE₀ _)
  have hPexp : P t = E (∑ i, θ i) := (Real.rpow_sum_of_pos hu₀ θ _).symm
  have hS₀ : s i₀ = 1 - ∑ i, θ i := Fin.insertNth_apply_same _ _ _
  have hSi (i : Fin k) : s (i₀.succAbove i) = θ i := Fin.insertNth_apply_succAbove _ _ _ _
  have hZero : u / P t = E (s i₀) := by rw [hPexp, hS₀]; dsimp only [E]; rw [Real.rpow_sub hu₀, Real.rpow_one]
  have hTexp : T t = fun j => E (s j) := by
    funext j
    refine (i₀.forall_iff_succAbove.mpr ⟨?_, ?_⟩ : ∀ j, T t j = E (s j)) j
    · simpa only [T, Fin.insertNth_apply_same] using hZero
    · intro l
      simp only [T, Fin.insertNth_apply_succAbove, hSi, t]
  have hTotal : ∏ j, T t j = u := by
    rw [i₀.prod_univ_succAbove]
    simp only [T, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
    change (u / P t) * P t = u
    exact div_mul_cancel₀ _ hP₀.ne'
  have hProduct : ∏ i : Fin k, R i (θ i) =
      P t * ∏ i : Fin k, cubeRootExponentCoordinateWeight x (cutoff (i₀.succAbove i)) u (s (i₀.succAbove i)) := by
    simp only [R, mul_assoc, hSi, E, d, log_mul_groupedContinuousCoordinateDensity_rpow x _ _ _ hu]
    rw [Finset.prod_mul_distrib]
  simp only [ENNReal.toReal_prod, ENNReal.toReal_ofReal (hR₀ _ _), smul_eq_mul]
  change (∏ i, R i (θ i)) * G t = f u * (w (fun j => E (s j)) * ∏ j, cubeRootExponentCoordinateWeight x (cutoff j) u (s j))
  rw [hProduct, i₀.prod_univ_succAbove]
  dsimp only [G]
  rw [hTotal, hZero, hTexp, ← log_mul_groupedContinuousCoordinateDensity_rpow x (cutoff i₀) u (s i₀) hu]
  change _ * ((P t)⁻¹ * (d i₀ (E (s i₀)) * (Real.log u * f u * w _))) =
    f u * (w _ * ((Real.log u * d i₀ (E (s i₀))) * _))
  field_simp
/-- The normalized log of u to the power θ is θ times the normalized log of u. -/
private theorem roughAtomScale_rpow_exponent (x : Scale) {u : ℝ} (hu : 1 < u) (θ : ℝ) :
    roughAtomScale x (u ^ θ) = (Real.log u / Real.log x.X) * θ := by
  rw [roughAtomScale, Real.log_rpow (zero_lt_one.trans hu)]
  ring

/-- The direct density used by a mode window is an integral of the same window
on the normalized simplex and the exact ordinary-prime cutoff factors. -/
theorem cubeRootWindowTupleDensity_eq_exponentIntegral {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (part : RoughLogPart) {k : ℕ}
    (window : ∀ l : ℕ, (Fin l → ℕ) → (Fin l → ℝ) → ℝ)
    (hW : ContDiff ℝ ∞ (window (k + 1) (fun _ => 1))) {u : ℝ} (hu : 1 < u) :
    cubeRootContinuousTupleDensity x (k := k) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ => 1)) u =
      x.damping u * roughProductWindow x u * ∫ θ : Fin k → ℝ,
        let t := (0 : Fin (k + 1)).insertNth (1 - ∑ i, θ i) θ
        cubeRootPartLogWindow p part (window (k + 1) (fun _ => 1))
          (fun i => (Real.log u / Real.log x.X) * t i) *
          ∏ i, cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u (t i) := by
  let W := cubeRootPartLogWindow p part (window (k + 1) (fun _ => 1))
  have hw : Measurable (fun t : Fin (k + 1) → ℝ => W (fun i => roughAtomScale x (t i))) :=
    (contDiff_cubeRootPartLogWindow p part _ hW).continuous.measurable.comp
      (Measurable.of_eval (fun i => (Real.measurable_log.comp (measurable_pi_apply i)).div_const _))
  have hf : Measurable (fun n => x.damping n * roughProductWindow x n) := by
    apply Continuous.measurable
    unfold Scale.damping roughProductWindow
    fun_prop
  have hEq : cubeRootWindowTupleWeight x p part window (fun _ : Fin (k + 1) => 1) =
      fun t => Real.log (∏ i, t i) * (x.damping (∏ i, t i) * roughProductWindow x (∏ i, t i)) *
        W (fun i => roughAtomScale x (t i)) := by
    funext t
    unfold cubeRootWindowTupleWeight
    dsimp only [W, cubeRootPartTupleWeight, cubeRootPartLogWindow]
    rw [cubeRootPartition_weight_eq_smooth p]
    ring
  rw [hEq, cubeRootContinuousTupleDensity_eq_exponentIntegral x _ hw hf hu]
  simp_rw [roughAtomScale_rpow_exponent x hu]
  rfl

/-- The marked density has the same exponent normalization, with its distinct cutoff
on the unmarked cofactor coordinates. -/
theorem cubeRootMarkedTupleDensity_eq_exponentIntegral {c : CubeRootCase} (x : Scale)
    (p : CubeRootParameters c) (z : ℝ) {k : ℕ}
    (mark : ∀ l : ℕ, Finset (Fin l) → (Fin l → ℝ) → ℝ) (I : Finset (Fin (k + 1)))
    (hMark : ContDiff ℝ ∞ (mark (k + 1) I)) {u : ℝ} (hu : 1 < u) :
    cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p z I)
      (cubeRootMarkedTupleWeight x p mark I (fun _ => 1)) u =
      x.damping u * roughProductWindow x u * ∫ θ : Fin k → ℝ,
        let t := (0 : Fin (k + 1)).insertNth (1 - ∑ i, θ i) θ
        let v := fun i => (Real.log u / Real.log x.X) * t i
        (cubeRootDeletionProduct p v * cubeRootMarkedMultiplier p mark I (fun _ => 1) v / ((k + 1).factorial : ℝ)) *
          ∏ i, cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I i) u (t i) := by
  let W (v : Fin (k + 1) → ℝ) :=
    cubeRootDeletionProduct p v * cubeRootMarkedMultiplier p mark I (fun _ => 1) v / ((k + 1).factorial : ℝ)
  have hDeletion : Measurable (cubeRootDeletionProduct p (k := k + 1)) := by
    have hInterval : Continuous (groupedInterval p.gap p.lower p.upper) := by
      unfold groupedInterval groupedLowerCut
      fun_prop
    unfold cubeRootDeletionProduct
    refine Finset.measurable_fun_prod _ (fun S _ => measurable_const.sub (hInterval.measurable.comp ?_))
    exact Finset.measurable_sum _ (fun i _ => measurable_pi_apply i)
  have hw : Measurable (fun t : Fin (k + 1) → ℝ => W (fun i => roughAtomScale x (t i))) :=
    ((hDeletion.mul (contDiff_cubeRootMarkedMultiplier p mark I (fun _ => 1) hMark).continuous.measurable).div_const _).comp
      (Measurable.of_eval (fun i => (Real.measurable_log.comp (measurable_pi_apply i)).div_const _))
  have hf : Measurable (fun n => x.damping n * roughProductWindow x n) := by
    apply Continuous.measurable
    unfold Scale.damping roughProductWindow
    fun_prop
  have hEq : cubeRootMarkedTupleWeight x p mark I (fun _ : Fin (k + 1) => 1) =
      fun t => Real.log (∏ i, t i) * (x.damping (∏ i, t i) * roughProductWindow x (∏ i, t i)) *
        W (fun i => roughAtomScale x (t i)) := by
    funext t
    dsimp only [cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, W]
    ring
  rw [hEq, cubeRootContinuousTupleDensity_eq_exponentIntegral x _ hw hf hu]
  simp_rw [roughAtomScale_rpow_exponent x hu]
  rfl

end LeanGoldbach
