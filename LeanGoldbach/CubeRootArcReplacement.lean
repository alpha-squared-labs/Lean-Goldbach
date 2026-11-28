/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcBoxEstimates

/-! Replace the mixed reference by the all-continuous reference at modulus one. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ContDiff FourierTransform SchwartzMap

namespace LeanGoldbach

/-- The polynomial-height GRH bound gives a uniform bound with linear dependence
on the Mellin height by enlarging the auxiliary scale. -/
theorem norm_cubeRootLayerCenteredMellin_one_le_linear (hGRH : DirichletLZerosOnLine)
    (bounds : ℕ → ℝ) {η : ℝ} (hη : 0 < η) (hη₁ : η ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (j : ℕ) (Y cutoff t : ℝ) (w : ℝ → ℂ),
      0 < j → 4 ≤ Y → 2 * Y ≤ x.X * x.log ^ 2 → 0 < cutoff → SmoothBoxWeight bounds w →
      ‖cubeRootLayerCenteredMellin (1 : DirichletCharacter ℂ 1) x 1 j 1 Y cutoff w t‖ ≤
        C * x.X ^ η * Real.sqrt Y * (1 + |t|) := by
  obtain ⟨D, hD, hPrime⟩ := norm_cubeRootOrdinaryPrimeMellin_sub_principal hGRH bounds 5 η hη
  let K := max 1 (bounds 0) * Real.sqrt 2
  let C := max D K
  have hC : 0 < C := hD.trans_le (le_max_left _ _)
  refine ⟨C, hC, ?_⟩
  intro x j Y cutoff t w hj hY hTop hCut hw
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hY₀ : 0 < Y := by linarith only [hY]
  have hT : 1 ≤ 1 + |t| := le_add_of_nonneg_right (abs_nonneg _)
  by_cases hj₁ : j = 1
  · subst j
    rw [cubeRootLayerCenteredMellin, cubeRootLayerDiscreteMellin_eq_ordinary _ x _ hY₀ hTop hw,
      cubeRootLayerContinuousMellin_eq_prime x hY hTop hw, ite_eq_left rfl]
    let x' : Scale := ⟨x.X * (1 + |t|), x.two_le.trans (le_mul_of_one_le_right hX.le hT)⟩
    have hx' : x.X ≤ x'.X := le_mul_of_one_le_right hX.le hT
    have hx'₁ : 1 ≤ x'.X := hX₁.trans hx'
    have hXt : |t| ≤ x'.X :=
      (le_add_of_nonneg_left zero_le_one).trans
        (le_mul_of_one_le_left (zero_le_one.trans hT) hX₁)
    have hTpow : |t| ≤ x'.X ^ (5 : ℝ) := hXt.trans (by
      simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hx'₁ (by norm_num : (1 : ℝ) ≤ 5))
    have hYpow : Y ≤ x'.X ^ (5 : ℝ) := by
      have hXpow : x.X * x.log ^ 2 ≤ x.X ^ (5 : ℕ) := by
        simpa only [Nat.mul_zero, zero_add, pow_zero, one_mul] using cubeRootBoxRadialScale_le_power x 0
      have hY' : Y ≤ x.X * x.log ^ 2 := by linarith only [hTop, hY]
      exact (hY'.trans hXpow).trans (by simpa only [Real.rpow_ofNat] using pow_le_pow_left₀ hX.le hx' 5)
    have h :=
      hPrime x' 1 1 1 (1 : DirichletCharacter ℂ 1) Y cutoff t w (dvd_refl _) (dvd_refl _) (by decide)
        (by norm_num; linarith only [x'.two_le]) hY hYpow hCut hTpow hw
    simp only [ite_true] at h
    refine h.trans ?_
    have hηpow : x'.X ^ η ≤ x.X ^ η * (1 + |t|) := by
      change (x.X * (1 + |t|)) ^ η ≤ _
      rw [Real.mul_rpow hX.le (zero_le_one.trans hT)]
      have hT' := Real.rpow_le_rpow_of_exponent_le hT hη₁
      rw [Real.rpow_one] at hT'
      exact mul_le_mul_of_nonneg_left hT' (Real.rpow_nonneg hX.le _)
    calc
      _ ≤ C * (x.X ^ η * (1 + |t|)) * Real.sqrt Y :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul (le_max_left _ _) hηpow (Real.rpow_nonneg (hX.le.trans hx') _) hC.le)
          (Real.sqrt_nonneg _)
      _ = _ := by ring
  · have hj₂ : 2 ≤ j := by omega
    simp only [cubeRootLayerCenteredMellin, cubeRootLayerContinuousMellin, hj₁, false_and, ite_false,
      ite_self, sub_zero]
    refine (norm_cubeRootLayerDiscreteMellin_le_higher (1 : DirichletCharacter ℂ 1) x 1 hj₂ hY₀ cutoff t hw).trans ?_
    have hScale : K ≤ C * x.X ^ η :=
      (le_max_right _ _).trans (le_mul_of_one_le_right hC.le (Real.one_le_rpow hX₁ hη.le))
    exact (mul_le_mul_of_nonneg_right hScale (Real.sqrt_nonneg _)).trans (le_mul_of_one_le_right (by positivity) hT)

set_option maxHeartbeats 750000 in
/-- Decay in one coordinate controls the moment of the shifted product despite polynomial growth in the others. -/ private theorem cubeRootBoxShiftedProduct_moment {k : ℕ} (x : Scale) (r : Fin k → ℝ)
    (F : Fin k → ℝ → ℂ) (M : Fin k → ℝ) (m : ℕ) (iC : Fin k)
    (hF : ∀ i, Measurable (F i)) (hM : ∀ i, 0 ≤ M i)
    (hGrowth : ∀ i t, ‖F i t‖ ≤ M i * (1 + |t|) ^ m)
    (hDecay : ∀ t, ‖F iC t‖ ≤ M iC / (1 + |t|) ^ (m * k + 3))
    (z : EuclideanSpace ℝ (Fin k)) :
    let U := cubeRootBoxShiftedProduct x r F z
    Integrable (fun t : ℝ => (1 + |t|) * ‖U t‖) ∧
      (∫ t : ℝ, (1 + |t|) * ‖U t‖) ≤ Real.pi * (∏ i, M i) * (1 + 32 * ‖z‖) ^ (m * k + 1) := by
  let τ (i : Fin k) := logWindowMellinHeight x z i
  let R := 1 + 32 * ‖z‖
  let B (t : ℝ) := (∏ i, M i) * R ^ (m * k + 1) * (1 + (t + τ iC) ^ 2)⁻¹
  let U := cubeRootBoxShiftedProduct x r F z
  have hR : 1 ≤ R := le_add_of_nonneg_right (by positivity)
  have hM₀ : 0 ≤ ∏ i, M i := Finset.prod_nonneg (fun i _ => hM i)
  have hτ (i : Fin k) : |τ i| ≤ 16 * ‖z‖ := abs_logWindowMellinHeight_le_sixteen x z i
  have hMeas : Measurable U := by
    let a (t : ℝ) := (z, t)
    have ha : Measurable a := measurable_const.prodMk measurable_id
    simpa only [U, Function.comp_def, Function.uncurry, a] using
      (measurable_cubeRootBoxShiftedProduct x r hF).comp ha
  have hDom (t : ℝ) : (1 + |t|) * ‖U t‖ ≤ B t := by
    let p := 1 + |t + τ iC|
    let V := p * R
    let Q (i : Fin k) : ℝ := if i = iC then (p ^ (m * k + 3))⁻¹ else 1
    have hp : 1 ≤ p := le_add_of_nonneg_right (abs_nonneg _)
    have hp₀ : 0 < p := zero_lt_one.trans_le hp
    have hV : 1 ≤ V := one_le_mul_of_one_le_of_one_le hp hR
    have hArg (i : Fin k) : 1 + |t + τ i| ≤ V := by
      have h₁ := abs_sub (τ iC) (τ i)
      have h₂ := abs_sub (t + τ iC) (τ iC - τ i)
      rw [show t + τ iC - (τ iC - τ i) = t + τ i by ring] at h₂
      dsimp only [V, p, R]
      nlinarith only [h₁, h₂, hτ i, hτ iC, mul_nonneg (abs_nonneg (t + τ iC)) (norm_nonneg z)]
    have hT : 1 + |t| ≤ V := by
      have h := abs_sub (t + τ iC) (τ iC)
      rw [add_sub_cancel_right] at h
      dsimp only [V, p, R]
      nlinarith only [h, hτ iC, norm_nonneg z, mul_nonneg (abs_nonneg (t + τ iC)) (norm_nonneg z)]
    have hQ : (∏ i, Q i) = (p ^ (m * k + 3))⁻¹ := by
      rw [Finset.prod_eq_single_of_mem iC (Finset.mem_univ _) (fun i _ hi => by simp [Q, hi])]
      simp [Q]
    have hFactors (i : Fin k) : ‖F i (t + τ i)‖ ≤ M i * V ^ m * Q i := by
      by_cases h : i = iC
      · subst i
        simp only [Q, ite_true, ← div_eq_mul_inv]
        exact (hDecay _).trans (div_le_div_of_nonneg_right
          (le_mul_of_one_le_right (hM iC) (one_le_pow₀ hV)) (pow_nonneg hp₀.le _))
      · simp only [Q, ite_eq_right h, mul_one]
        exact (hGrowth i _).trans (mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (by positivity) (hArg i) _) (hM i))
    have hProduct : ‖U t‖ ≤ ((∏ i, M i) * V ^ (m * k)) / p ^ (m * k + 3) := by
      rw [show U = cubeRootBoxShiftedProduct x r F z from rfl, norm_cubeRootBoxShiftedProduct]
      refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => hFactors i)).trans_eq ?_
      simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, hQ,
        ← pow_mul, div_eq_mul_inv]
    calc
      _ ≤ V * (((∏ i, M i) * V ^ (m * k)) / p ^ (m * k + 3)) := by
        exact mul_le_mul hT hProduct (norm_nonneg _) (zero_le_one.trans hV)
      _ = ((∏ i, M i) * R ^ (m * k + 1)) / p ^ (2 : ℕ) := by
        rw [show m * k + 3 = (m * k + 1) + 2 by omega, pow_add]
        rw [show V * (((∏ i, M i) * V ^ (m * k)) / (p ^ (m * k + 1) * p ^ 2)) =
          ((∏ i, M i) * V ^ (m * k + 1)) / (p ^ (m * k + 1) * p ^ 2) by rw [pow_succ]; ring]
        dsimp only [V]
        rw [mul_pow]
        field_simp [hp₀.ne']
      _ ≤ B t := by
        dsimp only [B]
        rw [← div_eq_mul_inv]
        exact div_le_div_of_nonneg_left (by positivity) (by positivity)
          (by dsimp only [p]; nlinarith only [abs_nonneg (t + τ iC), sq_abs (t + τ iC)])
  let q (t : ℝ) := (1 + t ^ (2 : ℕ))⁻¹
  have hPres : MeasurePreserving (fun t : ℝ => t + τ iC) volume volume :=
    measurePreserving_add_right volume _
  have hq : Integrable q := integrable_inv_one_add_sq
  have hB : Integrable B :=
    (hPres.integrable_comp_of_integrable hq).const_mul _
  have hUB : Integrable (fun t : ℝ => (1 + |t|) * ‖U t‖) :=
    hB.mono' ((measurable_const.add measurable_abs).mul hMeas.norm).aestronglyMeasurable
      (Eventually.of_forall fun t => by
        rw [Real.norm_of_nonneg (by positivity)]
        exact hDom t)
  refine ⟨hUB, (integral_mono hUB hB hDom).trans_eq ?_⟩
  have hInt : (∫ t : ℝ, q (t + τ iC)) = Real.pi := by
    rw [hPres.integral_comp (MeasurableEquiv.addRight _).measurableEmbedding]
    exact integral_univ_inv_one_add_sq
  change (∫ t : ℝ, ((∏ i, M i) * R ^ (m * k + 1)) * q (t + τ iC)) = _
  rw [integral_const_mul, hInt]
  ring

set_option maxHeartbeats 800000 in
/-- One continuous coordinate absorbs polynomial Mellin growth of the other coordinates. -/
theorem norm_cubeRootBoxMellinTransform_le_of_growth_and_decay {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (m : ℕ) :
    ∃ K : ℝ, 0 < K ∧ ∀ (x : Scale) (r : Fin k → ℕ) (F : Fin k → ℝ → ℂ) (M : Fin k → ℝ),
      cubeRootBoxScalesValid x r → (∀ i, Measurable (F i)) →
      (∀ i, 0 ≤ M i) → (∀ i t, ‖F i t‖ ≤ M i * (1 + |t|) ^ m) →
      ∀ iC : Fin k, (∀ t, ‖F iC t‖ ≤ M iC / (1 + |t|) ^ (m * k + 3)) →
      ∀ β : ℝ, ‖cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G F β‖ ≤
        K * (∏ i, M i) * x.log / (1 + cubeRootBoxScale r * |β|) := by
  obtain ⟨bounds, hRad⟩ := cubeRootRadialKernel_has_bounds k
  obtain ⟨D, hD, hDec⟩ := fullMellinBox_decay_of_moment bounds
  let n := m * k + 1
  let W := ∫ z : EuclideanSpace ℝ (Fin k), (1 + ‖z‖) ^ n * ‖(𝓕 G) z‖
  have hW : 0 ≤ W := integral_nonneg (fun _ => by positivity)
  let S := Finset.range (2 * k + 1)
  let K₀ := 1 + D * Real.pi * (32 : ℝ) ^ n * W * (2 : ℝ) ^ k
  let K := (S.card : ℝ) * K₀
  have hK₀ : 0 < K₀ := by dsimp only [K₀]; positivity
  refine ⟨K, by dsimp only [K, S, Finset.card_range]; positivity, ?_⟩
  intro x r F M hr hF hM hGrowth iC hDecay β
  let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
  let P := cubeRootBoxScale r
  have hM₀ : 0 ≤ ∏ i, M i := Finset.prod_nonneg (fun i _ => hM i)
  have hTerm (h : ℕ) (hh : h ∈ S) :
      ‖cubeRootBoxMellinTerm x Y i₀ G h F β‖ ≤ K₀ * (∏ i, M i) / (1 + P * |β|) := by
    let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
    let A := P * s
    let a := cubeRootProductRescale i₀ s
    let ψ := cubeRootRadialKernel x A
    let U := cubeRootBoxShiftedProduct x a F
    let amp := logWindowFourierAmplitude G x (fun i => Y i * a i)
    let C := (D / (1 + |β * A|)) * (Real.pi * (∏ i, M i) * (32 : ℝ) ^ n)
    obtain ⟨hP, hA, hAP, _⟩ := cubeRootBoxRadialScale_bounds x r hr hh
    have hA₀ : 0 ≤ A := zero_le_one.trans hA
    have hP₀ : 0 ≤ P := zero_le_one.trans hP
    have hψ : SmoothBoxWeight bounds ψ :=
      hRad x A (((div_le_one (by positivity)).mpr (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))).trans hA)
    have hMeas (z : EuclideanSpace ℝ (Fin k)) : Measurable (U z) := by
      let p (t : ℝ) := (z, t)
      have hp : Measurable p := measurable_const.prodMk measurable_id
      simpa only [U, Function.uncurry, Function.comp_def, p] using
        (measurable_cubeRootBoxShiftedProduct x a hF).comp hp
    have hLocal (z : EuclideanSpace ℝ (Fin k)) :
        ‖fullMellinBox ψ (U z) (β * A)‖ ≤ C * (1 + ‖z‖) ^ n := by
      obtain ⟨hI, hMoment⟩ := cubeRootBoxShiftedProduct_moment x a F M m iC hF hM hGrowth hDecay z
      have hZ : (1 + 32 * ‖z‖) ^ n ≤ (32 : ℝ) ^ n * (1 + ‖z‖) ^ n := by
        rw [← mul_pow]
        exact pow_le_pow_left₀ (by positivity) (by linarith only [norm_nonneg z]) _
      calc
        _ ≤ (D / (1 + |β * A|)) * (∫ t : ℝ, (1 + |t|) * ‖U z t‖) := hDec ψ (U z) hψ (hMeas z) hI _
        _ ≤ (D / (1 + |β * A|)) * (Real.pi * (∏ i, M i) * (1 + 32 * ‖z‖) ^ n) :=
          mul_le_mul_of_nonneg_left hMoment (by positivity)
        _ ≤ (D / (1 + |β * A|)) * (Real.pi * (∏ i, M i) * ((32 : ℝ) ^ n * (1 + ‖z‖) ^ n)) := by gcongr
        _ = _ := by dsimp only [C]; ring
    have hAmp : ‖cubeRootBoxMellinTerm x Y i₀ G h F β‖ ≤ C * W := by
      change ‖∫ z, amp z * fullMellinBox ψ (U z) (β * A)‖ ≤ _
      refine (norm_integral_le_integral_norm _).trans ?_
      rw [← integral_const_mul]
      exact integral_mono_of_nonneg (Eventually.of_forall (fun _ => norm_nonneg _))
        ((integrable_logWindowFourier_moment G n).const_mul C)
        (Eventually.of_forall fun z => by
          dsimp only [amp]
          rw [norm_mul, norm_logWindowFourierAmplitude]
          exact (mul_le_mul_of_nonneg_left (hLocal z) (norm_nonneg _)).trans_eq (by ring))
    refine hAmp.trans ?_
    have hDen : 1 + P * |β| ≤ (2 : ℝ) ^ k * (1 + |β| * A) := by
      have hOne := one_le_pow₀ (n := k) (by norm_num : (1 : ℝ) ≤ 2)
      have hb := mul_le_mul_of_nonneg_right hAP (abs_nonneg β)
      nlinarith only [hOne, hb]
    calc
      _ = (D * Real.pi * (32 : ℝ) ^ n * W) * (∏ i, M i) / (1 + |β| * A) := by
        dsimp only [C]
        rw [abs_mul, abs_of_nonneg hA₀]
        ring
      _ ≤ (D * Real.pi * (32 : ℝ) ^ n * W) * (∏ i, M i) / ((1 + P * |β|) / (2 : ℝ) ^ k) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity)
        exact (div_le_iff₀ (by positivity)).mpr (hDen.trans_eq (mul_comm _ _))
      _ = (D * Real.pi * (32 : ℝ) ^ n * W * (2 : ℝ) ^ k) * (∏ i, M i) / (1 + P * |β|) := by
        rw [div_div_eq_mul_div]
        ring
      _ ≤ _ := by gcongr; exact le_add_of_nonneg_left zero_le_one
  unfold cubeRootBoxMellinTransform
  rw [norm_mul]
  have hSum := (norm_sum_le S (fun h => cubeRootBoxMellinTerm x Y i₀ G h F β)).trans
    (Finset.sum_le_sum (fun h hh => hTerm h hh))
  rw [Finset.sum_const, nsmul_eq_mul] at hSum
  exact (mul_le_mul (norm_cubeRootBoxMellinCoefficient_le x) hSum (norm_nonneg _)
    (zero_le_one.trans (one_le_arcScaleLog x))).trans_eq (by dsimp only [K]; ring)
/-- Expand the discrete-minus-continuous transform as a finite sum over nonempty sets of centred factors. -/
private theorem cubeRootBoxMellinTransform_mixed_sub_continuous {k : ℕ} (x : Scale)
    (Y : Fin k → ℝ) (hY : ∀ i, 1 ≤ Y i) (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (D C : Fin k → ℝ → ℂ) (hDMeas : ∀ i, Measurable (D i)) (hCMeas : ∀ i, Measurable (C i))
    (M : Fin k → ℝ) (hCD : ∀ i t, ‖D i t - C i t‖ ≤ M i) (hC : ∀ i t, ‖C i t‖ ≤ M i)
    (J : Finset (Fin k)) (β : ℝ) :
    cubeRootBoxMellinTransform x Y i₀ G (fun i => if i ∈ J then C i else D i) β -
        cubeRootBoxMellinTransform x Y i₀ G C β =
      ∑ K ∈ ((Finset.univ : Finset (Fin k)) \ J).powerset.erase ∅,
        cubeRootBoxMellinTransform x Y i₀ G (fun i t => if i ∈ K then D i t - C i t else C i t) β := by
  classical
  let U : Finset (Fin k) := Finset.univ
  let A := U \ J
  let E (i : Fin k) (t : ℝ) := D i t - C i t
  let R (i : Fin k) := if i ∈ J then C i else D i
  let F (K : Finset (Fin k)) (i : Fin k) (t : ℝ) := if i ∈ K then E i t else C i t
  let T (H : Fin k → ℝ → ℂ) := cubeRootBoxMellinTransform x Y i₀ G H β
  have hProd (K : Finset (Fin k)) (f g : Fin k → ℂ) :
      (∏ i, if i ∈ K then f i else g i) = (∏ i ∈ K, f i) * ∏ i ∈ U \ K, g i := by
    have hK : (U.filter fun i => i ∈ K) = K := by ext i; simp [U]
    have hDiff : (U.filter fun i => i ∉ K) = U \ K := by ext i; simp [U]
    change (∏ i ∈ U, if i ∈ K then f i else g i) = _
    rw [Finset.prod_ite, hK, hDiff]
  have hAlgo (t : Fin k → ℝ) : (∏ i, R i (t i)) = ∑ K ∈ A.powerset, (1 : ℂ) * ∏ i, F K i (t i) := by
    have hE : (∏ i ∈ A, D i (t i)) = ∏ i ∈ A, (E i (t i) + C i (t i)) :=
      Finset.prod_congr rfl (fun i _ => (sub_add_cancel _ _).symm)
    have hR (i : Fin k) : R i (t i) = if i ∈ J then C i (t i) else D i (t i) := by
      unfold R
      rw [ite_apply]
    calc
      (∏ i, R i (t i)) = (∏ i ∈ J, C i (t i)) * ∏ i ∈ A, D i (t i) :=
        (Finset.prod_congr rfl fun i _ => hR i).trans (hProd J (fun i => C i (t i)) (fun i => D i (t i)))
      _ = ∑ K ∈ A.powerset, (∏ i ∈ J, C i (t i)) *
          ((∏ i ∈ K, E i (t i)) * ∏ i ∈ A \ K, C i (t i)) := by
        rw [hE, Finset.prod_add, Finset.mul_sum]
      _ = _ := Finset.sum_congr rfl (fun K hK => ?_)
    have hF' : (∏ i, F K i (t i)) = (∏ i ∈ K, E i (t i)) * ∏ i ∈ U \ K, C i (t i) :=
      hProd K (fun i => E i (t i)) (fun i => C i (t i))
    have hSub := Finset.mem_powerset.mp hK
    have hDis : Disjoint J (A \ K) := Finset.disjoint_left.mpr (fun i hi hia =>
      (Finset.mem_sdiff.mp (Finset.mem_sdiff.mp hia).1).2 hi)
    have hParts : J ∪ (A \ K) = U \ K := by
      ext i
      simp only [A, Finset.mem_union, Finset.mem_sdiff]
      have hU : i ∈ U := Finset.mem_univ i
      have hKJ : i ∈ K → i ∉ J := fun hi => (Finset.mem_sdiff.mp (hSub hi)).2
      tauto
    have hRegroup : ((∏ i ∈ J, C i (t i)) * ∏ i ∈ A \ K, C i (t i)) = ∏ i ∈ U \ K, C i (t i) := by
      rw [← Finset.prod_union hDis, hParts]
    rw [hF', ← hRegroup]
    ring
  have hF (K : Finset (Fin k)) (i : Fin k) : Measurable (F K i) := by
    by_cases hi : i ∈ K
    · simp only [F, ite_eq_left hi]
      change Measurable (D i - C i)
      exact (hDMeas i).sub (hCMeas i)
    · simpa only [F, ite_eq_right hi] using hCMeas i
  have hBound (K : Finset (Fin k)) (i : Fin k) (t : ℝ) : ‖F K i t‖ ≤ M i := by
    by_cases hi : i ∈ K
    · simpa only [F, ite_eq_left hi] using hCD i t
    · simpa only [F, ite_eq_right hi] using hC i t
  have h := cubeRootBoxMellinTransform_finsetSum x Y hY i₀ G A.powerset (fun _ => 1)
    R F (fun K _ => hF K) M (fun K _ => hBound K) hAlgo β
  have hEmpty : (∅ : Finset (Fin k)) ∈ A.powerset := Finset.mem_powerset.mpr (Finset.empty_subset _)
  change T R = ∑ K ∈ A.powerset, (1 : ℂ) * T (F K) at h
  rw [← Finset.sum_erase_add _ _ hEmpty, one_mul] at h
  have hF₀ : F ∅ = C := funext (fun i => funext (fun t => by simp [F]))
  rw [hF₀] at h
  change T R - T C = ∑ K ∈ A.powerset.erase ∅, T (F K)
  rw [h, add_sub_cancel_right]
  simp only [one_mul]
/-- The alternating inclusion–exclusion sum over the nonempty subsets of a nonempty finite set is one. -/
private theorem sum_nonempty_powerset_sign {k : ℕ} (hk : 0 < k) :
    ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅, (-1 : ℂ) ^ (J.card + 1) = 1 := by
  let S := (Finset.univ : Finset (Fin k)).powerset
  have h := Finset.prod_sub (fun _ : Fin k => (1 : ℂ)) (fun _ => 1) Finset.univ
  simp only [sub_self, Finset.prod_const, Finset.card_univ, Fintype.card_fin, zero_pow hk.ne',
    one_pow, mul_one] at h
  change (0 : ℂ) = ∑ J ∈ S, (-1 : ℂ) ^ J.card at h
  rw [← Finset.sum_erase_add _ _ (Finset.mem_powerset.mpr (Finset.empty_subset Finset.univ)),
    Finset.card_empty, pow_zero] at h
  change (0 : ℂ) = (∑ J ∈ S.erase ∅, (-1 : ℂ) ^ J.card) + 1 at h
  change ∑ J ∈ S.erase ∅, (-1 : ℂ) ^ (J.card + 1) = 1
  simp_rw [pow_succ, mul_neg, mul_one, Finset.sum_neg_distrib]
  linear_combination h
/-- A mixed box term vanishes when the coordinate measures cannot meet its weight support. -/
theorem cubeRootWeightedBoxMixedTerm_zero_of_support {k : ℕ} (x : Scale) (q : ℕ)
    (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j r g : Fin k → ℕ) (J : Finset (Fin k)) (β : ℝ)
    (hCut : ∀ i, 0 < cutoff i) (hj : ∀ i, 0 < j i)
    (hZero : ∀ t : Fin k → ℝ, (∀ i, cutoff i < t i) → w t * cubeRootDyadicWeight r t = 0) :
    cubeRootWeightedBoxMixedTerm x q cutoff w j r g J β = 0 := by
  let ν := cubeRootTupleMixedCoordinate x q cutoff j g J
  let _ (i : Fin k) := sigmaFinite_cubeRootTupleMixedCoordinate x q cutoff j g J i
  have hAE : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i, cutoff i < t i :=
    Filter.eventually_all.mpr fun i => Measure.tendsto_eval_ae_ae.eventually
      (ae_cutoff_lt_cubeRootTupleMixedCoordinate x q cutoff j g J i (hCut i) (hj i))
  unfold cubeRootWeightedBoxMixedTerm
  calc
    _ = ∫ _ : Fin k → ℝ, (0 : ℂ) ∂Measure.pi ν :=
      integral_congr_ae (hAE.mono fun t ht => by simp [hZero t ht])
    _ = _ := integral_zero _ _
/-- Use the rough lower bound on the dyadic scale to turn a square-root estimate into a power saving against Y. -/
private theorem pow_roughness_sqrt_box_le (x : Scale) {ζ η Y : ℝ} (hη : η ≤ ζ / 8)
    (hY : 0 < Y) (hYζ : x.X ^ ζ ≤ 2 * Y) :
    x.X ^ η * Real.sqrt Y ≤ Real.sqrt 2 * x.X ^ (-3 * ζ / 8) * Y := by
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hSqrt : x.X ^ (ζ / 2) ≤ Real.sqrt 2 * Real.sqrt Y := by
    have h := Real.sqrt_le_sqrt hYζ
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_eq_rpow, ← Real.rpow_mul hX.le] at h
    simpa only [div_eq_mul_inv, one_div, one_mul] using h
  calc
    _ = x.X ^ (η - ζ / 2) * (x.X ^ (ζ / 2) * Real.sqrt Y) := by
      rw [← mul_assoc, ← Real.rpow_add hX, sub_add_cancel]
    _ ≤ x.X ^ (-3 * ζ / 8) * ((Real.sqrt 2 * Real.sqrt Y) * Real.sqrt Y) :=
      mul_le_mul (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hη]))
        (mul_le_mul_of_nonneg_right hSqrt (Real.sqrt_nonneg _)) (by positivity) (by positivity)
    _ = _ := by rw [mul_assoc (Real.sqrt 2), ← pow_two, Real.sq_sqrt hY.le]; ring
