/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcCoordinates
import LeanGoldbach.CubeRootArcSuperposition

/-! Exact Mellin formulas for the normalized weighted arc boxes. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped FourierTransform SchwartzMap

namespace LeanGoldbach
/-- Integration against the rescaled product measure is integration after dividing each coordinate by its box scale. -/
theorem integral_cubeRootScaleProduct {k : ℕ} (ν : Fin k → Measure ℝ) [∀ i, IsFiniteMeasure (ν i)]
    (Y : Fin k → ℝ) (hY : ∀ i, 0 < Y i) (F : (Fin k → ℝ) → ℂ) :
    (∫ y, F y ∂Measure.pi (fun i => cubeRootScaleCoordinate (ν i) (Y i))) =
      ∫ t, F (fun i => t i / Y i) ∂Measure.pi ν := by
  let T (i : Fin k) : ℝ ≃ᵐ ℝ := MeasurableEquiv.mulLeft₀ (Y i)⁻¹ (inv_ne_zero (hY i).ne')
  let Tπ := MeasurableEquiv.piCongrRight T
  have hT (i : Fin k) : (T i : ℝ → ℝ) = fun t => t / Y i := by
    funext t
    change (Y i)⁻¹ * t = t / Y i
    rw [div_eq_mul_inv, mul_comm]
  let hSigma (i : Fin k) : SigmaFinite ((ν i).map (T i)) := (T i).sigmaFinite_map
  have hMap : Measure.map Tπ (Measure.pi ν) = Measure.pi (fun i => (ν i).map (T i)) :=
    Measure.pi_map_pi (μ := ν) (f := fun i => T i) (hμ := hSigma)
      (fun i => (T i).measurable.aemeasurable)
  change _ = ∫ t, F (fun i => t i / Y i) ∂Measure.pi ν
  have hScaled :
      Measure.pi (fun i => cubeRootScaleCoordinate (ν i) (Y i)) = Measure.pi (fun i => (ν i).map (T i)) := by
    congr 1
    funext i
    simp only [cubeRootScaleCoordinate, hT]
  rw [hScaled, ← hMap, integral_map_equiv Tπ]
  apply integral_congr_ae
  exact Eventually.of_forall fun t => congrArg F (funext fun i => congrFun (hT i) (t i))
/-- The product of k coordinates from the dyadic support lies between the corresponding kth powers of its endpoints. -/
private theorem prod_box_coordinates_mem_Icc {k : ℕ} (y : Fin k → ℝ)
    (hy : ∀ i, y i ∈ Set.Icc (1 / 2 : ℝ) 2) :
    (∏ i, y i) ∈ Set.Icc (1 / (2 : ℝ) ^ k) ((2 : ℝ) ^ k) := by
  constructor
  · simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, div_pow, one_pow] using
      Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
        (f := fun _ => (1 / 2 : ℝ)) (g := y) (fun _ _ => by norm_num) (fun i _ => (hy i).1)
  · simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin] using
      Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k)))
        (f := y) (g := fun _ => (2 : ℝ))
        (fun i _ => (by norm_num : (0 : ℝ) ≤ 1 / 2).trans (hy i).1) (fun i _ => (hy i).2)
/-- The product window vanishes when the radial argument exceeds X times the square of log(2X). -/
private theorem product_window_eq_zero_of_scale_lt (x : Scale) {u : ℝ} (h : x.X * x.log ^ 2 < u) :
    roughProductWindow x u = 0 := by
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLog : 0 < x.log := Real.log_pos (by linarith only [x.two_le])
  have hU : 0 < x.X * x.log ^ 2 := by positivity
  unfold roughProductWindow
  apply Real.smoothTransition.zero_of_nonpos
  have hr := (le_div_iff₀ hU).mpr (by simpa using h.le : 1 * (x.X * x.log ^ 2) ≤ u)
  rw [mul_div_assoc]
  linarith only [hr]
