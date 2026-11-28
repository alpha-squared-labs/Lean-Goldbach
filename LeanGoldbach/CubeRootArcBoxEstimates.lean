/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcExpansion

/-! Pointwise and mean-square estimates after radial and Mellin truncation. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped FourierTransform SchwartzMap

namespace LeanGoldbach
/-- The logarithmic scale factor is at least one. -/
theorem one_le_arcScaleLog (x : Scale) : 1 ≤ x.log := by
  calc
    1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith [x.two_le])
/-- Bound the radial scale on each of the finitely many radial bands associated with a valid box. -/
theorem cubeRootBoxRadialScale_bounds {k : ℕ} (x : Scale) (r : Fin k → ℕ)
    (hr : cubeRootBoxScalesValid x r) {h : ℕ} (hh : h ∈ Finset.range (2 * k + 1)) :
    let A := cubeRootBoxScale r * ((2 : ℝ) ^ h / (2 : ℝ) ^ k)
    1 ≤ cubeRootBoxScale r ∧ 1 ≤ A ∧ cubeRootBoxScale r ≤ (2 : ℝ) ^ k * A ∧
      A ≤ (4 : ℝ) ^ k * (x.X * x.log ^ 2) := by
  let Y (i : Fin k) := (2 : ℝ) ^ r i
  let P := cubeRootBoxScale r
  let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
  let A := P * s
  have hP : (4 : ℝ) ^ k ≤ P := by
    simpa only [P, cubeRootBoxScale, Finset.prod_const, Finset.card_univ, Fintype.card_fin] using
      (Finset.prod_le_prod₀ (s := (Finset.univ : Finset (Fin k))) (f := fun _ => (4 : ℝ)) (g := Y)
        (fun _ _ => by norm_num) (fun i _ => (hr.1 i).1))
  have hP1 : 1 ≤ P := (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 4)).trans hP
  have hs₀ : 0 < s := by dsimp only [s]; positivity
  have hs₁ : 1 ≤ (2 : ℝ) ^ k * s := by
    have hEq : (2 : ℝ) ^ k * s = (2 : ℝ) ^ h := by dsimp only [s]; field_simp
    rw [hEq]
    exact one_le_pow₀ (by norm_num)
  have hs₂ : s ≤ (2 : ℝ) ^ k := by
    apply (div_le_iff₀ (by positivity : 0 < (2 : ℝ) ^ k)).mpr
    rw [← pow_add]
    apply pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2)
    exact (Nat.le_of_lt_succ (Finset.mem_range.mp hh)).trans_eq (by omega)
  change 1 ≤ P ∧ 1 ≤ A ∧ P ≤ (2 : ℝ) ^ k * A ∧ A ≤ (4 : ℝ) ^ k * (x.X * x.log ^ 2)
  refine ⟨hP1, ?_, ?_, ?_⟩
  · calc
      1 ≤ (2 : ℝ) ^ k := one_le_pow₀ (by norm_num)
      _ = (4 : ℝ) ^ k / (2 : ℝ) ^ k := by rw [← div_pow]; norm_num
      _ ≤ P / (2 : ℝ) ^ k := div_le_div_of_nonneg_right hP (by positivity)
      _ = P * ((2 : ℝ) ^ k)⁻¹ := by rw [div_eq_mul_inv]
      _ ≤ A := mul_le_mul_of_nonneg_left
        ((inv_le_iff_one_le_mul₀ (by positivity : 0 < (2 : ℝ) ^ k)).mpr
          (by simpa only [mul_comm s] using hs₁)) (zero_le_one.trans hP1)
  · simpa only [A, mul_left_comm ((2 : ℝ) ^ k) P s] using
      le_mul_of_one_le_right (zero_le_one.trans hP1) hs₁
  · calc
      A ≤ ((2 : ℝ) ^ k * (x.X * x.log ^ 2)) * (2 : ℝ) ^ k :=
        mul_le_mul hr.2 hs₂ hs₀.le (mul_nonneg (by positivity)
          (mul_nonneg (by linarith only [x.two_le]) (sq_nonneg _)))
      _ = _ := by rw [mul_right_comm, ← mul_pow]; norm_num
/-- Control the logarithmic radial scale by a fixed power of X depending on the arity. -/
theorem cubeRootBoxRadialScale_le_power (x : Scale) (k : ℕ) :
    (4 : ℝ) ^ k * (x.X * x.log ^ 2) ≤ x.X ^ (2 * k + 5) := by
  have hX : 0 ≤ x.X := zero_le_two.trans x.two_le
  have hL : x.log ≤ 2 * x.X := Real.log_le_self (by positivity)
  have hL₀ : 0 ≤ x.log := zero_le_one.trans (one_le_arcScaleLog x)
  calc
    _ ≤ (4 : ℝ) ^ k * (x.X * (2 * x.X) ^ (2 : ℕ)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ hL₀ hL 2) hX) (by positivity)
    _ = (4 : ℝ) ^ (k + 1) * x.X ^ (3 : ℕ) := by rw [pow_succ]; ring
    _ ≤ (x.X ^ (2 : ℕ)) ^ (k + 1) * x.X ^ (3 : ℕ) :=
      mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num)
        (by nlinarith only [x.two_le, sq_nonneg (x.X - 2)]) _) (by positivity)
    _ = _ := by rw [← pow_mul, ← pow_add]; congr 1
