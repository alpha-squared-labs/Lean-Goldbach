/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticUpper
import LeanGoldbach.CubeRootDirectDensity
import LeanGoldbach.CubeRootSmallRegions
import Mathlib.Analysis.MeanInequalities

/-! The lower density bound of the central negative four-factor mode. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- Lifts three free quartic coordinates by adjoining the complementary coordinate. -/
private def quarticLift (v : Fin 3 → ℝ) : Fin 4 → ℝ :=
  Fin.cons (cubeRootQuarticLast v) v
/-- The lifted quartic tuple has coordinate sum one. -/
private theorem quarticLift_sum (v : Fin 3 → ℝ) : ∑ i, quarticLift v i = 1 := by
  rw [Fin.sum_univ_succ]
  simp only [quarticLift, Fin.cons_zero, Fin.cons_succ, Fin.sum_univ_three, cubeRootQuarticLast]
  ring
/-- The quartic coordinate lift is continuous. -/
private theorem continuous_quarticLift : Continuous quarticLift := by
  apply continuous_pi
  refine Fin.cases ?_ (fun i => ?_)
  · simp only [quarticLift, Fin.cons_zero, cubeRootQuarticLast]
    fun_prop
  · exact continuous_apply i
/-- A block of coordinates bounded by A has sum at most its cardinality times A. -/
private theorem quartic_blockScale_le {A : ℝ} {θ : Fin 4 → ℝ} (hθ : ∀ i, θ i ≤ A)
    (S : Finset (Fin 4)) : roughBlockScale θ S ≤ (S.card : ℝ) * A := by
  calc
    _ ≤ ∑ _ ∈ S, A := sum_le_sum (fun i _ => hθ i)
    _ = _ := by simp [nsmul_eq_mul]
/-- Every normalized quartic coordinate is at least one minus three times the common upper cutoff. -/
private theorem quartic_coordinate_lower {A : ℝ} {θ : Fin 4 → ℝ} (hθ : ∀ i, θ i ≤ A)
    (hSum : ∑ i, θ i = 1) (i : Fin 4) : 1 - 3 * A ≤ θ i := by
  have hCard : ((univ : Finset (Fin 4)) \ {i}).card = 3 := by
    simp [sdiff_singleton_eq_erase, card_erase_of_mem (mem_univ i)]
  have hRest := quartic_blockScale_le hθ (univ \ {i})
  rw [hCard] at hRest
  have hTotal := (sum_sdiff (f := θ) (subset_univ ({i} : Finset (Fin 4)))).trans hSum
  simp only [sum_singleton] at hTotal
  change roughBlockScale θ (univ \ {i}) + θ i = 1 at hTotal
  norm_num at hRest
  linarith only [hRest, hTotal]