/-- On the support of the tuple weight the finite sum of radial cutoffs gives its radial partition of unity. -/
private theorem radial_sum_of_weight {k : ℕ} (x : Scale) (Y y : Fin k → ℝ)
    (hY : ∀ i, 1 ≤ Y i) (hy : ∀ i, y i ∈ Set.Icc (1 / 2 : ℝ) 2)
    (ht : ∀ i, 1 ≤ Y i * y i) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (w : (Fin k → ℝ) → ℝ) (hZero : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0)
    (hWeight : ∀ t : Fin k → ℝ, (∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) →
      (w t : ℂ) = ((Real.log (∏ i, t i) * x.damping (∏ i, t i) *
        roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
        g (WithLp.toLp 2 (fun i => roughAtomScale x (t i)))) :
    let A := ∏ i, Y i
    let B := ∏ i, y i
    (w (fun i => Y i * y i) : ℂ) = (Real.log x.X : ℂ) *
      (∑ j ∈ Finset.range (2 * k + 1),
        cubeRootRadialKernel x (A * ((2 : ℝ) ^ j / (2 : ℝ) ^ k)) (B / ((2 : ℝ) ^ j / (2 : ℝ) ^ k))) *
        g (WithLp.toLp 2 (fun i => roughAtomScale x (Y i * y i))) := by
  dsimp only
  let t (i : Fin k) := Y i * y i
  let A := ∏ i, Y i
  let B := ∏ i, y i
  have hN : ∏ i, t i = A * B := Finset.prod_mul_distrib
  have hAp : 0 < A := Finset.prod_pos (fun i _ => zero_lt_one.trans_le (hY i))
  rw [cubeRootRadialKernel_partition x k hAp (prod_box_coordinates_mem_Icc y hy), ← hN]
  change (w t : ℂ) = _
  by_cases hP : ∏ i, t i ≤ x.X * x.log ^ 2
  · have hRange (i : Fin k) : t i ∈ Set.Icc 1 (x.X * x.log ^ 2) := by
      refine ⟨ht i, ?_⟩
      refine (show t i ≤ ∏ l, t l from ?_).trans hP
      rw [← Finset.mul_prod_erase Finset.univ t (Finset.mem_univ i)]
      exact le_mul_of_one_le_right (zero_le_one.trans (ht i)) (Finset.one_le_prod₀ (fun l _ => ht l))
    have hLog : (Real.log x.X : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (Real.log_pos (by linarith only [x.two_le])).ne'
    rw [hWeight t hRange]
    push_cast
    field_simp [hLog]
    ring
  · have hp := lt_of_not_ge hP
    simp only [hZero t hp, product_window_eq_zero_of_scale_lt x hp, mul_zero, Complex.ofReal_zero, zero_mul]

/-- Rescale one coordinate in order to apply the radial partition to the product. -/
def cubeRootProductRescale {k : ℕ} (i₀ : Fin k) (s : ℝ) (i : Fin k) : ℝ :=
  if i = i₀ then s else 1
/-- Rescaling the distinguished coordinate by s multiplies the product by exactly s. -/
theorem prod_cubeRootProductRescale {k : ℕ} (i₀ : Fin k) (s : ℝ) :
    (∏ i, cubeRootProductRescale i₀ s i) = s := by
  rw [Finset.prod_eq_single_of_mem i₀ (Finset.mem_univ _) (fun i _ h => by
    simp [cubeRootProductRescale, h])]
  simp [cubeRootProductRescale]
/-- Every coordinate rescaling factor is positive when the radial factor is positive. -/
theorem cubeRootProductRescale_pos {k : ℕ} (i₀ : Fin k) {s : ℝ} (hs : 0 < s) (i : Fin k) :
    0 < cubeRootProductRescale i₀ s i := by
  unfold cubeRootProductRescale
  split_ifs <;> positivity
/-- Product of coordinate Mellin transforms at logarithmically shifted heights with the inverse scale phases. -/
def cubeRootBoxShiftedProduct {k : ℕ} (x : Scale) (r : Fin k → ℝ)
    (F : Fin k → ℝ → ℂ) (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) : ℂ :=
  ∏ i, mellinBoxPhase (t + logWindowMellinHeight x z i) (r i)⁻¹ *
    F i (t + logWindowMellinHeight x z i)
/-- The shifted product of measurable coordinate transforms is jointly measurable in the Fourier and Mellin variables. -/
theorem measurable_cubeRootBoxShiftedProduct {k : ℕ} (x : Scale) (r : Fin k → ℝ)
    {F : Fin k → ℝ → ℂ} (hF : ∀ i, Measurable (F i)) :
    Measurable (Function.uncurry (cubeRootBoxShiftedProduct x r F)) := by
  have hT (i : Fin k) : Measurable (fun p : EuclideanSpace ℝ (Fin k) × ℝ =>
      p.2 + logWindowMellinHeight x p.1 i) := by
    have hShift : Continuous (fun z : EuclideanSpace ℝ (Fin k) => logWindowMellinHeight x z i) := by
      unfold logWindowMellinHeight
      exact ((PiLp.continuous_apply 2 (fun _ : Fin k => ℝ) i).div_const _).const_mul _
    exact measurable_snd.add (hShift.measurable.comp measurable_fst)
  have hP (i : Fin k) : Continuous (fun t => mellinBoxPhase t (r i)⁻¹) := by
    unfold mellinBoxPhase
    fun_prop
  unfold Function.uncurry cubeRootBoxShiftedProduct
  exact Finset.measurable_fun_prod Finset.univ
    (fun i _ => ((hP i).measurable.comp (hT i)).mul ((hF i).comp (hT i)))
/-- Taking norms removes the scale phases from the shifted product of Mellin transforms. -/
theorem norm_cubeRootBoxShiftedProduct {k : ℕ} (x : Scale) (r : Fin k → ℝ)
    (F : Fin k → ℝ → ℂ) (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) :
    ‖cubeRootBoxShiftedProduct x r F z t‖ = ∏ i, ‖F i (t + logWindowMellinHeight x z i)‖ := by
  simp [cubeRootBoxShiftedProduct, norm_prod]

/-- A single term of the product partition, with the original Mellin coordinates. -/
def cubeRootBoxMellinTerm {k : ℕ} (x : Scale) (Y : Fin k → ℝ) (i₀ : Fin k)
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (h : ℕ) (F : Fin k → ℝ → ℂ) (β : ℝ) : ℂ :=
  let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
  let A := (∏ i, Y i) * s
  let r := cubeRootProductRescale i₀ s
  ∫ z : EuclideanSpace ℝ (Fin k), logWindowFourierAmplitude g x (fun i => Y i * r i) z *
    fullMellinBox (cubeRootRadialKernel x A) (cubeRootBoxShiftedProduct x r F z) (β * A)
/-- Assemble the radial Mellin terms of a logarithmic box with the Fourier normalization log X divided by 2π. -/
def cubeRootBoxMellinTransform {k : ℕ} (x : Scale) (Y : Fin k → ℝ) (i₀ : Fin k)
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (F : Fin k → ℝ → ℂ) (β : ℝ) : ℂ :=
  ((Real.log x.X : ℂ) / (2 * (Real.pi : ℂ))) *
    ∑ h ∈ Finset.range (2 * k + 1), cubeRootBoxMellinTerm x Y i₀ g h F β
/-- A bounded coefficient times the smooth Mellin kernel is integrable in height. -/
private theorem integrable_mul_mellinKernel_of_bound {bounds : ℕ → ℝ} {ψ F : ℝ → ℂ}
    (hψ : SmoothBoxWeight bounds ψ) (hF : Measurable F) (v M : ℝ) (hM : ∀ t, ‖F t‖ ≤ M) :
    Integrable (fun t => F t * mellinKernel ψ v t) := by
  have hK := mellinKernel_integrable_box hψ v
  refine (hK.norm.const_mul M).mono' (hF.aestronglyMeasurable.mul hK.aestronglyMeasurable) ?_
  exact Eventually.of_forall (fun t => by
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right (hM t) (norm_nonneg _))
/-- The outer integral of the Fourier amplitude times the inner full Mellin box is absolutely integrable under the coordinate bounds. -/
private theorem integrable_fourierAmplitude_mul_fullMellinBox {k : ℕ}
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (x : Scale) (Y : Fin k → ℝ)
    {bounds : ℕ → ℝ} {ψ : ℝ → ℂ} (hψ : SmoothBoxWeight bounds ψ)
    (F : EuclideanSpace ℝ (Fin k) → ℝ → ℂ) (hF : Measurable (Function.uncurry F))
    (v M : ℝ) (hM : ∀ z t, ‖F z t‖ ≤ M) :
    Integrable (fun z => logWindowFourierAmplitude g x Y z * fullMellinBox ψ (F z) v) := by
  have hK := mellinKernel_integrable_box hψ v
  have hMeas := (continuous_logWindowFourierAmplitude g x Y).measurable.mul
    ((measurable_fullMellinBox_parameters hψ.1.continuous.measurable hF).comp
      (measurable_id.prodMk (measurable_const (a := v))))
  refine ((𝓕 g).integrable.norm.mul_const (M * ∫ t, ‖mellinKernel ψ v t‖)).mono'
    hMeas.aestronglyMeasurable (Eventually.of_forall fun z => ?_)
  rw [norm_mul, norm_logWindowFourierAmplitude]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  refine (norm_integral_le_integral_norm _).trans ?_
  rw [← integral_const_mul]
  exact integral_mono_of_nonneg (Eventually.of_forall fun _ => norm_nonneg _) (hK.norm.const_mul M)
    (Eventually.of_forall fun t => by
      dsimp only
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_right (hM z t) (norm_nonneg _))

/-- Linearity applies to identities between products at independent coordinate heights. -/
theorem cubeRootBoxMellinTransform_finsetSum {k : ℕ} (x : Scale) (Y : Fin k → ℝ)
    (hY : ∀ i, 1 ≤ Y i) (i₀ : Fin k) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    {ι : Type*} (S : Finset ι) (c : ι → ℂ) (F : Fin k → ℝ → ℂ) (H : ι → Fin k → ℝ → ℂ)
    (hH : ∀ a ∈ S, ∀ i, Measurable (H a i))
    (M : Fin k → ℝ) (hMH : ∀ a ∈ S, ∀ i t, ‖H a i t‖ ≤ M i)
    (hSum : ∀ t : Fin k → ℝ, (∏ i, F i (t i)) = ∑ a ∈ S, c a * ∏ i, H a i (t i)) (β : ℝ) :
    cubeRootBoxMellinTransform x Y i₀ g F β = ∑ a ∈ S, c a * cubeRootBoxMellinTransform x Y i₀ g (H a) β := by
  classical
  obtain ⟨bounds, hψ⟩ := cubeRootRadialKernel_has_bounds k
  have hTerm (h : ℕ) :
      cubeRootBoxMellinTerm x Y i₀ g h F β = ∑ a ∈ S, c a * cubeRootBoxMellinTerm x Y i₀ g h (H a) β := by
    let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
    let A := (∏ i, Y i) * s
    let r := cubeRootProductRescale i₀ s
    let ψ := cubeRootRadialKernel x A
    let amp := logWindowFourierAmplitude g x (fun i => Y i * r i)
    let N := ∏ i, M i
    have hA : 1 / (2 : ℝ) ^ k ≤ A := by
      calc
        _ ≤ s := div_le_div_of_nonneg_right (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2)) (by positivity)
        _ ≤ A := le_mul_of_one_le_left (by dsimp only [s]; positivity) (Finset.one_le_prod₀ fun i _ => hY i)
    have hRad := hψ x A hA
    let P (G : Fin k → ℝ → ℂ) := cubeRootBoxShiftedProduct x r G
    have hProd (G : Fin k → ℝ → ℂ) (hN : ∀ i t, ‖G i t‖ ≤ M i) (z) (t) :
        ‖P G z t‖ ≤ N := by
      rw [show P G = cubeRootBoxShiftedProduct x r G from rfl, norm_cubeRootBoxShiftedProduct]
      exact Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => hN i _)
    have hId (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) :
        P F z t = ∑ a ∈ S, c a * P (H a) z t := by
      simp_rw [P, cubeRootBoxShiftedProduct, Finset.prod_mul_distrib, hSum, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun _ _ => by ring)
    have hK (a : ι) (ha : a ∈ S) (z : EuclideanSpace ℝ (Fin k)) :
        Integrable (fun t => P (H a) z t * mellinKernel ψ (β * A) t) :=
      integrable_mul_mellinKernel_of_bound hRad
        ((measurable_cubeRootBoxShiftedProduct x r (hH a ha)).comp (measurable_const.prodMk measurable_id))
        _ N (hProd _ (hMH a ha) z)
    have hBox (z : EuclideanSpace ℝ (Fin k)) :
        fullMellinBox ψ (P F z) (β * A) = ∑ a ∈ S, c a * fullMellinBox ψ (P (H a) z) (β * A) := by
      unfold fullMellinBox
      simp_rw [← integral_const_mul]
      rw [← integral_finsetSum S (fun a ha => (hK a ha z).const_mul _)]
      apply integral_congr_ae
      exact Eventually.of_forall fun t => by
        dsimp only
        rw [hId, Finset.sum_mul]
        simp only [mul_assoc]
    have hOuter (a : ι) (ha : a ∈ S) :
        Integrable (fun z => amp z * fullMellinBox ψ (P (H a) z) (β * A)) :=
      integrable_fourierAmplitude_mul_fullMellinBox g x _ hRad _ (measurable_cubeRootBoxShiftedProduct _ _ (hH a ha))
        _ N (hProd _ (hMH a ha))
    change (∫ z, amp z * fullMellinBox ψ (P F z) (β * A)) =
      ∑ a ∈ S, c a * ∫ z, amp z * fullMellinBox ψ (P (H a) z) (β * A)
    simp_rw [← integral_const_mul]
    rw [← integral_finsetSum S (fun a ha => (hOuter a ha).const_mul _)]
    apply integral_congr_ae
    exact Eventually.of_forall fun z => by
      dsimp only
      rw [hBox, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun _ _ => by ring)
  let c₀ : ℂ := (Real.log x.X : ℂ) / (2 * (Real.pi : ℂ))
  change c₀ * (∑ h ∈ Finset.range (2 * k + 1), cubeRootBoxMellinTerm x Y i₀ g h F β) =
    ∑ a ∈ S, c a * (c₀ * ∑ h ∈ Finset.range (2 * k + 1), cubeRootBoxMellinTerm x Y i₀ g h (H a) β)
  simp_rw [hTerm, mul_left_comm (c _) c₀]
  rw [Finset.sum_comm, Finset.mul_sum]
  simp_rw [Finset.mul_sum]
/-- Express the weighted product-box integral as its separated Mellin transform. -/
theorem integral_cubeRootWeightedBox_eq_mellinTransform {k : ℕ} (x : Scale)
    (ν : Fin k → Measure ℝ) [∀ i, IsFiniteMeasure (ν i)]
    (Y : Fin k → ℝ) (hY : ∀ i, 1 ≤ Y i) (i₀ : Fin k) (hν : ∀ i, ∀ᵐ t ∂ν i, 1 ≤ t)
    (B : Fin k → ℝ → ℂ) (hB : ∀ i, Measurable (B i))
    (hBI : ∀ i, Integrable (B i) (cubeRootScaleCoordinate (ν i) (Y i)))
    (hBS : ∀ i u, u ∉ Set.Icc (1 / 2 : ℝ) 2 → B i u = 0)
    (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (w : (Fin k → ℝ) → ℝ)
    (hZero : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0)
    (hWeight : ∀ t : Fin k → ℝ, (∀ i, t i ∈ Set.Icc 1 (x.X * x.log ^ 2)) →
      (w t : ℂ) = ((Real.log (∏ i, t i) * x.damping (∏ i, t i) *
        roughProductWindow x (∏ i, t i) : ℝ) : ℂ) *
        g (WithLp.toLp 2 (fun i => roughAtomScale x (t i))))
    (β : ℝ) :
    (∫ t, (w t : ℂ) * (∏ i, B i (t i / Y i)) * e (β * ∏ i, t i) ∂Measure.pi ν) =
      cubeRootBoxMellinTransform x Y i₀ g
        (fun i => mellinBoxCoordinate (cubeRootScaleCoordinate (ν i) (Y i)) (B i)) β := by
  let ν' (i : Fin k) := cubeRootScaleCoordinate (ν i) (Y i)
  let hFinite (i : Fin k) : IsFiniteMeasure (ν' i) := finite_cubeRootScaleCoordinate (ν i) (Y i)
  let T (y : Fin k → ℝ) (i : Fin k) := Y i * y i
  let N (y : Fin k → ℝ) := ∏ i, y i
  let A := ∏ i, Y i
  let M (y : Fin k → ℝ) := ∏ i, B i (y i)
  let W (y : Fin k → ℝ) := g (WithLp.toLp 2 (fun i => roughAtomScale x (T y i)))
  let E (y : Fin k → ℝ) := e ((β * A) * N y)
  let s (j : ℕ) := (2 : ℝ) ^ j / (2 : ℝ) ^ k
  let K (j : ℕ) (y : Fin k → ℝ) := cubeRootRadialKernel x (A * s j) (N y / s j)
  have hY₀ (i : Fin k) : 0 < Y i := zero_lt_one.trans_le (hY i)
  have hA : 1 ≤ A := Finset.one_le_prod₀ (fun i _ => hY i)
  have hs (j : ℕ) : 0 < s j := by dsimp only [s]; positivity
  have hMap :
      (∫ y, (w (T y) : ℂ) * M y * E y ∂Measure.pi ν') =
        ∫ t, (w t : ℂ) * (∏ i, B i (t i / Y i)) * e (β * ∏ i, t i) ∂Measure.pi ν := by
    rw [integral_cubeRootScaleProduct ν Y hY₀]
    apply integral_congr_ae
    exact Eventually.of_forall fun t => by
      have hScale (i : Fin k) : Y i * (t i / Y i) = t i := by field_simp [(hY₀ i).ne']
      have hT : T (fun i => t i / Y i) = t := funext hScale
      have hN : A * N (fun i => t i / Y i) = ∏ i, t i := by
        dsimp only [A, N]
        simp_rw [← Finset.prod_mul_distrib, hScale]
      simp only [hT, M, E, mul_assoc β, hN]
  have hRange (i : Fin k) : ∀ᵐ y ∂ν' i, 1 ≤ Y i * y := by
    apply (ae_map_iff ((measurable_id.div_const (Y i)).aemeasurable)
      (measurableSet_le measurable_const (measurable_id.const_mul _))).mpr
    filter_upwards [hν i] with t ht
    change 1 ≤ Y i * (t / Y i)
    have hScale : Y i * (t / Y i) = t := by field_simp [(hY₀ i).ne']
    rwa [hScale]
  have hPos (i : Fin k) : ∀ᵐ y ∂ν' i, 0 < y := by
    filter_upwards [hRange i] with y hy
    exact pos_of_mul_pos_right (zero_lt_one.trans_le hy) (hY₀ i).le
  have hAE : ∀ᵐ y : Fin k → ℝ ∂Measure.pi ν', ∀ i, 1 ≤ T y i :=
    Filter.eventually_all.2 (fun i => Measure.tendsto_eval_ae_ae.eventually (hRange i))
  have hK :
      ∃ bounds : ℕ → ℝ, ∀ j : ℕ, SmoothBoxWeight bounds (cubeRootRadialKernel x (A * s j)) := by
    obtain ⟨bounds, h⟩ := cubeRootRadialKernel_has_bounds k
    refine ⟨bounds, fun j => h x (A * s j) ?_⟩
    calc
      _ ≤ s j := div_le_div_of_nonneg_right (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2)) (by positivity)
      _ ≤ _ := le_mul_of_one_le_left (hs j).le hA
  obtain ⟨bounds, hK⟩ := hK
  have hKI (j : ℕ) : Integrable (fun y => M y * K j y * E y * W y) (Measure.pi ν') := by
    have hM : Integrable (fun y : Fin k → ℝ => ∏ i, ‖B i (y i)‖) (Measure.pi ν') :=
      Integrable.fintype_prod (fun i => (hBI i).norm)
    have hU : Measurable N := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
    have hZ : Measurable (fun y : Fin k → ℝ => WithLp.toLp 2 (fun i => roughAtomScale x (T y i))) :=
      (EuclideanSpace.equiv (Fin k) ℝ).symm.continuous.measurable.comp
        (Measurable.of_eval (fun i => (Real.measurable_log.comp
          ((measurable_pi_apply i).const_mul _)).div_const _))
    have hE : Continuous e := by unfold e; fun_prop
    have hMeas : Measurable (fun y => M y * K j y * E y * W y) :=
      (((Finset.measurable_fun_prod _ (fun i _ => (hB i).comp (measurable_pi_apply i))).mul
        ((hK j).1.continuous.measurable.comp (hU.div_const _))).mul
        (hE.measurable.comp (hU.const_mul _))).mul (g.continuous.measurable.comp hZ)
    let C := max 1 (bounds 0) * SchwartzMap.seminorm ℝ 0 0 g
    refine (hM.mul_const C).mono' hMeas.aestronglyMeasurable (Eventually.of_forall fun y => ?_)
    have hE₀ : ‖E y‖ = 1 := by simp [E, e, Complex.norm_exp, Complex.mul_re]
    have hJ : ‖K j y‖ ≤ max 1 (bounds 0) :=
      (by simpa only [iteratedDeriv_zero] using (hK j).2.2 0 (N y / s j) : ‖K j y‖ ≤ bounds 0).trans
        (le_max_right _ _)
    have hW := SchwartzMap.norm_le_seminorm ℝ g (WithLp.toLp 2 (fun i => roughAtomScale x (T y i)))
    simp only [norm_mul, M, norm_prod, hE₀, mul_one, C]
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (mul_le_mul hJ hW (norm_nonneg _) (by positivity))
      (Finset.prod_nonneg fun _ _ => norm_nonneg _)
  rw [← hMap]
  calc
    _ = ∫ y, (Real.log x.X : ℂ) *
      (∑ j ∈ Finset.range (2 * k + 1), M y * K j y * E y * W y) ∂Measure.pi ν' := by
      refine integral_congr_ae ?_
      filter_upwards [hAE] with y hy
      by_cases hM : M y = 0
      · simp [hM]
      have hDomain (i : Fin k) : y i ∈ Set.Icc (1 / 2 : ℝ) 2 := by
        by_contra h
        exact hM (Finset.prod_eq_zero (Finset.mem_univ i) (hBS i _ h))
      have hSplit := radial_sum_of_weight x Y y hY hDomain hy g w hZero hWeight
      simp only [M, K, N, A, W] at hSplit ⊢
      rw [hSplit]
      simp_rw [← Finset.sum_mul, ← Finset.mul_sum]
      ring
    _ = _ := by
      rw [integral_const_mul, integral_finsetSum _ (fun j _ => hKI j)]
      unfold cubeRootBoxMellinTransform
      rw [div_eq_mul_inv (Real.log x.X : ℂ), mul_assoc]
      congr 1
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have hR (i : Fin k) := cubeRootProductRescale_pos i₀ (hs j) i
      have hf := productBox_integral_eq_rescaled_schwartz_mellin ν' B hB hBI hPos g x Y
        (cubeRootProductRescale i₀ (s j)) hY₀ hR (hK j) (β * A)
      rw [prod_cubeRootProductRescale] at hf
      have hV : β * A * s j = β * (A * s j) := mul_assoc _ _ _
      rw [hV] at hf
      change (∫ y, M y * K j y * E y * W y ∂Measure.pi ν') = _
      exact hf.trans (by
        unfold cubeRootBoxMellinTerm
        change _ * _ = ((2 * (Real.pi : ℂ)))⁻¹ * _
        rw [one_div]
        rfl)

end LeanGoldbach