/-- Under GRH a centred coordinate gives a power saving in the mixed transform when another coordinate remains continuous. -/
private theorem norm_cubeRootBoxMellinTransform_centered_subset (hGRH : DirichletLZerosOnLine)
    {k : ℕ} (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (cutoff : Fin k → ℝ) (j r : Fin k → ℕ)
      (S : Finset (Fin k)) (iE iC : Fin k), iE ∈ S → iC ∉ S →
      cubeRootBoxScalesValid x r → (∀ i, x.X ^ ζ ≤ 2 * (2 : ℝ) ^ r i) →
      (∀ i, 0 < j i) → (∀ i, 1 < cutoff i) → ∀ β : ℝ,
      let Y (i : Fin k) := (2 : ℝ) ^ r i
      let F (i : Fin k) :=
        if i ∈ S then cubeRootLayerCenteredMellin (1 : DirichletCharacter ℂ 1) x 1 (j i) 1 (Y i) (cutoff i) smoothDyadicBox
        else cubeRootLayerContinuousMellin x (j i) 1 (Y i) (cutoff i) smoothDyadicBox
      ‖cubeRootBoxMellinTransform x Y i₀ G F β‖ ≤
        C * x.X ^ (-3 * ζ / 8) * cubeRootBoxScale r * x.log / (1 + cubeRootBoxScale r * |β|) := by
  classical
  let η := min (ζ / 8) 1
  have hη : 0 < η := lt_min (by positivity) zero_lt_one
  obtain ⟨bounds, hw⟩ := smoothDyadicBox_has_bounds
  obtain ⟨Dlin, hDlin, hLin⟩ := norm_cubeRootLayerCenteredMellin_one_le_linear hGRH bounds
    hη (min_le_right _ _)
  obtain ⟨Dmass, hDmass, hMass⟩ := norm_cubeRootLayerCenteredMellin_le_mass bounds
  obtain ⟨Ddec, hDdec, hDec⟩ := norm_cubeRootLayerContinuousMellin_le bounds (k + 3)
  obtain ⟨K, hK, hT⟩ := norm_cubeRootBoxMellinTransform_le_of_growth_and_decay i₀ G 1
  let A := max (max Dmass Ddec) (Dlin * Real.sqrt 2)
  have hA : 0 < A := hDmass.trans_le ((le_max_left _ _).trans (le_max_left _ _))
  refine ⟨K * A ^ k, by positivity, ?_⟩
  intro x cutoff j r S iE iC hiE hiC hr hYζ hj hCut β
  let Y (i : Fin k) := (2 : ℝ) ^ r i
  let E (i : Fin k) :=
    cubeRootLayerCenteredMellin (1 : DirichletCharacter ℂ 1) x 1 (j i) 1 (Y i) (cutoff i) smoothDyadicBox
  let D (i : Fin k) := cubeRootLayerContinuousMellin x (j i) 1 (Y i) (cutoff i) smoothDyadicBox
  let F (i : Fin k) := if i ∈ S then E i else D i
  let P := x.X ^ (-3 * ζ / 8)
  let Q (i : Fin k) := if i = iE then P else 1
  let M (i : Fin k) := A * Y i * Q i
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hP : 0 < P := Real.rpow_pos_of_pos hX _
  have hQ (i : Fin k) : 0 ≤ Q i := by unfold Q; split_ifs <;> positivity
  have hM (i : Fin k) : 0 ≤ M i := by dsimp only [M]; positivity
  have hY₀ (i : Fin k) : 0 < Y i := by dsimp only [Y]; positivity
  have hCut₀ (i : Fin k) : 0 < cutoff i := zero_lt_one.trans (hCut i)
  have hEMeas (i : Fin k) : Measurable (E i) :=
    measurable_cubeRootLayerCenteredMellin _ x _ _ _ (hY₀ i) (hCut i) hw.1.continuous.measurable
  have hDMeas (i : Fin k) : Measurable (D i) :=
    measurable_cubeRootLayerContinuousMellin x _ _ _ (hCut i) hw.1.continuous.measurable
  have hMeas (i : Fin k) : Measurable (F i) := by
    unfold F
    split_ifs
    · exact hEMeas i
    · exact hDMeas i
  have hEMass (i : Fin k) (t : ℝ) : ‖E i t‖ ≤ A * Y i := by
    have h := hMass x 1 1 (1 : DirichletCharacter ℂ 1) (j i) 1 (Y i) (cutoff i) t smoothDyadicBox
      (hj i) (by decide) (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw
    simp only [Nat.cast_one, div_one] at h
    exact h.trans (mul_le_mul_of_nonneg_right ((le_max_left _ _).trans (le_max_left _ _)) (hY₀ i).le)
  have hDFast (i : Fin k) (t : ℝ) : ‖D i t‖ ≤ A * Y i / (1 + |t|) ^ (k + 3) := by
    have h := hDec x (j i) 1 (Y i) (cutoff i) t smoothDyadicBox (by decide)
      (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw
    simp only [Nat.cast_one, one_mul] at h
    exact h.trans (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_max_left _ _)) (hY₀ i).le) (by positivity))
  have hDMass (i : Fin k) (t : ℝ) : ‖D i t‖ ≤ A * Y i :=
    (hDFast i t).trans (div_le_self (mul_nonneg hA.le (hY₀ i).le)
      (one_le_pow₀ (le_add_of_nonneg_right (abs_nonneg _))))
  have hELin (t : ℝ) : ‖E iE t‖ ≤ A * Y iE * P * (1 + |t|) := by
    have h := hLin x (j iE) (Y iE) (cutoff iE) t smoothDyadicBox (hj iE)
      (hr.1 iE).1 (hr.1 iE).2 (hCut₀ iE) hw
    refine h.trans ?_
    apply mul_le_mul_of_nonneg_right _ (by positivity : 0 ≤ 1 + |t|)
    rw [mul_assoc Dlin]
    calc
      _ ≤ Dlin * (Real.sqrt 2 * P * Y iE) := mul_le_mul_of_nonneg_left
        (pow_roughness_sqrt_box_le x (min_le_left _ _) (hY₀ iE) (hYζ iE)) hDlin.le
      _ = (Dlin * Real.sqrt 2) * (Y iE * P) := by ring
      _ ≤ A * (Y iE * P) := mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)
      _ = _ := by ring
  have hGrowth (i : Fin k) (t : ℝ) : ‖F i t‖ ≤ M i * (1 + |t|) ^ (1 : ℕ) := by
    by_cases hi : i = iE
    · subst i
      simpa only [F, ite_eq_left hiE, M, Q, ite_true, pow_one] using hELin t
    · have hh : ‖F i t‖ ≤ A * Y i := by
        unfold F
        split_ifs
        · exact hEMass i t
        · exact hDMass i t
      simp only [M, Q, ite_eq_right hi, mul_one, pow_one]
      exact hh.trans (le_mul_of_one_le_right (mul_nonneg hA.le (hY₀ i).le)
        (le_add_of_nonneg_right (abs_nonneg _)))
  have hcE : iC ≠ iE := fun hi => hiC (hi.symm ▸ hiE)
  have hFast (t : ℝ) : ‖F iC t‖ ≤ M iC / (1 + |t|) ^ (1 * k + 3) := by
    simpa only [F, ite_eq_right hiC, M, Q, ite_eq_right hcE, mul_one, one_mul] using hDFast iC t
  have hQProd : (∏ i, Q i) = P := by
    rw [Finset.prod_eq_single_of_mem iE (Finset.mem_univ _) (fun i _ hi => by simp [Q, hi])]
    simp [Q]
  have hMProd : (∏ i, M i) = A ^ k * cubeRootBoxScale r * P := by
    simp only [M, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, hQProd]
    rfl
  have h := hT x r F M hr hMeas hM hGrowth iC hFast β
  refine h.trans_eq ?_
  rw [hMProd]
  dsimp only [P]
  ring