/-- The unordered quartic region is compact and has volume equal to the cubed deficit divided by six. -/
private theorem quarticUnordered_compact_volume {A : ℝ} (hA : 1 / 4 ≤ A) :
    IsCompact (cubeRootQuarticUnorderedRegion A) ∧
      volume.real (cubeRootQuarticUnorderedRegion A) = (4 * A - 1) ^ 3 / 6 := by
  let e := MeasurableEquiv.subLeft (fun _ : Fin 3 => A)
  let D := cubeRootDeficitSimplex 3 (4 * A - 1)
  let Q := cubeRootQuarticUnorderedRegion A
  have he (y : Fin 3 → ℝ) (i : Fin 3) : e y i = A - y i := rfl
  have hLast (y : Fin 3 → ℝ) : cubeRootQuarticLast (e y) = A - (4 * A - 1 - ∑ i, y i) := by
    simp only [cubeRootQuarticLast, he, Fin.sum_univ_three]
    ring
  have hPre : e ⁻¹' Q = D := by
    ext y
    change ((∀ i, e y i ≤ A) ∧ cubeRootQuarticLast (e y) ≤ A) ↔
      (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ 4 * A - 1
    simp only [he, hLast]
    constructor
    · rintro ⟨hc, hs⟩
      exact ⟨fun i => by linarith only [hc i], by linarith only [hs]⟩
    · rintro ⟨hc, hs⟩
      exact ⟨fun i => by linarith only [hc i], by linarith only [hs]⟩
  have hD : IsCompact D := isCompact_cubeRootDeficitSimplex _ _
  have hQ : IsCompact Q := by
    rw [← Set.image_preimage_eq Q e.surjective, hPre]
    exact hD.image (continuous_pi fun i => by
      simp only [he]
      exact continuous_const.sub (continuous_apply i))
  have hPres : MeasurePreserving e volume volume := Measure.measurePreserving_sub_left volume _
  refine ⟨hQ, ?_⟩
  change volume.real Q = _
  rw [measureReal_def, ← hPres.measure_preimage hQ.measurableSet.nullMeasurableSet, hPre, ← measureReal_def]
  have hMoment := cubeRootDeficitSimplex_integral_monomial (fun _ : Fin 4 => 0)
    (L := 4 * A - 1) (by linarith only [hA])
  simpa [D, cubeRootDeficitMonomial, setIntegral_const, smul_eq_mul, Nat.factorial_succ] using hMoment
/-- The reciprocal product of four positive coordinates of sum one is at least 256. -/
private theorem quartic_inv_product_lower {θ : Fin 4 → ℝ} (hθ : ∀ i, 0 < θ i)
    (hSum : ∑ i, θ i = 1) : (256 : ℝ) ≤ ∏ i, (θ i)⁻¹ := by
  let P := ∏ i, θ i
  have hP : 0 < P := prod_pos (fun i _ => hθ i)
  have hAMGM := Real.geom_mean_le_arith_mean (univ : Finset (Fin 4)) (fun _ => (1 : ℝ)) θ
    (fun _ _ => zero_le_one) (by norm_num) (fun i _ => (hθ i).le)
  simp only [Real.rpow_one, one_mul, hSum, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one] at hAMGM
  have hPower := Real.rpow_le_rpow (Real.rpow_nonneg hP.le _) hAMGM (by norm_num : (0 : ℝ) ≤ 4)
  change (P ^ ((4 : ℝ)⁻¹)) ^ (4 : ℝ) ≤ (1 / 4 : ℝ) ^ (4 : ℝ) at hPower
  rw [← Real.rpow_mul hP.le, inv_mul_cancel₀ (by norm_num : (4 : ℝ) ≠ 0), Real.rpow_one,
    show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast] at hPower
  rw [Finset.prod_inv_distrib]
  exact (by norm_num : (256 : ℝ) = ((1 / 4 : ℝ) ^ (4 : ℕ))⁻¹).le.trans (inv_anti₀ hP hPower)
/-- The quartic deletion product is one throughout the stated dilation of the surviving region. -/
private theorem quartic_deletion_eq_one (p : CubeRootParameters .saving31Over200) {A s : ℝ}
    (hA₀ : 1 / 4 ≤ A) (hA : A < 31 / 100) (hGap : p.gap ≤ 31 / 100 - A)
    {θ : Fin 4 → ℝ} (hLo : ∀ i, 0 ≤ θ i) (hHi : ∀ i, θ i ≤ A) (hSum : ∑ i, θ i = 1)
    (hScale : |s - 1| ≤ p.gap / 8) :
    cubeRootDeletionProduct p (s • θ) = 1 := by
  have hLower : p.lower = 31 / 100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hUpper : p.upper = 69 / 200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  have hZero {c t : ℝ} (h : t ≤ c - p.gap / 4) : groupedLowerCut p.gap c t = 0 :=
    Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h)
      (div_nonneg p.gap_pos.le (by norm_num)))
  unfold cubeRootDeletionProduct
  refine prod_eq_one fun S hS => ?_
  rw [sub_eq_self]
  have hS₀ : 0 < S.card := card_pos.mpr (nonempty_iff_ne_empty.mpr (mem_erase.mp hS).1)
  have hClose := abs_le.mp (roughBlockScale_close_of_scale hLo hSum hScale S)
  change - (p.gap / 8) ≤ roughBlockScale (s • θ) S - roughBlockScale θ S ∧
    roughBlockScale (s • θ) S - roughBlockScale θ S ≤ p.gap / 8 at hClose
  unfold groupedInterval
  by_cases hCard : S.card = 1
  · have hShort := quartic_blockScale_le hHi S
    rw [hCard, Nat.cast_one, one_mul] at hShort
    rw [hZero (c := p.lower) (t := roughBlockScale (s • θ) S)
      (by linarith only [hShort, hClose.2, hLower, hGap, p.gap_pos]), zero_mul]
  · have hCards := card_sdiff_add_card_eq_card (subset_univ S)
    simp only [card_univ, Fintype.card_fin] at hCards
    have hK : (((univ : Finset (Fin 4)) \ S).card : ℝ) ≤ 2 := by
      exact_mod_cast (show ((univ : Finset (Fin 4)) \ S).card ≤ 2 by omega)
    have hRest := (quartic_blockScale_le hHi (univ \ S)).trans
      (mul_le_mul_of_nonneg_right hK (by linarith only [hA₀] : 0 ≤ A))
    have hTotal : roughBlockScale θ (univ \ S) + roughBlockScale θ S = 1 :=
      (sum_sdiff (subset_univ S)).trans hSum
    rw [hZero (c := -p.upper) (t := -roughBlockScale (s • θ) S)
      (by linarith only [hRest, hTotal, hClose.1, hUpper, hA, p.gap_lt]), mul_zero]