/-- Cauchy–Schwarz bounds the square of a finite complex sum by its cardinality times the sum of squares. -/
theorem norm_finsetSum_sq_le {ι : Type*} (S : Finset ι) (F : ι → ℂ) :
    ‖∑ i ∈ S, F i‖ ^ 2 ≤ (S.card : ℝ) * ∑ i ∈ S, ‖F i‖ ^ 2 :=
  (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le S F) 2).trans sq_sum_le_card_mul_sum_sq
/-- Integrating the finite-sum square bound over a set costs its number of summands when each squared norm is integrable there. -/
theorem integral_norm_finsetSum_sq_le {ι : Type*} (S : Finset ι) (F : ι → ℝ → ℂ) (I : Set ℝ)
    (hF : ∀ i ∈ S, IntegrableOn (fun β => ‖F i β‖ ^ 2) I) :
    (∫ β in I, ‖∑ i ∈ S, F i β‖ ^ 2) ≤ (S.card : ℝ) * ∑ i ∈ S, ∫ β in I, ‖F i β‖ ^ 2 := by
  rw [← integral_finsetSum S hF, ← integral_const_mul]
  exact integral_mono_of_nonneg (Eventually.of_forall fun _ => sq_nonneg _)
    ((integrable_finsetSum S hF).const_mul _) (Eventually.of_forall fun β => norm_finsetSum_sq_le S (fun i => F i β))