/-- There are at most two to the kth power nonempty subsets of k coordinates. -/
private theorem card_powerset_erase_le {k : ℕ} (S : Finset (Fin k)) :
    (S.powerset.erase (∅ : Finset (Fin k))).card ≤ (2 : ℕ) ^ k := by
  refine (Finset.card_le_card (Finset.erase_subset _ _)).trans
    ((Finset.card_le_card (Finset.powerset_mono.mpr (Finset.subset_univ S))).trans_eq ?_)
  rw [Finset.card_powerset, Finset.card_univ, Fintype.card_fin]
/-- Trade decay at the box scale for decay at the ambient scale using the upper bound on the product scale. -/
theorem cubeRootBoxScale_div_decay_le {k : ℕ} (x : Scale) (r : Fin k → ℕ)
    (hr : cubeRootBoxScalesValid x r) (β : ℝ) :
    cubeRootBoxScale r / (1 + cubeRootBoxScale r * |β|) ≤
      (2 : ℝ) ^ k * (x.X * x.log ^ 2) / (1 + x.X * |β|) := by
  let P := cubeRootBoxScale r
  let U := (2 : ℝ) ^ k * (x.X * x.log ^ 2)
  have hX : 0 ≤ x.X := zero_le_two.trans x.two_le
  have hP : 0 ≤ P := Finset.prod_nonneg (fun _ _ => by positivity)
  have hU : x.X ≤ U := by
    calc
      _ ≤ x.X * x.log ^ 2 := le_mul_of_one_le_right hX (one_le_pow₀ (one_le_arcScaleLog x))
      _ ≤ U := le_mul_of_one_le_left (by positivity) (one_le_pow₀ (by norm_num))
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have h := mul_le_mul_of_nonneg_right hU (mul_nonneg hP (abs_nonneg β))
  change P * (1 + x.X * |β|) ≤ U * (1 + P * |β|)
  nlinarith only [h, hr.2]