/-- On the indicated central plateau the continuous prime-coordinate weight is exactly the reciprocal exponent. -/
private theorem quartic_primeWeight_eq_inv (p : CubeRootParameters .saving31Over200) (x : Scale)
    {u θ : ℝ} (hu : 1 < u) (hLog : 1 ≤ x.log) (hPow : 2 ≤ x.X ^ (1 / 40 : ℝ))
    (hLo : 1 / 20 ≤ Real.log u / Real.log x.X * θ)
    (hHi : Real.log u / Real.log x.X * θ ≤ 1) :
    cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u θ = θ⁻¹ := by
  have hX : 1 < x.X := by linarith only [x.two_le]
  have hX₀ := zero_lt_one.trans hX
  have hRpow : u ^ θ = x.X ^ (Real.log u / Real.log x.X * θ) := by
    rw [Real.rpow_def_of_pos (zero_lt_one.trans hu), Real.rpow_def_of_pos hX₀]
    congr 1
    field_simp [(Real.log_pos hX).ne']
  have hMin : 0 ≤ Real.log u / Real.log x.X * θ := by linarith only [hLo]
  have hBox : u ^ θ ∈ Set.Icc 1 (x.X * x.log ^ 2) := by
    rw [hRpow]
    refine ⟨?_, ?_⟩
    · simpa only [Real.rpow_zero] using Real.rpow_le_rpow_of_exponent_le hX.le hMin
    · have h := Real.rpow_le_rpow_of_exponent_le hX.le hHi
      rw [Real.rpow_one] at h
      exact h.trans (le_mul_of_one_le_right hX₀.le (by nlinarith only [hLog, sq_nonneg (x.log - 1)]))
  have hCut : 0 < x.X ^ p.roughExponent := Real.rpow_pos_of_pos hX₀ _
  have hTwice : 2 * x.X ^ p.roughExponent ≤ u ^ θ := calc
    _ ≤ x.X ^ (1 / 40 : ℝ) * x.X ^ p.roughExponent := mul_le_mul_of_nonneg_right hPow hCut.le
    _ = x.X ^ (1 / 40 + p.roughExponent) := (Real.rpow_add hX₀ _ _).symm
    _ ≤ _ := by
      rw [hRpow]
      apply Real.rpow_le_rpow_of_exponent_le hX.le
      have hRough : p.roughExponent ≤ 1 / 40 := min_le_left _ _
      linarith only [hRough, hLo]
  have hWin : groupedPrimeWindow (x.X ^ p.roughExponent) (u ^ θ) = 1 :=
    Real.smoothTransition.one_of_one_le (by linarith only [(le_div_iff₀ hCut).mpr hTwice])
  rw [cubeRootExponentCoordinateWeight, Set.indicator_of_mem hBox, hWin, one_div]
/-- The selected quartic subregion supplies a direct lower bound for its actual window density. -/
private theorem cubeRootQuartic31_window_direct_lower (x : Scale)
    (p : CubeRootParameters .saving31Over200)
    (window : ∀ m : ℕ, (Fin m → ℕ) → (Fin m → ℝ) → ℝ)
    (hWin : ContDiff ℝ ∞ (window 4 (fun _ => 1))) (hRange : ∀ θ, window 4 (fun _ => 1) θ ∈ Set.Icc 0 1)
    {A u : ℝ} (hA₀ : 1 / 4 ≤ A) (hA : A < 31 / 100) (hGap : p.gap ≤ 31 / 100 - A)
    (hu : 1 < u) (hLog : 1 ≤ x.log) (hPow : 2 ≤ x.X ^ (1 / 40 : ℝ))
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hPlateau : ∀ θ : Fin 4 → ℝ, (∀ i, θ i ∈ Set.Ioo p.width p.lower) → (∑ i, θ i) = 1 →
      let a := (Real.log u / Real.log x.X) • θ
      cubeRootDeletionProduct p a = 1 → window 4 (fun _ => 1) a = 1) :
    (4 ^ (4 : ℕ) * (4 * A - 1) ^ 3 / 24) * (x.damping u * roughProductWindow x u) ≤
      cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
        (cubeRootWindowTupleWeight x p .negative window (fun _ => 1)) u := by
  let s := Real.log u / Real.log x.X
  let a (v : Fin 3 → ℝ) : Fin 4 → ℝ := s • quarticLift v
  let q (v : Fin 3 → ℝ) (i : Fin 4) := cubeRootExponentCoordinateWeight x (x.X ^ p.roughExponent) u (quarticLift v i)
  let W := cubeRootPartLogWindow p .negative (window 4 (fun _ => 1))
  let G (v : Fin 3 → ℝ) := W (a v) * ∏ i, q v i
  have hFormula (v : Fin 3 → ℝ) : G v = (cubeRootDeletionProduct p (a v) *
      RoughLogPart.negative.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
      window 4 (fun _ => 1) (a v) / ((4 : ℕ).factorial : ℝ)) * ∏ i, q v i := by
    unfold G W cubeRootPartLogWindow
    rw [← cubeRootPartition_weight_eq_smooth]
  have hQ₀ (v : Fin 3 → ℝ) (i : Fin 4) : 0 ≤ q v i :=
    (cubeRootExponentCoordinateWeight_mem_Icc x _ hu).1
  have hG₀ (v : Fin 3 → ℝ) : 0 ≤ G v := by
    rw [hFormula]
    exact mul_nonneg (div_nonneg (mul_nonneg (mul_nonneg (cubeRootDeletionProduct_mem_unitInterval p _).1
      (RoughLogPart.negative.multiplier_nonneg _)) (hRange _).1) (Nat.cast_nonneg _))
        (prod_nonneg (fun i _ => hQ₀ v i))
  have hCont (i : Fin 4) : Continuous (fun v => quarticLift v i) :=
    (continuous_apply i).comp continuous_quarticLift
  have hMeas : Measurable G := by
    have ha : Continuous a := continuous_pi (fun i => (hCont i).const_mul _)
    exact ((contDiff_cubeRootPartLogWindow p .negative _ hWin).continuous.measurable.comp ha.measurable).mul
      (measurable_fun_prod _ (fun i _ => (measurable_cubeRootExponentCoordinateWeight x _ hu).comp (hCont i).measurable))
  have hClose (v : Fin 3 → ℝ) (hPos : ∀ i, 0 ≤ quarticLift v i) (S : Finset (Fin 4)) :
      |roughBlockScale (a v) S - roughBlockScale (quarticLift v) S| ≤ p.gap / 8 :=
    roughBlockScale_close_of_scale hPos (quarticLift_sum v) hScale S
  have hLower : p.lower = 31 / 100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hWidth31 : p.width = 7 / 200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hWidth : 0 < p.width := by linarith only [hWidth31]
  have hx : 1 < x.X := by linarith only [x.two_le]
  have hCut : 1 ≤ x.X ^ p.roughExponent := (Real.one_lt_rpow hx p.roughExponent_pos).le
  let Q := Set.Icc (fun _ : Fin 3 => (0 : ℝ)) (fun _ => 1)
  let B := Q.indicator (fun _ => (1 / 4 : ℝ) * p.width⁻¹ ^ (4 : ℕ))
  have hGBound (v : Fin 3 → ℝ) : G v ≤ B v := by
    by_cases hv : G v = 0
    · by_cases hV : v ∈ Q
      · simp [hv, B, hV]
        positivity
      · simp [hv, B, hV]
    have hSurvive : cubeRootDeletionProduct p (a v) ≠ 0 := fun h => hv (by simp [hFormula, h])
    have hPart : roughPartitionMultiplier (a v) (cubeRootBlockWindow p) ≠ 0 :=
      fun h => hv (by simp [hFormula, h, RoughLogPart.multiplier])
    have ht₀ (i) : 0 ≤ quarticLift v i := by
      by_contra! h
      have hz : q v i = 0 := cubeRootExponentCoordinateWeight_eq_zero_of_nonpos x hCut hu h.le
      exact hv (by rw [hFormula, prod_eq_zero (mem_univ i) hz, mul_zero])
    have hCoords := cubeRootSurvivingCoords_mem_Ioo p (a v) (quarticLift v) hSurvive hPart
      (fun S _ => hClose v ht₀ S) ht₀ (quarticLift_sum v)
    have hvQ : v ∈ Q :=
      ⟨fun i => ht₀ i.succ, fun i => (hCoords i.succ).2.le.trans (by rw [hLower]; norm_num)⟩
    have hMult := cubeRootQuarticMultiplier_eq_neg_six p hSurvive (quarticLift_sum v)
      (fun S _ => hClose v ht₀ S) hCoords
    have hCoeff : cubeRootDeletionProduct p (a v) *
        RoughLogPart.negative.multiplier (roughPartitionMultiplier (a v) (cubeRootBlockWindow p)) *
        window 4 (fun _ => 1) (a v) / ((4 : ℕ).factorial : ℝ) ≤ 1 / 4 := by
      rw [hMult]
      have hD := cubeRootDeletionProduct_mem_unitInterval p (a v)
      have hDW := (mul_le_of_le_one_right hD.1 (hRange (a v)).2).trans hD.2
      norm_num [RoughLogPart.multiplier, Nat.factorial_succ]
      nlinarith only [hDW]
    have hProd : (∏ i, q v i) ≤ p.width⁻¹ ^ (4 : ℕ) := calc
      _ ≤ ∏ _ : Fin 4, p.width⁻¹ := prod_le_prod₀ (fun i _ => hQ₀ v i) (fun i _ => by
        have h := (cubeRootExponentCoordinateWeight_mem_Icc x (x.X ^ p.roughExponent) (θ := quarticLift v i) hu).2
        rw [max_eq_right (inv_nonneg.mpr (ht₀ i))] at h
        exact h.trans (inv_anti₀ hWidth (hCoords i).1.le))
      _ = _ := by simp
    unfold B
    rw [Set.indicator_of_mem hvQ, hFormula]
    exact (mul_le_mul_of_nonneg_right hCoeff (prod_nonneg (fun i _ => hQ₀ v i))).trans
      (mul_le_mul_of_nonneg_left hProd (by norm_num))
  have hK : IsCompact Q := isCompact_Icc
  have hB : Integrable B := (integrable_indicator_iff hK.measurableSet).mpr
    (integrableOn_const hK.measure_lt_top.ne)
  have hG : Integrable G := hB.mono' hMeas.aestronglyMeasurable
    (Filter.Eventually.of_forall (fun v => by simpa only [Real.norm_of_nonneg (hG₀ v)] using hGBound v))
  let Ω := cubeRootQuarticUnorderedRegion A
  obtain ⟨hΩ, hVol⟩ := quarticUnordered_compact_volume hA₀
  have hInterior (v : Fin 3 → ℝ) (hv : v ∈ Ω) : 64 ≤ G v := by
    have htHi : ∀ i, quarticLift v i ≤ A := Fin.cases hv.2 hv.1
    have htLo := quartic_coordinate_lower htHi (quarticLift_sum v)
    have htPos (i) : 0 < quarticLift v i := by linarith only [htLo i, hA]
    have htCoords (i) : quarticLift v i ∈ Set.Ioo p.width p.lower :=
      ⟨by linarith only [htLo i, hA, hWidth31], by rw [hLower]; exact (htHi i).trans_lt hA⟩
    have hDel : cubeRootDeletionProduct p (a v) = 1 :=
      quartic_deletion_eq_one p hA₀ hA hGap (fun i => (htPos i).le) htHi (quarticLift_sum v) hScale
    have hSurvive : cubeRootDeletionProduct p (a v) ≠ 0 := hDel ▸ one_ne_zero
    have hMult := cubeRootQuarticMultiplier_eq_neg_six p hSurvive (quarticLift_sum v)
      (fun S _ => hClose v (fun i => (htPos i).le) S) htCoords
    have hP := hPlateau (quarticLift v) htCoords (quarticLift_sum v) hDel
    have hPrime (i : Fin 4) : q v i = (quarticLift v i)⁻¹ := by
      obtain ⟨hMin, hMax⟩ := abs_le.mp (hClose v (fun i => (htPos i).le) {i})
      simp only [roughBlockScale, sum_singleton] at hMin hMax
      refine quartic_primeWeight_eq_inv p x hu hLog hPow ?_ ?_
      · change 1 / 20 ≤ a v i
        linarith only [hMin, htLo i, hA, p.gap_lt]
      · change a v i ≤ 1
        linarith only [hMax, htHi i, hA, p.gap_lt]
    change window 4 (fun _ => 1) (a v) = 1 at hP
    rw [hFormula, hDel, hMult, hP]
    simp_rw [hPrime]
    norm_num [RoughLogPart.multiplier, Nat.factorial_succ]
    have hProduct := quartic_inv_product_lower htPos (quarticLift_sum v)
    rw [Finset.prod_inv_distrib] at hProduct
    linarith only [hProduct]
  have hMass : 4 ^ (4 : ℕ) * (4 * A - 1) ^ 3 / 24 ≤ ∫ v, G v := calc
    _ = ∫ _ in Ω, (64 : ℝ) := by rw [setIntegral_const, smul_eq_mul, hVol]; ring
    _ ≤ ∫ v in Ω, G v := setIntegral_mono_on
      (integrableOn_const hΩ.measure_lt_top.ne) hG.integrableOn hΩ.measurableSet hInterior
    _ ≤ _ := setIntegral_le_integral hG (Filter.Eventually.of_forall hG₀)
  rw [cubeRootWindowTupleDensity_eq_exponentIntegral x p .negative window hWin hu, mul_comm]
  have hLift (v : Fin 3 → ℝ) : (0 : Fin 4).insertNth (1 - ∑ i, v i) v = quarticLift v := by
    simp only [quarticLift, Fin.insertNth_zero', Fin.sum_univ_three, cubeRootQuarticLast]
  simp_rw [hLift]
  change _ ≤ (x.damping u * roughProductWindow x u) * ∫ v, G v
  exact mul_le_mul_of_nonneg_left hMass (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))