/-- A global size bound and a square-root bound up to polynomial Mellin height give pointwise and integrated square bounds for one dyadic term on each frequency band. -/
private theorem cubeRootBoxMellinTerm_bandBounds {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) {η C : ℝ} (hη : 0 < η) (hC : 0 < C) :
    ∃ K : ℝ, 0 < K ∧ ∀ (x : Scale) (r : Fin k → ℕ) (F : Fin k → ℝ → ℂ),
      cubeRootBoxScalesValid x r → (∀ i, Measurable (F i)) →
      (∀ i t, ‖F i t‖ ≤ C * (2 : ℝ) ^ r i) →
      (∀ i t, |t| ≤ x.X ^ (((2 * k + 13 : ℕ) : ℝ) + η) →
        ‖F i t‖ ≤ C * x.X ^ η * Real.sqrt ((2 : ℝ) ^ r i)) →
      ∀ h ∈ Finset.range (2 * k + 1), ∀ H : ℝ, 1 ≤ H →
        let f := cubeRootBoxMellinTerm x (fun i => (2 : ℝ) ^ r i) i₀ G h F
        let R := x.X ^ η
        Measurable f ∧ IntegrableOn (fun β => ‖f β‖ ^ 2) (arcBand x H) ∧
        (∀ β ∈ arcBand x H, ‖f β‖ ^ 2 ≤ K * x.X * R ^ (2 * k + 1) * H * x.log ^ 4) ∧
        (∫ β in arcBand x H, ‖f β‖ ^ 2) ≤ K * R ^ (2 * k + 1) * H * x.log ^ 2 := by
  obtain ⟨N, hN⟩ := exists_nat_ge (((2 * k + 5 : ℕ) : ℝ) / η)
  have hNη := (div_le_iff₀ hη).mp hN
  obtain ⟨bounds, hRad⟩ := cubeRootRadialKernel_has_bounds k
  obtain ⟨D, hD, hMellin⟩ := fullMellinBox_schwartz_point_and_meanSquare bounds N N
  let L := ∫ z : EuclideanSpace ℝ (Fin k), ‖(𝓕 G) z‖
  let W := ∫ z : EuclideanSpace ℝ (Fin k), (1 + ‖z‖) ^ N * ‖(𝓕 G) z‖
  have hL : 0 ≤ L := integral_nonneg (fun _ => norm_nonneg _)
  have hW : 0 ≤ W := integral_nonneg (fun _ => by positivity)
  let P := C ^ k
  let K₀ := 1 + D * L * (2 * P ^ 2 * L + 2 * P ^ 2 * W)
  let K := K₀ * (2 : ℝ) ^ k * (64 * (1 + 2 * (4 : ℝ) ^ k))
  have hK₀ : 0 < K₀ := by dsimp only [K₀]; positivity
  refine ⟨K, by dsimp only [K]; positivity, ?_⟩
  intro x r F hr hF hMass hHead h hh H hH
  let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
  let Yprod := cubeRootBoxScale r
  let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
  let A := Yprod * s
  let V := min A (2 * H * A / x.X)
  let R := x.X ^ η
  let T := 64 * (1 + V) * R
  let M := P * Yprod
  let B := P * R ^ k * Real.sqrt Yprod
  let tail := W / (1 + R) ^ N
  let ψ := cubeRootRadialKernel x A
  let S := cubeRootProductRescale i₀ s
  let U := cubeRootBoxShiftedProduct x S F
  let amp := logWindowFourierAmplitude G x (fun i => Y i * S i)
  let f (v : ℝ) := ∫ z : EuclideanSpace ℝ (Fin k), amp z * fullMellinBox ψ (U z) v
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith only [x.two_le]
  have hR : 1 ≤ R := Real.one_le_rpow hX₁ hη.le
  have hLog := one_le_arcScaleLog x
  have hLog₂ : 1 ≤ x.log ^ (2 : ℕ) := one_le_pow₀ hLog
  obtain ⟨hYprod, hA, hAcomp, hAmax⟩ := cubeRootBoxRadialScale_bounds x r hr hh
  have hA₀ : 0 < A := zero_lt_one.trans_le hA
  have hV : 0 ≤ V := le_min hA₀.le (div_nonneg
    (mul_nonneg (by linarith only [hH]) hA₀.le) hX.le)
  have hVmax : V ≤ A := min_le_left _ _
  have hT₀ : 0 < T := by dsimp only [T]; positivity
  have hTR : R ≤ T := by
    dsimp only [T]
    exact le_mul_of_one_le_left (zero_le_one.trans hR) (by linarith only [hV])
  have hVT : V ≤ T := by
    dsimp only [T]
    have h : 1 + V ≤ 64 * (1 + V) := by linarith only [hV]
    exact (le_add_of_nonneg_left zero_le_one).trans
      (h.trans (le_mul_of_one_le_right (by positivity) hR))
  have hTbound : 16 * Real.pi * (1 + V) ≤ T := by
    dsimp only [T]
    exact (mul_le_mul_of_nonneg_right (by linarith only [Real.pi_lt_four]) (by positivity)).trans
      (le_mul_of_one_le_right (by positivity) hR)
  have hTmax : T ≤ (64 * (1 + 2 * (4 : ℝ) ^ k)) * R * H * x.log ^ 2 := by
    have hVmax' : V ≤ 2 * H * (4 : ℝ) ^ k * x.log ^ 2 := by
      refine (min_le_right _ _).trans ?_
      calc
        2 * H * A / x.X ≤ 2 * H * ((4 : ℝ) ^ k * (x.X * x.log ^ 2)) / x.X :=
          div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hAmax (by positivity)) hX.le
        _ = _ := by field_simp
    have hOne : 1 ≤ H * x.log ^ (2 : ℕ) := one_le_mul_of_one_le_of_one_le hH hLog₂
    have h' : 1 + V ≤ (1 + 2 * (4 : ℝ) ^ k) * (H * x.log ^ 2) := by linarith only [hVmax', hOne]
    calc
      T ≤ 64 * ((1 + 2 * (4 : ℝ) ^ k) * (H * x.log ^ 2)) * R := by dsimp only [T]; gcongr
      _ = _ := by ring
  have hApolynomial := hAmax.trans (cubeRootBoxRadialScale_le_power x k)
  have hYpolynomial : Yprod ≤ x.X ^ (2 * k + 5) := by
    refine hr.2.trans ((mul_le_mul_of_nonneg_right ?_ (mul_nonneg hX.le (sq_nonneg _))).trans
      (cubeRootBoxRadialScale_le_power x k))
    exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have hShift (z : EuclideanSpace ℝ (Fin k)) (hz : ‖z‖ ≤ R) (t : ℝ) (ht : t ∈ Set.Icc (-T) T) (i : Fin k) :
      |t + logWindowMellinHeight x z i| ≤ x.X ^ (((2 * k + 13 : ℕ) : ℝ) + η) := by
    have hτ := (abs_logWindowMellinHeight_le_sixteen x z i).trans
      (mul_le_mul_of_nonneg_left hz (by norm_num))
    have ht₀ := abs_le.mpr ht
    have hConst : (144 : ℝ) ≤ x.X ^ (8 : ℕ) :=
      (by norm_num : (144 : ℝ) ≤ 2 ^ (8 : ℕ)).trans (pow_le_pow_left₀ zero_le_two x.two_le 8)
    have hT' : T + 16 * R ≤ 144 * A * R := by
      dsimp only [T]
      have h : 64 * (1 + V) + 16 ≤ 144 * A := by linarith only [hVmax, hA]
      nlinarith only [mul_le_mul_of_nonneg_right h (zero_le_one.trans hR)]
    calc
      _ ≤ T + 16 * R := (abs_add_le _ _).trans (add_le_add ht₀ hτ)
      _ ≤ 144 * A * R := hT'
      _ ≤ x.X ^ (8 : ℕ) * x.X ^ (2 * k + 5) * R := by gcongr
      _ = _ := by
        rw [← pow_add, show 8 + (2 * k + 5) = 2 * k + 13 by omega, Real.rpow_add hX, Real.rpow_natCast]
  have hUR (z : EuclideanSpace ℝ (Fin k)) (hz : ‖z‖ ≤ R) (t : ℝ) (ht : t ∈ Set.Icc (-T) T) :
      ‖U z t‖ ≤ B := by
    rw [show U = cubeRootBoxShiftedProduct x S F from rfl, norm_cubeRootBoxShiftedProduct]
    refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _)
      (fun i _ => hHead i _ (hShift z hz t ht i))).trans_eq ?_
    simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, B, P]
    rw [← Real.sqrt_prod _ (fun i _ => by positivity)]
    rfl
  have hUAll (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) : ‖U z t‖ ≤ M := by
    rw [show U = cubeRootBoxShiftedProduct x S F from rfl, norm_cubeRootBoxShiftedProduct]
    exact (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => hMass i _)).trans_eq (by
      simp only [M, P, Yprod, cubeRootBoxScale, Finset.prod_mul_distrib, Finset.prod_const,
        Finset.card_univ, Fintype.card_fin])
  have hU := measurable_cubeRootBoxShiftedProduct x S hF
  have hψ : SmoothBoxWeight bounds ψ :=
    hRad x A ((div_le_one (by positivity)).mpr (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2)) |>.trans hA)
  have hFMeas : Measurable f := by
    have h := measurable_fullMellinBox_parameters hψ.1.continuous.measurable hU
    let p (a : ℝ × EuclideanSpace ℝ (Fin k)) := (a.2, a.1)
    have hp : Measurable p := measurable_snd.prodMk measurable_fst
    exact (((continuous_logWindowFourierAmplitude G x _).measurable.comp measurable_snd).mul (h.comp hp))
      |>.stronglyMeasurable.integral_prod_right' |>.measurable
  have hP : 0 < P := by dsimp only [P]; positivity
  have hYP := zero_le_one.trans hYprod
  obtain ⟨hPoint, hMean⟩ := hMellin G x (fun i => Y i * S i) ψ U B M T V R hψ hU
    (by dsimp only [B]; positivity) (by dsimp only [M]; positivity) hV (zero_le_one.trans hR) hTbound hUR hUAll
  change (∀ v ∈ Set.Icc (-V) V, ‖f v‖ ^ 2 ≤ _) at hPoint
  change (∫ v in Set.Icc (-V) V, ‖f v‖ ^ 2) ≤ _ at hMean
  have hNpower : Yprod ≤ R ^ N := by
    rw [← Real.rpow_mul_natCast hX.le]
    rw [← Real.rpow_natCast] at hYpolynomial
    exact hYpolynomial.trans (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hNη]))
  have hMT : (M / T ^ N) ^ (2 : ℕ) ≤ P ^ (2 : ℕ) := by
    apply pow_le_pow_left₀ (by dsimp only [M]; positivity)
    apply (div_le_iff₀ (pow_pos hT₀ _)).mpr
    exact mul_le_mul_of_nonneg_left (hNpower.trans (pow_le_pow_left₀ (zero_le_one.trans hR) hTR _)) hP.le
  have hNpower' : Yprod ≤ (1 + R) ^ N :=
    hNpower.trans (pow_le_pow_left₀ (zero_le_one.trans hR) (le_add_of_nonneg_left zero_le_one) _)
  have hTail : 0 ≤ tail := by dsimp only [tail]; positivity
  have hTail' : tail ≤ W := by
    exact (div_le_iff₀ (pow_pos (by positivity : 0 < 1 + R) _)).mpr
      (le_mul_of_one_le_right hW (one_le_pow₀ (by linarith only [hR])))
  have hMtail : M ^ 2 * tail ≤ P ^ 2 * Yprod * W := by
    calc
      _ = (P ^ 2 * Yprod * W) * (Yprod / (1 + R) ^ N) := by dsimp only [M, tail]; ring
      _ ≤ (P ^ 2 * Yprod * W) * 1 := mul_le_mul_of_nonneg_left
        ((div_le_one (pow_pos (by positivity : 0 < 1 + R) _)).mpr hNpower') (by positivity)
      _ = _ := mul_one _
  have hBsq : B ^ 2 = P ^ 2 * R ^ (2 * k) * Yprod := by
    dsimp only [B]
    rw [mul_pow, Real.sq_sqrt hYP, mul_pow, ← pow_mul R k 2, Nat.mul_comm k 2]
  have hSmall : P ^ 2 ≤ P ^ 2 * R ^ (2 * k) * Yprod :=
    (le_mul_of_one_le_right (sq_nonneg _) (one_le_pow₀ hR)).trans
      (le_mul_of_one_le_right (by positivity) hYprod)
  have hWide (b : ℝ) (hb : 0 ≤ b) (hbT : b ≤ T) :
      D * L * ((B ^ 2 * T + b * (M / T ^ N) ^ 2) * L + (M ^ 2 * T + b * (M / T ^ N) ^ 2) * tail) ≤
        K₀ * Yprod * R ^ (2 * k) * T := by
    have hFirst : B ^ 2 * T + b * (M / T ^ N) ^ 2 ≤ 2 * P ^ 2 * R ^ (2 * k) * Yprod * T := by
      rw [hBsq]
      have h := mul_le_mul hbT (hMT.trans hSmall) (sq_nonneg _) hT₀.le
      nlinarith only [h]
    have hTw : P ^ 2 * W ≤ P ^ 2 * Yprod * W :=
      mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (sq_nonneg _) hYprod) hW
    have hSecond : (M ^ 2 * T + b * (M / T ^ N) ^ 2) * tail ≤ 2 * P ^ 2 * Yprod * W * T := by
      have h := mul_le_mul (mul_le_mul hbT hMT (sq_nonneg _) hT₀.le) hTail' hTail (by positivity)
      have h' := mul_le_mul_of_nonneg_left hTw hT₀.le
      have h'' := mul_le_mul_of_nonneg_right hMtail hT₀.le
      nlinarith only [h, h', h'']
    have hSecond' :
        (M ^ 2 * T + b * (M / T ^ N) ^ 2) * tail ≤ 2 * P ^ 2 * R ^ (2 * k) * Yprod * W * T := by
      refine hSecond.trans ?_
      have h := le_mul_of_one_le_right
        (by positivity : 0 ≤ 2 * P ^ 2 * Yprod * W * T) (one_le_pow₀ (n := 2 * k) hR)
      nlinarith only [h]
    calc
      _ ≤ D * L * ((2 * P ^ 2 * R ^ (2 * k) * Yprod * T) * L +
          2 * P ^ 2 * R ^ (2 * k) * Yprod * W * T) :=
        mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_right hFirst hL) hSecond') (by positivity)
      _ ≤ _ := by dsimp only [K₀]; nlinarith only [show 0 ≤ Yprod * R ^ (2 * k) * T by positivity]
  have hPoint' (v : ℝ) (hv : v ∈ Set.Icc (-V) V) : ‖f v‖ ^ 2 ≤ K₀ * Yprod * R ^ (2 * k) * T :=
    (hPoint v hv).trans (by simpa only [one_mul] using hWide 1 zero_le_one (hR.trans hTR))
  have hMean' := hMean.trans (hWide V hV hVT)
  have hFI : IntegrableOn (fun v => ‖f v‖ ^ 2) (Set.Icc (-V) V) :=
    IntegrableOn.of_bound measure_Icc_lt_top (hFMeas.norm.pow_const _).aestronglyMeasurable
      (K₀ * Yprod * R ^ (2 * k) * T)
      ((ae_restrict_mem measurableSet_Icc).mono fun v hv => by
        rw [Real.norm_of_nonneg (sq_nonneg _)]
        exact hPoint' v hv)
  change Measurable (fun β => f (β * A)) ∧
    IntegrableOn (fun β => ‖f (β * A)‖ ^ 2) (arcBand x H) ∧
    (∀ β ∈ arcBand x H, ‖f (β * A)‖ ^ 2 ≤ K * x.X * R ^ (2 * k + 1) * H * x.log ^ 4) ∧
    (∫ β in arcBand x H, ‖f (β * A)‖ ^ 2) ≤ K * R ^ (2 * k + 1) * H * x.log ^ 2
  have hfβ : Measurable (fun β => f (β * A)) := hFMeas.comp (measurable_id.mul_const _)
  have hPt (β : ℝ) (hβ : β ∈ arcBand x H) : ‖f (β * A)‖ ^ 2 ≤ K * x.X * R ^ (2 * k + 1) * H * x.log ^ 4 := by
    refine (hPoint' _ (mem_arcBand_scaled_Icc x hA₀.le hβ)).trans ?_
    calc
      _ ≤ K₀ * ((2 : ℝ) ^ k * (x.X * x.log ^ 2)) * R ^ (2 * k) *
          ((64 * (1 + 2 * (4 : ℝ) ^ k)) * R * H * x.log ^ 2) := by gcongr; exact hr.2
      _ = _ := by dsimp only [K]; rw [pow_succ]; ring
  have hFinite : volume (arcBand x H) < ⊤ :=
    (measure_mono (show arcBand x H ⊆ Set.Icc (-1 : ℝ) 1 from fun _ hβ => abs_le.mp hβ.1)).trans_lt
      measure_Icc_lt_top
  refine ⟨hfβ, IntegrableOn.of_bound hFinite (hfβ.norm.pow_const _).aestronglyMeasurable _
    ((ae_restrict_mem (measurableSet_arcBand x H)).mono fun β hβ => by
      rw [Real.norm_of_nonneg (sq_nonneg _)]
      exact hPt β hβ), hPt, ?_⟩
  refine (integral_arcBand_norm_sq_scaled_le x hA₀ f hFI).trans
    ((div_le_div_of_nonneg_right hMean' hA₀.le).trans ?_)
  calc
    _ ≤ (K₀ * ((2 : ℝ) ^ k * A) * R ^ (2 * k) *
        ((64 * (1 + 2 * (4 : ℝ) ^ k)) * R * H * x.log ^ 2)) / A := by gcongr
    _ = _ := by dsimp only [K]; rw [pow_succ]; field_simp [hA₀.ne']; ring
/-- Bound the normalization coefficient in the box Mellin transform by the logarithmic scale factor. -/
theorem norm_cubeRootBoxMellinCoefficient_le (x : Scale) :
    ‖(Real.log x.X : ℂ) / (2 * (Real.pi : ℂ))‖ ≤ x.log := by
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hL : 0 ≤ Real.log x.X := Real.log_nonneg (by linarith only [x.two_le])
  have hπ : 0 < Real.pi := Real.pi_pos
  have hL' : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith only [hX])
  rw [norm_div, norm_mul, Complex.norm_of_nonneg hL, Complex.norm_of_nonneg hπ.le]
  norm_num only [Complex.norm_ofNat]
  exact (div_le_self hL (by linarith only [Real.pi_gt_three])).trans hL'
/-- Pointwise and mean-square estimates on each height band for a box transform with controlled coordinate factors. -/
theorem cubeRootBoxMellinTransform_bandBounds {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) {η C : ℝ} (hη : 0 < η) (hC : 0 < C) :
    ∃ K X₀ : ℝ, 0 < K ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (r : Fin k → ℕ) (F : Fin k → ℝ → ℂ),
      X₀ ≤ x.X → cubeRootBoxScalesValid x r → (∀ i, Measurable (F i)) →
      (∀ i t, ‖F i t‖ ≤ C * (2 : ℝ) ^ r i) →
      (∀ i t, |t| ≤ x.X ^ (((2 * k + 13 : ℕ) : ℝ) + η) →
        ‖F i t‖ ≤ C * x.X ^ η * Real.sqrt ((2 : ℝ) ^ r i)) →
      ∀ H : ℝ, 1 ≤ H →
        let f := cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G F
        let γ := (2 * (k : ℝ) + 2) * η
        Measurable f ∧ IntegrableOn (fun β => ‖f β‖ ^ 2) (arcBand x H) ∧
        (∀ β ∈ arcBand x H, ‖f β‖ ^ 2 ≤ K * x.X ^ (1 + γ) * H) ∧
        (∫ β in arcBand x H, ‖f β‖ ^ 2) ≤ K * x.X ^ γ * H := by
  obtain ⟨K, hK, hTerm⟩ := cubeRootBoxMellinTerm_bandBounds i₀ G hη hC
  obtain ⟨X₀, hX₀, hLog⟩ := Scale.eventually_log_pow_le_rpow 6 η hη
  let S := Finset.range (2 * k + 1)
  let D := (S.card : ℝ) ^ 2 * K
  have hD : 0 < D := by
    dsimp only [D, S, Finset.card_range]
    positivity
  refine ⟨D, X₀, hD, hX₀, ?_⟩
  intro x r F hx hr hF hMass hHead H hH
  let a := (Real.log x.X : ℂ) / (2 * (Real.pi : ℂ))
  let R := x.X ^ η
  let γ := (2 * (k : ℝ) + 2) * η
  let f (h : ℕ) := cubeRootBoxMellinTerm x (fun i => (2 : ℝ) ^ r i) i₀ G h F
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hA : ‖a‖ ^ 2 ≤ x.log ^ (2 : ℕ) :=
    pow_le_pow_left₀ (norm_nonneg _) (norm_cubeRootBoxMellinCoefficient_le x) 2
  have hLog1 := one_le_arcScaleLog x
  have hAbsorb {n : ℕ} (hn : n ≤ 6) : R ^ (2 * k + 1) * x.log ^ n ≤ x.X ^ γ := by
    calc
      _ ≤ R ^ (2 * k + 1) * x.X ^ η := mul_le_mul_of_nonneg_left
        ((pow_le_pow_right₀ hLog1 hn).trans (hLog x hx)) (by positivity)
      _ = _ := by
        rw [← Real.rpow_mul_natCast hX.le, ← Real.rpow_add hX]
        congr 1
        dsimp only [γ]
        push_cast
        ring
  have hData (h : ℕ) (hh : h ∈ S) := hTerm x r F hr hF hMass hHead h hh H hH
  have hMeas : Measurable (fun β => a * ∑ h ∈ S, f h β) :=
    (Finset.measurable_sum _ fun h hh => (hData h hh).1).const_mul _
  have hPoint (β : ℝ) (hβ : β ∈ arcBand x H) :
      ‖a * ∑ h ∈ S, f h β‖ ^ 2 ≤ D * x.X ^ (1 + γ) * H := by
    rw [norm_mul, mul_pow]
    have hs := (norm_finsetSum_sq_le S (fun h => f h β)).trans (mul_le_mul_of_nonneg_left
      (Finset.sum_le_sum (fun h hh => (hData h hh).2.2.1 β hβ)) (Nat.cast_nonneg _))
    rw [Finset.sum_const, nsmul_eq_mul] at hs
    calc
      _ ≤ x.log ^ 2 * ((S.card : ℝ) * ((S.card : ℝ) * (K * x.X * R ^ (2 * k + 1) * H * x.log ^ 4))) :=
        mul_le_mul hA hs (sq_nonneg _) (sq_nonneg _)
      _ = D * x.X * (R ^ (2 * k + 1) * x.log ^ (6 : ℕ)) * H := by dsimp only [D]; ring
      _ ≤ D * x.X * x.X ^ γ * H := by gcongr; exact hAbsorb le_rfl
      _ = _ := by rw [Real.rpow_add hX, Real.rpow_one]; ring
  have hFinite : volume (arcBand x H) < ⊤ :=
    (measure_mono (show arcBand x H ⊆ Set.Icc (-1 : ℝ) 1 from fun _ hβ => abs_le.mp hβ.1)).trans_lt
      measure_Icc_lt_top
  have hI (h : ℕ) (hh : h ∈ S) := (hData h hh).2.1
  change Measurable (fun β => a * ∑ h ∈ S, f h β) ∧
    IntegrableOn (fun β => ‖a * ∑ h ∈ S, f h β‖ ^ 2) (arcBand x H) ∧
    (∀ β ∈ arcBand x H, ‖a * ∑ h ∈ S, f h β‖ ^ 2 ≤ D * x.X ^ (1 + γ) * H) ∧
    (∫ β in arcBand x H, ‖a * ∑ h ∈ S, f h β‖ ^ 2) ≤ D * x.X ^ γ * H
  refine ⟨hMeas, IntegrableOn.of_bound hFinite (hMeas.norm.pow_const _).aestronglyMeasurable _
    ((ae_restrict_mem (measurableSet_arcBand x H)).mono fun β hβ => by
      rw [Real.norm_of_nonneg (sq_nonneg _)]
      exact hPoint β hβ), hPoint, ?_⟩
  simp_rw [norm_mul, mul_pow]
  rw [integral_const_mul]
  have hs := (integral_norm_finsetSum_sq_le S f (arcBand x H) hI).trans
    (mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun h hh => (hData h hh).2.2.2) (Nat.cast_nonneg _))
  rw [Finset.sum_const, nsmul_eq_mul] at hs
  calc
    _ ≤ x.log ^ 2 * ((S.card : ℝ) * ((S.card : ℝ) * (K * R ^ (2 * k + 1) * H * x.log ^ 2))) :=
      mul_le_mul hA hs (integral_nonneg (fun _ => sq_nonneg _)) (sq_nonneg _)
    _ = D * (R ^ (2 * k + 1) * x.log ^ (4 : ℕ)) * H := by dsimp only [D]; ring
    _ ≤ _ := by gcongr; exact hAbsorb (by norm_num)

set_option maxHeartbeats 1200000 in
/-- A continuous coordinate gives decay with the original product scale. -/
theorem norm_cubeRootBoxMellinTransform_le_of_decay {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) :
    ∃ K : ℝ, 0 < K ∧ ∀ (x : Scale) (r : Fin k → ℕ) (F : Fin k → ℝ → ℂ) (M : Fin k → ℝ),
      cubeRootBoxScalesValid x r → (∀ i, Measurable (F i)) →
      (∀ i, 0 ≤ M i) → (∀ i t, ‖F i t‖ ≤ M i) →
      ∀ iC : Fin k, (∀ t, ‖F iC t‖ ≤ M iC / (1 + |t|) ^ (3 : ℕ)) →
      ∀ β : ℝ, ‖cubeRootBoxMellinTransform x (fun i => (2 : ℝ) ^ r i) i₀ G F β‖ ≤
        K * (∏ i, M i) * x.log / (1 + cubeRootBoxScale r * |β|) := by
  classical
  obtain ⟨bounds, hRad⟩ := cubeRootRadialKernel_has_bounds k
  obtain ⟨D, hD, hDec⟩ := fullMellinBox_decay_of_shifted_continuous bounds
  let W := ∫ z : EuclideanSpace ℝ (Fin k), (1 + ‖z‖) * ‖(𝓕 G) z‖
  have hW : 0 ≤ W := integral_nonneg (fun _ => by positivity)
  let S := Finset.range (2 * k + 1)
  let K₀ := 1 + (2 : ℝ) ^ k * 16 * D * W
  let K := (S.card : ℝ) * K₀
  have hK₀ : 0 < K₀ := by dsimp only [K₀]; positivity
  refine ⟨K, by dsimp only [K, S, Finset.card_range]; positivity, ?_⟩
  intro x r F M hr hF hM hMass iC hC β
  let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
  let P := cubeRootBoxScale r
  let B := ∏ i ∈ (Finset.univ : Finset (Fin k)).erase iC, M i
  let F' (i : Fin k) : ℝ → ℂ := if i = iC then fun _ => 1 else F i
  have hB : 0 ≤ B := Finset.prod_nonneg (fun i _ => hM i)
  have hF' (i : Fin k) : Measurable (F' i) := by
    unfold F'
    split_ifs
    · exact measurable_const
    · exact hF i
  have hProdM : B * M iC = ∏ i, M i := by
    rw [mul_comm]
    exact Finset.mul_prod_erase _ _ (Finset.mem_univ _)
  have hProd₀ : 0 ≤ ∏ i, M i := Finset.prod_nonneg (fun i _ => hM i)
  have hTerm (h : ℕ) (hh : h ∈ S) :
      ‖cubeRootBoxMellinTerm x Y i₀ G h F β‖ ≤ K₀ * (∏ i, M i) / (1 + P * |β|) := by
    let s := (2 : ℝ) ^ h / (2 : ℝ) ^ k
    let A := P * s
    let a := cubeRootProductRescale i₀ s
    let ψ := cubeRootRadialKernel x A
    let τ (z : EuclideanSpace ℝ (Fin k)) := logWindowMellinHeight x z iC
    let U (z : EuclideanSpace ℝ (Fin k)) := cubeRootBoxShiftedProduct x a F' z
    obtain ⟨_, hA, hAP, _⟩ := cubeRootBoxRadialScale_bounds x r hr hh
    have hA₀ := zero_le_one.trans hA
    have hψ : SmoothBoxWeight bounds ψ :=
      hRad x A (((div_le_one (by positivity)).mpr (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))).trans hA)
    have hK (f : Fin k → ℂ) : (∏ i, f i) = f iC * ∏ i ∈ (Finset.univ : Finset (Fin k)).erase iC, f i :=
      (Finset.mul_prod_erase _ _ (Finset.mem_univ iC)).symm
    have hFact (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) :
        cubeRootBoxShiftedProduct x a F z t = U z t * F iC (t + τ z) := by
      let b (i : Fin k) := t + logWindowMellinHeight x z i
      have hSame : (∏ i ∈ Finset.univ.erase iC, F' i (b i)) = ∏ i ∈ Finset.univ.erase iC, F i (b i) :=
        Finset.prod_congr rfl (fun i hi => by simp [F', (Finset.mem_erase.mp hi).1])
      have hP' : (∏ i, F' i (b i)) = ∏ i ∈ Finset.univ.erase iC, F i (b i) := by
        rw [hK, hSame]
        simp [F']
      change _ = cubeRootBoxShiftedProduct x a F' z t * F iC (b iC)
      simp only [cubeRootBoxShiftedProduct, Finset.prod_mul_distrib]
      rw [show (∏ i, F i (b i)) = F iC (b iC) * ∏ i ∈ Finset.univ.erase iC, F i (b i) from hK _,
        hP']
      ring
    have hUb (z : EuclideanSpace ℝ (Fin k)) (t : ℝ) : ‖U z t‖ ≤ B := by
      rw [show U = cubeRootBoxShiftedProduct x a F' from rfl, norm_cubeRootBoxShiftedProduct,
        ← Finset.mul_prod_erase _ (fun i => ‖F' i (t + logWindowMellinHeight x z i)‖) (Finset.mem_univ iC)]
      simp only [F', ite_true, norm_one, one_mul]
      exact Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i hi => by
        simp only [ite_eq_right (Finset.mem_erase.mp hi).1]
        exact hMass i _)
    have hMeas (z : EuclideanSpace ℝ (Fin k)) : Measurable (U z) := by
      let p (t : ℝ) := (z, t)
      have hp : Measurable p := measurable_const.prodMk measurable_id
      change Measurable (cubeRootBoxShiftedProduct x a F' z)
      simpa only [Function.uncurry, Function.comp_def, p] using
        (measurable_cubeRootBoxShiftedProduct x a hF').comp hp
    have hInner (z : EuclideanSpace ℝ (Fin k)) :
        ‖fullMellinBox ψ (cubeRootBoxShiftedProduct x a F z) (β * A)‖ ≤
          (D * B * M iC / (1 + |β * A|)) * (1 + |τ z|) := by
      have hU : cubeRootBoxShiftedProduct x a F z = fun t => U z t * F iC (t + τ z) := funext (hFact z)
      calc
        _ = ‖fullMellinBox ψ (fun t => U z t * F iC (t + τ z)) (β * A)‖ :=
          congrArg (fun f => ‖fullMellinBox ψ f (β * A)‖) hU
        _ ≤ _ := (hDec ψ (U z) (F iC) B (M iC) (τ z) (β * A) hψ (hMeas z) (hF iC) hB (hM iC)
          (hUb z) hC).trans_eq (by ring)
    have hFourier := logWindowFourier_superposition_norm_le G x (fun i => Y i * a i) iC
      (fun z => fullMellinBox ψ (cubeRootBoxShiftedProduct x a F z) (β * A))
      (B := D * B * M iC / (1 + |β * A|))
      (div_nonneg (mul_nonneg (mul_nonneg hD.le hB) (hM iC)) (by positivity)) hInner
    refine hFourier.trans ?_
    rw [abs_mul, abs_of_nonneg hA₀]
    have hDen : 1 + P * |β| ≤ (2 : ℝ) ^ k * (1 + |β| * A) := by
      have hOne := one_le_pow₀ (n := k) (by norm_num : (1 : ℝ) ≤ 2)
      have hb := mul_le_mul_of_nonneg_right hAP (abs_nonneg β)
      nlinarith only [hOne, hb]
    calc
      _ = (16 * D * W) * (∏ i, M i) / (1 + |β| * A) := by
        rw [← hProdM]
        ring
      _ ≤ (16 * D * W) * (∏ i, M i) / ((1 + P * |β|) / (2 : ℝ) ^ k) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity)
        exact (div_le_iff₀ (by positivity)).mpr (hDen.trans_eq (mul_comm _ _))
      _ = ((2 : ℝ) ^ k * 16 * D * W) * (∏ i, M i) / (1 + P * |β|) := by rw [div_div_eq_mul_div]; ring
      _ ≤ _ := by gcongr; exact le_add_of_nonneg_left zero_le_one
  unfold cubeRootBoxMellinTransform
  rw [norm_mul]
  have hSum := (norm_sum_le S (fun h => cubeRootBoxMellinTerm x Y i₀ G h F β)).trans
    (Finset.sum_le_sum (fun h hh => hTerm h hh))
  rw [Finset.sum_const, nsmul_eq_mul] at hSum
  exact (mul_le_mul (norm_cubeRootBoxMellinCoefficient_le x) hSum (norm_nonneg _)
    (zero_le_one.trans (one_le_arcScaleLog x))).trans_eq (by dsimp only [K]; ring)

end LeanGoldbach