set_option maxHeartbeats 1300000 in
/-- A modulus-one weighted box has a power-saving replacement by its full
continuous term. The latter vanishes for any nonordinary tuple shape. -/
theorem cubeRootWeightedBox_reference_one_sub_continuous (hGRH : DirichletLZerosOnLine)
    {k : ℕ} (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      ∀ (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ),
        (∀ i, 8 ≤ cutoff i) → (∀ i, x.X ^ ζ ≤ cutoff i) → (∀ i, 0 < j i) → CubeRootBoxWeight x G w →
        (k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) →
        ∀ β : ℝ,
          ‖cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) 1 β -
            cubeRootWeightedBoxMixedTerm x 1 cutoff w j r (fun _ => 1) Finset.univ β‖ ≤
              C * x.X ^ (1 - ζ / 4) / (1 + x.X * |β|) := by
  classical
  obtain ⟨D, hD, hTerm⟩ := norm_cubeRootBoxMellinTransform_centered_subset hGRH i₀ G hζ
  obtain ⟨L₀, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 3 (ζ / 8) (by positivity)
  obtain ⟨bounds, hw⟩ := smoothDyadicBox_has_bounds
  obtain ⟨B₁, hB₁, hCenterMass⟩ := norm_cubeRootLayerCenteredMellin_le_mass bounds
  obtain ⟨B₂, _, hContinuousMass⟩ := norm_cubeRootLayerContinuousMellin_le bounds 0
  let B := max B₁ B₂
  let U := (2 : ℝ) ^ k
  let X₀ := max 16 L₀
  let C := U ^ 3 * D
  refine ⟨C, X₀, by dsimp only [C, U]; positivity, (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x hx cutoff w j r hCut hRough hj hW hSingle β
  let Y (i : Fin k) := (2 : ℝ) ^ r i
  let P := cubeRootBoxScale r
  let g (i : Fin k) : ℕ := 1
  let S := (Finset.univ : Finset (Fin k)).powerset.erase ∅
  let Mix (J : Finset (Fin k)) := cubeRootWeightedBoxMixedTerm x 1 cutoff w j r g J β
  have hk : 0 < k := Nat.zero_lt_of_lt i₀.prop
  have h16 : 16 ≤ x.X := (le_max_left 16 L₀).trans hx
  have hCut' (i : Fin k) : 1 < cutoff i := (by norm_num : (1 : ℝ) < 8).trans_le (hCut i)
  have hCut₀ (i : Fin k) : 0 < cutoff i := zero_lt_one.trans (hCut' i)
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hP : 0 ≤ P := Finset.prod_nonneg (fun _ _ => by positivity)
  have hLg : 0 ≤ x.log := zero_le_one.trans (one_le_arcScaleLog x)
  have hRef :
      cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) 1 β =
        ∑ J ∈ S, (-1 : ℂ) ^ (J.card + 1) * Mix J := by
    have hGauss : gaussPrincipal 1 = 1 := by simp [gaussPrincipal]
    rw [cubeRootWeightedTupleReference_at_small_modulus x cutoff j _ le_rfl (fun i => by
      simpa only [Nat.cast_one] using (hCut' i).le) β, hGauss, one_mul]
    rfl
  change ‖cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) 1 β -
    Mix Finset.univ‖ ≤ _
  by_cases hSupport : cubeRootBoxScalesValid x r ∧ ∀ i, x.X ^ ζ ≤ 2 * Y i
  · obtain ⟨hr, hYζ⟩ := hSupport
    let E (i : Fin k) :=
      cubeRootLayerCenteredMellin (1 : DirichletCharacter ℂ 1) x 1 (j i) 1 (Y i) (cutoff i) smoothDyadicBox
    let D₁ (i : Fin k) :=
      cubeRootLayerDiscreteMellin (1 : DirichletCharacter ℂ 1) x 1 (j i) 1 (Y i) (cutoff i) smoothDyadicBox
    let C₁ (i : Fin k) := cubeRootLayerContinuousMellin x (j i) 1 (Y i) (cutoff i) smoothDyadicBox
    let T (F : Fin k → ℝ → ℂ) := cubeRootBoxMellinTransform x Y i₀ G F β
    let M₀ := D * x.X ^ (-3 * ζ / 8) * P * x.log / (1 + P * |β|)
    have hM₀ : 0 ≤ M₀ := by dsimp only [M₀]; positivity
    have hU : 0 ≤ U := by dsimp only [U]; positivity
    have hg : g ∈ roughGcdLayers 1 k := by
      refine Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => ?_), ?_⟩
      · exact Nat.mem_divisors.mpr ⟨by simp [g], by decide⟩
      · simp [g]
    have hgQ : 1 / (∏ i, g i) = 1 := by simp [g]
    let _ : NeZero (1 / (∏ i, g i)) := ⟨by rw [hgQ]; decide⟩
    have hDE (i : Fin k) (t : ℝ) : D₁ i t - C₁ i t = E i t := by
      simp only [D₁, C₁, E, cubeRootLayerCenteredMellin, ite_true]
    have hMixed (J : Finset (Fin k)) : Mix J = T (fun i => if i ∈ J then C₁ i else D₁ i) := by
      unfold Mix T
      rw [cubeRootWeightedBoxMixedTerm_eq_mellin x 1 cutoff hCut' w j r g hg J i₀ G hW]
      congr 1
      funext i
      by_cases hi : i ∈ J
      · simp only [cubeRootBoxMixedMellin, ite_eq_left hi, C₁, cubeRootBoxContinuousMellin, g, Y]
      · simp only [cubeRootBoxMixedMellin, ite_eq_right hi, D₁, cubeRootBoxDiscreteMellin,
          roughGcdPrefix, g, Finset.prod_const_one, Nat.div_one, Y]
        rw [hgQ]
    have hFull : Mix Finset.univ = T C₁ := by
      rw [hMixed]
      congr 1
      funext i
      simp
    have hY₀ (i : Fin k) : 0 < Y i := by dsimp only [Y]; positivity
    have hDMeas (i : Fin k) : Measurable (D₁ i) :=
      measurable_cubeRootLayerDiscreteMellin _ x _ _ _ (hY₀ i) _ smoothDyadicBox
    have hCMeas (i : Fin k) : Measurable (C₁ i) :=
      measurable_cubeRootLayerContinuousMellin x _ _ _ (hCut' i) hw.1.continuous.measurable
    have hCD (i : Fin k) (t : ℝ) : ‖D₁ i t - C₁ i t‖ ≤ B * Y i := by
      rw [hDE]
      have h := hCenterMass x 1 1 (1 : DirichletCharacter ℂ 1) (j i) 1 (Y i) (cutoff i) t smoothDyadicBox
        (hj i) (by decide) (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw
      simp only [Nat.cast_one, div_one] at h
      exact h.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (hY₀ i).le)
    have hCM (i : Fin k) (t : ℝ) : ‖C₁ i t‖ ≤ B * Y i := by
      have h := hContinuousMass x (j i) 1 (Y i) (cutoff i) t smoothDyadicBox (by decide)
        (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw
      simp only [Nat.cast_one, pow_zero, mul_one, div_one] at h
      exact h.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (hY₀ i).le)
    have hJ (J : Finset (Fin k)) (hJ : J ∈ S) : ‖Mix J - Mix Finset.univ‖ ≤ U * M₀ := by
      rw [hFull, hMixed]
      have hAlg := cubeRootBoxMellinTransform_mixed_sub_continuous x Y
        (fun i => one_le_pow₀ (by norm_num)) i₀ G D₁ C₁ hDMeas hCMeas (fun i => B * Y i) hCD hCM J β
      change T (fun i => if i ∈ J then C₁ i else D₁ i) - T C₁ =
        ∑ K ∈ ((Finset.univ : Finset (Fin k)) \ J).powerset.erase ∅,
          T (fun i t => if i ∈ K then D₁ i t - C₁ i t else C₁ i t) at hAlg
      rw [hAlg]
      let I := ((Finset.univ : Finset (Fin k)) \ J).powerset.erase ∅
      have hBound (K : Finset (Fin k)) (hK : K ∈ I) :
          ‖T (fun i t => if i ∈ K then D₁ i t - C₁ i t else C₁ i t)‖ ≤ M₀ := by
        have hK' := Finset.mem_erase.mp hK
        obtain ⟨iE, hiE⟩ := Finset.nonempty_iff_ne_empty.mpr hK'.1
        obtain ⟨iC, hiC⟩ := Finset.nonempty_iff_ne_empty.mpr (Finset.mem_erase.mp hJ).1
        have hiCK : iC ∉ K := fun h => (Finset.mem_sdiff.mp (Finset.mem_powerset.mp hK'.2 h)).2 hiC
        have hF : (fun i t => if i ∈ K then D₁ i t - C₁ i t else C₁ i t) =
            fun i => if i ∈ K then E i else C₁ i := by
          funext i t
          by_cases hi : i ∈ K <;> simp [hi, hDE]
        rw [hF]
        exact hTerm x cutoff j r K iE iC hiE hiCK hr hYζ hj hCut' β
      have hCard : (I.card : ℝ) ≤ U := by
        change (((Finset.univ \ J).powerset.erase ∅).card : ℝ) ≤ (2 : ℝ) ^ k
        exact_mod_cast card_powerset_erase_le (Finset.univ \ J)
      change ‖∑ K ∈ I, T (fun i t => if i ∈ K then D₁ i t - C₁ i t else C₁ i t)‖ ≤ _
      calc
        _ ≤ ∑ _ ∈ I, M₀ := (norm_sum_le I _).trans (Finset.sum_le_sum hBound)
        _ = (I.card : ℝ) * M₀ := by rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ _ := mul_le_mul_of_nonneg_right hCard hM₀
    rw [hRef]
    have hCombine :
        (∑ J ∈ S, (-1 : ℂ) ^ (J.card + 1) * Mix J) - Mix Finset.univ =
          ∑ J ∈ S, (-1 : ℂ) ^ (J.card + 1) * (Mix J - Mix Finset.univ) := by
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, sum_nonempty_powerset_sign hk, one_mul, S]
    rw [hCombine]
    have hB : (S.card : ℝ) ≤ U := by
      change (((Finset.univ : Finset (Fin k)).powerset.erase ∅).card : ℝ) ≤ (2 : ℝ) ^ k
      exact_mod_cast card_powerset_erase_le (Finset.univ : Finset (Fin k))
    calc
      _ ≤ ∑ _ ∈ S, U * M₀ :=
        (norm_sum_le S _).trans (Finset.sum_le_sum fun J hJS => by
          simpa only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul] using hJ J hJS)
      _ ≤ U ^ 2 * M₀ := by
        rw [Finset.sum_const, nsmul_eq_mul, pow_two, mul_assoc]
        exact mul_le_mul_of_nonneg_right hB (mul_nonneg hU hM₀)
      _ = U ^ 2 * D * x.X ^ (-3 * ζ / 8) * x.log * (P / (1 + P * |β|)) := by dsimp only [M₀]; ring
      _ ≤ U ^ 2 * D * x.X ^ (-3 * ζ / 8) * x.log * (U * (x.X * x.log ^ 2) / (1 + x.X * |β|)) :=
        mul_le_mul_of_nonneg_left (cubeRootBoxScale_div_decay_le x r hr β) (by positivity)
      _ = C * x.X ^ (-3 * ζ / 8) * x.X * x.log ^ (3 : ℕ) / (1 + x.X * |β|) := by dsimp only [C]; ring
      _ ≤ C * x.X ^ (-3 * ζ / 8) * x.X * x.X ^ (ζ / 8) / (1 + x.X * |β|) := by
        gcongr
        exact hLog x ((le_max_right 16 L₀).trans hx)
      _ = _ := by
        rw [show 1 - ζ / 4 = (-3 * ζ / 8) + (1 + ζ / 8) by ring, Real.rpow_add hX,
          Real.rpow_add hX, Real.rpow_one]
        ring
  · have hZero (J : Finset (Fin k)) : Mix J = 0 := by
      apply cubeRootWeightedBoxMixedTerm_zero_of_support x 1 cutoff w j r g J β hCut₀ hj
      intro t ht
      by_contra hn
      obtain ⟨hw₀, hd₀⟩ := mul_ne_zero_iff.mp hn
      have hP' : (∏ i, t i) ≤ x.X * x.log ^ 2 := le_of_not_gt (fun h => hw₀ (hW.zero_of_product_lt _ h))
      have hEight (i : Fin k) : 8 < t i := (hCut i).trans_lt (ht i)
      have hOne (i : Fin k) : 1 ≤ t i := by linarith only [hEight i]
      exact hSupport ⟨cubeRootBoxScalesValid_of_nonzero x hk h16 hEight hd₀ hP'
          (fun hk => hSingle hk t hOne hw₀),
        fun i => (hRough i).trans ((ht i).le.trans (cubeRootDyadicWeight_coordinate_range hd₀ i).2)⟩
    simp only [hRef, hZero, mul_zero, Finset.sum_const_zero, sub_self, norm_zero]
    positivity
/-- A box weight is continuous on its defining coordinate rectangle. -/
theorem CubeRootBoxWeight.continuousOn {k : ℕ} {x : Scale} {G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)}
    {w : (Fin k → ℝ) → ℝ} (hw : CubeRootBoxWeight x G w) :
    ContinuousOn w (Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)) := by
  let S := Set.univ.pi fun _ : Fin k => Set.Icc 1 (x.X * x.log ^ 2)
  let n (t : Fin k → ℝ) := ∏ i, t i
  have hN : Continuous n := continuous_finsetProd _ (fun i _ => continuous_apply i)
  have ho (t : Fin k → ℝ) (ht : t ∈ S) (i : Fin k) : 0 < t i :=
    zero_lt_one.trans_le ((Set.mem_univ_pi.mp ht i).1)
  have hL : ContinuousOn (fun t => Real.log (n t)) S :=
    Real.continuousOn_log.comp hN.continuousOn (fun t ht => (Finset.prod_pos (fun i _ => ho t ht i)).ne')
  have hD : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hP : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hRad : ContinuousOn (fun t => ((Real.log (n t) * x.damping (n t) * roughProductWindow x (n t) : ℝ) : ℂ)) S :=
    Complex.continuous_ofReal.comp_continuousOn ((hL.mul (hD.comp hN).continuousOn).mul (hP.comp hN).continuousOn)
  have hθ (i : Fin k) : ContinuousOn (fun t : Fin k → ℝ => roughAtomScale x (t i)) S := by
    unfold roughAtomScale
    exact (Real.continuousOn_log.comp (continuous_apply i).continuousOn (fun t ht => (ho t ht i).ne')).div_const _
  have hZ : ContinuousOn (fun t : Fin k → ℝ => WithLp.toLp 2 (fun i => roughAtomScale x (t i))) S :=
    (EuclideanSpace.equiv (Fin k) ℝ).symm.continuous.comp_continuousOn (continuousOn_pi.mpr hθ)
  refine (Complex.continuous_re.comp_continuousOn (hRad.mul (G.continuous.comp_continuousOn hZ))).congr ?_
  intro t ht
  simpa only [Complex.ofReal_re, Function.comp_def, Pi.mul_apply, n] using
    congrArg Complex.re (hw.eq_on_range t (Set.mem_univ_pi.mp ht))
/-- Replacing every coordinate by its continuous measure recovers the continuous tuple integral for unit exponents and zero otherwise. -/
theorem integral_cubeRootFullCoordinate_eq_continuous {k : ℕ} (x : Scale) (cutoff : Fin k → ℝ)
    (j : Fin k → ℕ) (w : (Fin k → ℝ) → ℝ) (β : ℝ) :
    (∫ t : Fin k → ℝ, (w t : ℂ) * e (β * ∏ i, t i)
      ∂Measure.pi (cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ)) =
      if ∀ i, j i = 1 then cubeRootContinuousTupleReference x cutoff w β else 0 := by
  classical
  let ν := cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ
  let _ (i : Fin k) := sigmaFinite_cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ i
  change (∫ t : Fin k → ℝ, (w t : ℂ) * e (β * ∏ i, t i) ∂Measure.pi ν) = _
  by_cases hj : ∀ i, j i = 1
  · have hν : ν = fun i => groupedContinuousCoordinate x (cutoff i) := by
      funext i
      simp [ν, cubeRootTupleMixedCoordinate, hj i]
    rw [ite_eq_left hj, cubeRootContinuousTupleReference, hν]
  · obtain ⟨i, hi⟩ := not_forall.mp hj
    have hν : ν i = 0 := by simp [ν, cubeRootTupleMixedCoordinate, hi]
    have hPi : Measure.pi ν = 0 := by
      apply Measure.measure_univ_eq_zero.mp
      rw [Measure.pi_univ]
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [hν]; simp)
    rw [ite_eq_right hj, hPi, integral_zero_measure]
/-- Under GRH approximate the modulus-one tuple reference by its all-prime continuous term with a uniform frequency-dependent saving. -/
theorem cubeRootWeightedTuple_reference_one_sub_continuous (hGRH : DirichletLZerosOnLine)
    {k : ℕ} (i₀ : Fin k) (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      ∀ (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j : Fin k → ℕ),
        (∀ i, 8 ≤ cutoff i) → (∀ i, x.X ^ ζ ≤ cutoff i) → (∀ i, 0 < j i) →
        (hw : CubeRootBoxWeight x G w) → Measurable w →
        (k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) →
        ∀ β : ℝ,
          ‖cubeRootWeightedTupleReference x cutoff j w 1 β -
            (if ∀ i, j i = 1 then cubeRootContinuousTupleReference x cutoff w β else 0)‖ ≤
              C * x.X ^ (1 - ζ / 8) / (1 + x.X * |β|) := by
  classical
  obtain ⟨C, Y₀, hC, hY₀, hBox⟩ := cubeRootWeightedBox_reference_one_sub_continuous hGRH i₀ G hζ
  obtain ⟨L₀, _, hLog⟩ := Scale.eventually_log_pow_le_rpow k (ζ / 8) (by positivity)
  let A := 3 / Real.log 2 + 2
  have hA : 0 < A := by dsimp only [A]; positivity
  refine ⟨A ^ k * C, max Y₀ L₀, by positivity, hY₀.trans (le_max_left _ _), ?_⟩
  intro x hx cutoff w j hCut hRough hj hW hMeas hSingle β
  let ν := cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ
  let hCut' (i : Fin k) : 1 < cutoff i := (by norm_num : (1 : ℝ) < 8).trans_le (hCut i)
  let _ (i : Fin k) : IsFiniteMeasure (ν i) :=
    finite_cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ i (hCut' i)
  have hν (i : Fin k) : ∀ᵐ t ∂ν i, 1 ≤ t :=
    ae_one_le_cubeRootTupleMixedCoordinate x 1 cutoff j (fun _ => 1) Finset.univ i
  have hPi : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i, 1 ≤ t i :=
    Filter.eventually_all.mpr fun i => Measure.tendsto_eval_ae_ae.eventually (hν i)
  have hFull :
      (if ∀ i, j i = 1 then cubeRootContinuousTupleReference x cutoff w β else 0) =
        ∑ r ∈ cubeRootDyadicBoxes x k,
          cubeRootWeightedBoxMixedTerm x 1 cutoff w j r (fun _ => 1) Finset.univ β := by
    rw [← integral_cubeRootFullCoordinate_eq_continuous, integral_cubeRootTuple_eq_sum_dyadic x (Measure.pi ν)
      w β hPi hMeas hW.continuousOn hW.zero_of_product_lt]
    rfl
  rw [cubeRootWeightedTupleReference_eq_sum_dyadic x cutoff j 1 w β hCut' hMeas hW.continuousOn
    hW.zero_of_product_lt, hFull, ← Finset.sum_sub_distrib]
  let W := C * x.X ^ (1 - ζ / 4) / (1 + x.X * |β|)
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLog₀ : 0 ≤ x.log := zero_le_one.trans (one_le_arcScaleLog x)
  have hW₀ : 0 ≤ W := by dsimp only [W]; positivity
  calc
    _ ≤ ∑ _ ∈ cubeRootDyadicBoxes x k, W := (norm_sum_le _ _).trans (Finset.sum_le_sum fun r _ =>
      hBox x ((le_max_left Y₀ L₀).trans hx) cutoff w j r hCut hRough hj hW hSingle β)
    _ ≤ (A * x.log) ^ k * W := by
      rw [Finset.sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (card_cubeRootDyadicBoxes_le x k) hW₀
    _ = (A ^ k * C) * x.X ^ (1 - ζ / 4) * x.log ^ k / (1 + x.X * |β|) := by rw [mul_pow]; dsimp only [W]; ring
    _ ≤ (A ^ k * C) * x.X ^ (1 - ζ / 4) * x.X ^ (ζ / 8) / (1 + x.X * |β|) := by
      gcongr
      exact hLog x ((le_max_right Y₀ L₀).trans hx)
    _ = _ := by
      rw [show 1 - ζ / 8 = (1 - ζ / 4) + ζ / 8 by ring, Real.rpow_add hX]
      ring

attribute [local irreducible] groupedMaxAtoms
/-- The vector of unit exponents is allowed when the arity satisfies the exponent budget. -/
private theorem roughExponents_one_mem {k A : ℕ} (hk : 1 ≤ k) (hA : k ≤ A) :
    (fun _ : Fin k => 1) ∈ roughExponents k A := by
  refine Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => Finset.mem_Icc.mpr ⟨le_rfl, hk.trans hA⟩), ?_⟩
  simpa using hA
/-- Sum the modulus-one approximation over a finite family of weighted tuples, retaining only the all-prime continuous terms. -/
private theorem cubeRootWeightedFamily_reference_one_sub_continuous (hGRH : DirichletLZerosOnLine)
    {τ : ℕ → Type*} (S : ∀ k, Finset (τ k))
    (G : ∀ k : ℕ, (Fin k → ℕ) → τ k → 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (cutoff : ∀ k : ℕ, τ k → Scale → Fin k → ℝ)
    (w : ∀ k : ℕ, (Fin k → ℕ) → τ k → Scale → (Fin k → ℝ) → ℝ)
    {ζ : ℝ} (hζ : 0 < ζ)
    (hRough : ∀ x k a i, x.X ^ ζ ≤ cutoff k a x i)
    (hWeight : ∀ x k j a, CubeRootBoxWeight x (G k j a) (w k j a x))
    (hMeas : ∀ x k j a, Measurable (w k j a x))
    (hSingle : ∀ x k j a, a ∈ S k → k = 1 →
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      ‖(∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ S k,
            cubeRootWeightedTupleReference x (cutoff k a x) j (w k j a x) 1 β) -
        (∑ k ∈ Icc 1 groupedMaxAtoms, ∑ a ∈ S k,
            cubeRootContinuousTupleReference x (cutoff k a x) (w k (fun _ => 1) a x) β)‖ ≤
          C * x.X ^ (1 - ζ / 8) / (1 + x.X * |β|) := by
  classical
  let T := (Finset.Icc 1 groupedMaxAtoms).sigma (fun k => (roughExponents k groupedMaxAtoms).product (S k))
  have hData (s : T) := cubeRootWeightedTuple_reference_one_sub_continuous hGRH
    (⟨0, (Finset.mem_Icc.mp (Finset.mem_sigma.mp s.property).1).1⟩ : Fin s.val.1)
    (G s.val.1 s.val.2.1 s.val.2.2) hζ
  choose C X₀ hC hX₀ hArc using hData
  let Z := (8 : ℝ) ^ ζ⁻¹
  let Cmax := 1 + ∑ s ∈ T.attach, C s
  let Xmax := max Z (2 + ∑ s : T, X₀ s)
  have hCmax : 0 < Cmax :=
    zero_lt_one.trans_le (le_add_of_nonneg_right (Finset.sum_nonneg fun s _ => (hC s).le))
  have hXmax : 2 ≤ Xmax :=
    (le_add_of_nonneg_right (Finset.sum_nonneg fun s _ => zero_le_two.trans (hX₀ s))).trans (le_max_right _ _)
  refine ⟨Cmax, Xmax, hCmax, hXmax, ?_⟩
  intro x hx β
  let R (s : Σ k : ℕ, (Fin k → ℕ) × τ k) :=
    cubeRootWeightedTupleReference x (cutoff s.1 s.2.2 x) s.2.1 (w s.1 s.2.1 s.2.2 x) 1 β
  let L (s : Σ k : ℕ, (Fin k → ℕ) × τ k) :=
    if ∀ i, s.2.1 i = 1 then cubeRootContinuousTupleReference x (cutoff s.1 s.2.2 x) (w s.1 s.2.1 s.2.2 x) β else 0
  have hR :
      (∑ s ∈ T, R s) = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ S k,
        cubeRootWeightedTupleReference x (cutoff k a x) j (w k j a x) 1 β := by
    simp only [T, Finset.sum_sigma, R]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_product (roughExponents k groupedMaxAtoms) (S k) _
  have hL :
      (∑ s ∈ T, L s) = ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ a ∈ S k,
        cubeRootContinuousTupleReference x (cutoff k a x) (w k (fun _ => 1) a x) β := by
    simp only [T, Finset.sum_sigma, L]
    refine Finset.sum_congr rfl (fun k hk => ?_)
    obtain ⟨hk₁, hk₂⟩ := Finset.mem_Icc.mp hk
    calc
      _ = ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ S k,
          if ∀ i, j i = 1 then cubeRootContinuousTupleReference x (cutoff k a x) (w k j a x) β else 0 :=
        Finset.sum_product (roughExponents k groupedMaxAtoms) (S k) _
      _ = _ := by
        rw [Finset.sum_eq_single_of_mem (fun _ => 1) (roughExponents_one_mem hk₁ hk₂)]
        · simp
        · intro j _ hj
          have hNot : ¬ ∀ i, j i = 1 := fun h => hj (funext h)
          simp [hNot]
  have hEight : 8 ≤ x.X ^ ζ := by
    rw [← Real.rpow_inv_rpow (by norm_num : (0 : ℝ) ≤ 8) hζ.ne']
    exact Real.rpow_le_rpow (by positivity) ((le_max_left _ _).trans hx) hζ.le
  have hBox (s : T) :
      ‖R s.val - L s.val‖ ≤ C s * x.X ^ (1 - ζ / 8) / (1 + x.X * |β|) := by
    have hX' : X₀ s ≤ Xmax :=
      ((Finset.single_le_sum (fun l _ => zero_le_two.trans (hX₀ l)) (Finset.mem_univ s)).trans
        (le_add_of_nonneg_left zero_le_two)).trans (le_max_right _ _)
    have hs := Finset.mem_product.mp (Finset.mem_sigma.mp s.property).2
    have hj (i : Fin s.val.1) : 0 < s.val.2.1 i :=
      (Finset.mem_Icc.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hs.1).1 i)).1
    exact hArc s x (hX'.trans hx) (cutoff s.val.1 s.val.2.2 x) (w s.val.1 s.val.2.1 s.val.2.2 x) s.val.2.1
      (fun i => hEight.trans (hRough x s.val.1 s.val.2.2 i)) (hRough x s.val.1 s.val.2.2) hj
      (hWeight x s.val.1 s.val.2.1 s.val.2.2) (hMeas x s.val.1 s.val.2.1 s.val.2.2)
      (hSingle x s.val.1 s.val.2.1 s.val.2.2 hs.2) β
  rw [← hR, ← hL, ← Finset.sum_sub_distrib, ← Finset.sum_attach T]
  have hX : 0 < x.X := by linarith only [x.two_le]
  calc
    _ ≤ ∑ s ∈ T.attach, C s * x.X ^ (1 - ζ / 8) / (1 + x.X * |β|) :=
      (norm_sum_le _ _).trans (Finset.sum_le_sum fun s _ => hBox s)
    _ = (∑ s ∈ T.attach, C s) * x.X ^ (1 - ζ / 8) / (1 + x.X * |β|) := by
      simp only [div_eq_mul_inv, Finset.sum_mul]
    _ ≤ _ := by
      gcongr
      exact le_add_of_nonneg_left (by norm_num)

variable {c : CubeRootCase}
/-- Under GRH the modulus-one logarithmic reference differs from the continuous reference by a power-saving term with frequency decay. -/
theorem cubeRootLogReference_one_sub_continuous (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      ‖cubeRootLogReference x p 1 β - cubeRootLogContinuousReference x p β‖ ≤
        C * x.X ^ (1 - p.roughExponent / 8) / (1 + x.X * |β|) := by
  let G (k : ℕ) (_j : Fin k → ℕ) (_a : Unit) :=
    logWindowSchwartz (cubeRootLogWindow p (k := k)) (contDiff_cubeRootLogWindow p k)
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (k : ℕ) (_j : Fin k → ℕ) (_a : Unit) (x : Scale) := cubeRootLogTupleWeight x p (k := k)
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) : CubeRootBoxWeight x (G k j a) (w k j a x) :=
    ⟨fun t ht => cubeRootLogTupleWeight_eq_zero_of_product_ge x p t ht.le,
      cubeRootLogTupleWeight_eq_logWindowSchwartz x p⟩
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootLogTupleWeight_fin_one_support x p
  obtain ⟨C, X₀, hC, hX₀, hBox⟩ := cubeRootWeightedFamily_reference_one_sub_continuous hGRH
    (fun _ => (Finset.univ : Finset Unit)) G cutoff w p.roughExponent_pos
    (fun _ _ _ _ => le_rfl) hWeight (fun x k _ _ => measurable_cubeRootLogTupleWeight x p k)
    (fun x k j a _ => hSingle x k j a)
  refine ⟨C, X₀, hC, hX₀, fun x hx β => ?_⟩
  have hR : cubeRootLogReference x p 1 β =
      ∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
        cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j (cubeRootLogTupleWeight x p) 1 β := rfl
  have hL : cubeRootLogContinuousReference x p β =
      ∑ k ∈ Finset.Icc 1 groupedMaxAtoms,
        cubeRootContinuousTupleReference x (fun _ : Fin k => x.X ^ p.roughExponent) (cubeRootLogTupleWeight x p) β := rfl
  rw [hR, hL]
  simpa [cutoff, w] using hBox x hx β
/-- The smooth windowed reference at modulus one admits the same continuous approximation under GRH. -/
theorem cubeRootWindowReference_one_sub_continuous (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c)
    (part : RoughLogPart) (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hWindow : ∀ k j, ContDiff ℝ ∞ (window k j)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      ‖cubeRootWindowReference x p part window 1 β - cubeRootWindowContinuousReference x p part window β‖ ≤
        C * x.X ^ (1 - p.roughExponent / 8) / (1 + x.X * |β|) := by
  let G (k : ℕ) (j : Fin k → ℕ) (_a : Unit) :=
    logWindowSchwartz (cubeRootPartLogWindow p part (window k j))
      (contDiff_cubeRootPartLogWindow p part (window k j) (hWindow k j))
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (k : ℕ) (j : Fin k → ℕ) (_a : Unit) (x : Scale) := cubeRootWindowTupleWeight x p part window j
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) : CubeRootBoxWeight x (G k j a) (w k j a x) := by
    refine ⟨?_, cubeRootPartTupleWeight_mul_eq_logWindowSchwartz x p part (window k j) (hWindow k j)⟩
    intro t ht
    simp [w, cubeRootWindowTupleWeight, cubeRootPartTupleWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootWindowTupleWeight_fin_one_support x p part window j
  obtain ⟨C, X₀, hC, hX₀, hBox⟩ := cubeRootWeightedFamily_reference_one_sub_continuous hGRH
    (fun _ => (Finset.univ : Finset Unit)) G cutoff w p.roughExponent_pos (fun _ _ _ _ => le_rfl) hWeight
    (fun x k j _ => measurable_cubeRootWindowTupleWeight x p part j (hWindow k j).continuous.measurable)
    (fun x k j a _ => hSingle x k j a)
  exact ⟨C, X₀, hC, hX₀, fun x hx β => by
    simpa [cutoff, w, cubeRootWindowReference, cubeRootWindowContinuousReference] using hBox x hx β⟩
/-- The modulus-one marked reference is approximated under GRH by its continuous compensation reference. -/
theorem cubeRootMarkedReference_one_sub_continuous (hGRH : DirichletLZerosOnLine) (p : CubeRootParameters c)
    (z : ℝ) (hz : p.roughExponent ≤ z) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hMark : ∀ k I, ContDiff ℝ ∞ (mark k I)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
      ‖cubeRootMarkedReference x p z mark 1 β - cubeRootMarkedContinuousReference x p z mark β‖ ≤
        C * x.X ^ (1 - p.roughExponent / 8) / (1 + x.X * |β|) := by
  let G (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) :=
    logWindowSchwartz (fun θ => cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p mark I j θ /
      (k.factorial : ℝ)) (((contDiff_cubeRootDeletionProduct p k).mul
        (contDiff_cubeRootMarkedMultiplier p mark I j (hMark k I))).div_const _)
  let cutoff (k : ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedCutoff x p z I
  let w (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedTupleWeight x p mark I j
  have hRough (x : Scale) (k : ℕ) (I : Finset (Fin k)) (i : Fin k) : x.X ^ p.roughExponent ≤ cutoff k I x i := by
    apply Real.rpow_le_rpow_of_exponent_le (by linarith only [x.two_le])
    split_ifs
    · exact le_rfl
    · exact hz
  have hWeight (x : Scale) (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k)) : CubeRootBoxWeight x (G k j I) (w k j I x) := by
    refine ⟨?_, cubeRootMarkedTupleWeight_eq_logWindowSchwartz x p mark I j (hMark k I)⟩
    intro t ht
    simp [w, cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (j : Fin k → ℕ) (I : Finset (Fin k))
      (hI : I ∈ groupedMarkSets k .compensation) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k j I x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    have h := groupedMarkSets_compensation_two_le hI
    omega
  exact cubeRootWeightedFamily_reference_one_sub_continuous hGRH (fun k => groupedMarkSets k .compensation)
    G cutoff w p.roughExponent_pos hRough hWeight
    (fun x k j I => measurable_cubeRootMarkedTupleWeight x p I j (hMark k I).continuous.measurable) hSingle

end LeanGoldbach