/-- Makes the quartic window lower estimate uniform for large scales and sufficiently small parameter gaps. -/
private theorem eventually_cubeRootQuartic31_window_direct_lower {ε : ℝ} (hε : 0 < ε)
    (window : CubeRootParameters .saving31Over200 → ∀ m : ℕ, (Fin m → ℕ) → (Fin m → ℝ) → ℝ)
    (hWin : ∀ p, ContDiff ℝ ∞ (window p 4 (fun _ => 1)))
    (hRange : ∀ p θ, window p 4 (fun _ => 1) θ ∈ Set.Icc 0 1)
    (hPlateau : ∀ (p : CubeRootParameters .saving31Over200) {s : ℝ}, |s - 1| ≤ p.gap / 8 →
      ∀ θ : Fin 4 → ℝ, (∀ i, θ i ∈ Set.Ioo p.width p.lower) → (∑ i, θ i) = 1 →
        cubeRootDeletionProduct p (s • θ) = 1 → window p 4 (fun _ => 1) (s • θ) = 1) :
    ∃ g > (0 : ℝ), ∃ Y : ℝ, 2 ≤ Y ∧
      ∀ (p : CubeRootParameters .saving31Over200) (x : Scale) (u : ℝ),
        p.gap ≤ g → Y ≤ x.X → 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
        ((cubeRootQuarticLower31 : ℝ) - ε) * (x.damping u * roughProductWindow x u) ≤
          cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
            (cubeRootWindowTupleWeight x p .negative (window p) (fun _ => 1)) u := by
  obtain ⟨A, hA₀, hA, hCoeff⟩ := exists_cubeRootQuartic31_trimmed_lower hε
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 40)).eventually_ge_atTop (2 : ℝ))
  refine ⟨31 / 100 - A, sub_pos.mpr hA, max (max 2 (Real.exp 1)) Y, ?_, ?_⟩
  · exact (le_max_left _ _).trans (le_max_left _ _)
  intro p x u hGap hx hu hScale
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLog : 1 ≤ x.log := by
    apply (Real.le_log_iff_exp_le (by linarith only [hX] : 0 < 2 * x.X)).mpr
    exact ((le_max_right _ _).trans ((le_max_left _ _).trans hx)).trans (by linarith only [hX])
  have hPow := hY x.X ((le_max_right _ _).trans hx)
  have hCommon : 0 ≤ x.damping u * roughProductWindow x u :=
    mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)
  exact (mul_le_mul_of_nonneg_right hCoeff hCommon).trans
    (cubeRootQuartic31_window_direct_lower x p (window p) (hWin p) (hRange p)
      hA₀.le hA hGap hu hLog hPow hScale (hPlateau p hScale))

/-- The full four-factor negative density has the quartic lower coefficient
up to any prescribed loss on the central logarithmic range. -/
theorem eventually_cubeRootQuartic31_actual_direct_lower {ε : ℝ} (hε : 0 < ε) :
    ∃ g > (0 : ℝ), ∃ Y : ℝ, 2 ≤ Y ∧
      ∀ (p : CubeRootParameters .saving31Over200) (x : Scale) (u : ℝ),
        p.gap ≤ g → Y ≤ x.X → 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
        ((cubeRootQuarticLower31 : ℝ) - ε) * (x.damping u * roughProductWindow x u) ≤
          cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
            (cubeRootWindowTupleWeight x p .negative cubeRootQuarticWindow (fun _ => 1)) u := by
  refine eventually_cubeRootQuartic31_window_direct_lower hε (fun _ => cubeRootQuarticWindow) ?_ ?_ ?_
  · intro p
    exact (contDiff_const (c := (1 : ℝ)) : ContDiff ℝ ∞ (fun _ : Fin 4 → ℝ => (1 : ℝ)))
  · intro p θ
    norm_num [cubeRootQuarticWindow]
  · intros
    simp [cubeRootQuarticWindow]
/-- The designated quartic row's direct window equals one at the scaled tuples under the stated core conditions. -/
private theorem quarticSelectedWindow_eq_one {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (p : CubeRootParameters .saving31Over200) {η s : ℝ} (hη : 0 < η) (hs : |s - 1| ≤ p.gap / 8)
    {θ : Fin 4 → ℝ} (hCoords : ∀ i, θ i ∈ Set.Ioo p.width p.lower) (hSum : ∑ i, θ i = 1)
    (hDel : cubeRootDeletionProduct p (s • θ) = 1) : r.directWindow 3 p hη 4 (fun _ => 1) (s • θ) = 1 := by
  have hPos : 0 < s := by linarith only [(abs_le.mp hs).1, p.gap_lt]
  have hClose (S : Finset (Fin 4)) (_ : S.Nonempty) :
      |roughBlockScale (s • θ) S - roughBlockScale θ S| ≤ p.gap / 8 :=
    roughBlockScale_close_of_scale (fun i => by linarith only [(hCoords i).1, p.width_bounds.1]) hSum hs S
  have hSurvive : cubeRootDeletionProduct p (s • θ) ≠ 0 := by rw [hDel]; exact one_ne_zero
  have hOnly (short : Finset (Finset (Fin 4))) (hShort : short ∈ cubeRootBlockPatterns 4)
      (hActive : 0 < cubeRootOrderedPatternWindow p short (s • θ)) : short = r.pattern 4 := by
    obtain ⟨ρ, hRegion, _⟩ := cubeRootOrderedPatternWindow_region p (by decide : 4 ≤ groupedMaxAtoms)
      hPos rfl hSurvive hClose (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum hActive
    exact cubeRoot31_region4_pattern p hr hShort hRegion
  have hSel : cubeRootOrderedPatternWindow p (r.pattern 4) (s • θ) = 1 := calc
    _ = ∑ short ∈ cubeRootBlockPatterns 4, cubeRootOrderedPatternWindow p short (s • θ) := by
      symm
      refine sum_eq_single_of_mem _ (r.pattern_valid 4) fun short hShort hNe => ?_
      exact le_antisymm (le_of_not_gt (fun h => hNe (hOnly short hShort h)))
        (cubeRootOrderedPatternWindow_nonneg p short _)
    _ = _ := cubeRootOrderedPatternWindow_sum_eq_one p _
  obtain ⟨ρ, hRegion, _⟩ := cubeRootOrderedPatternWindow_region p (by decide : 4 ≤ groupedMaxAtoms)
    hPos rfl hSurvive hClose (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum (by rw [hSel]; norm_num)
  have hCore : θ ∘ ρ ∈ r.cell 3 p η := by
    rw [cubeRoot31_smallRow_cell (by decide) hr p η]
    exact hRegion
  have hRec : (s • (θ ∘ ρ)) ∘ ρ.symm = s • θ := by
    funext i
    simp only [Function.comp_apply, Pi.smul_apply, Equiv.apply_symm_apply]
  have hCentral : |s - 1| ≤ 1 / 2 := hs.trans (by linarith only [p.gap_lt])
  calc
    _ = r.directWindow 3 p hη 4 (fun _ => 1) ((s • (θ ∘ ρ)) ∘ ρ.symm) := by rw [hRec]
    _ = _ := r.directWindow_on_core 3 p hη hCore ρ.symm (fun _ => 1) hCentral
    _ = _ := by rw [hRec, cubeRootOrderedRegionWindow_same, hSel]

/-- The same lower coefficient applies to the direct window of the unique
four-factor certificate row. -/
theorem eventually_cubeRootQuartic31_selected_direct_lower {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    {η ε : ℝ} (hη : 0 < η) (hε : 0 < ε) :
    ∃ g > (0 : ℝ), ∃ Y : ℝ, 2 ≤ Y ∧
      ∀ (p : CubeRootParameters .saving31Over200) (x : Scale) (u : ℝ),
        p.gap ≤ g → Y ≤ x.X → 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
        ((cubeRootQuarticLower31 : ℝ) - ε) * (x.damping u * roughProductWindow x u) ≤
          cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
            (cubeRootWindowTupleWeight x p .negative (r.directWindow 3 p hη) (fun _ => 1)) u := by
  refine eventually_cubeRootQuartic31_window_direct_lower hε (fun p => r.directWindow 3 p hη)
    (fun p => r.contDiff_directWindow 3 p hη _ _) ?_ ?_
  · intro p θ
    have hWindow := r.directWindow_bounds 3 p hη 4 (fun _ => 1) θ
    refine ⟨hWindow.1, hWindow.2.trans ?_⟩
    rw [cubeRootOrderedRegionWindow_same]
    exact cubeRootOrderedPatternWindow_le_one p (r.pattern_valid 4) θ
  · intro p s hs θ hCoords hSum hDel
    exact quarticSelectedWindow_eq_one hr p hη hs hCoords hSum hDel

end LeanGoldbach
