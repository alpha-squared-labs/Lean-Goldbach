/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.ExceptionalSet
import LeanGoldbach.RoughLogSieve

/-! The signed coefficient transfer and the cumulative bounds in the two-fifths proof. -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.vonMangoldt BigOperators

namespace LeanGoldbach

variable {c : RoughLogCase}
/-- A circle signal has a summable expansion in nonnegative frequencies with nonnegative real coefficients. -/
def HasNonnegativeSeries (f : Circle → ℂ) : Prop :=
  ∃ a : ℕ → ℝ, Summable a ∧ (∀ n, 0 ≤ a n) ∧
    f = fun α => ∑' n : ℕ, (a n : ℂ) * frequency n α
/-- The product of two such series has nonnegative real part at every natural Fourier coefficient. -/
theorem HasNonnegativeSeries.mul_coefficient_nonneg {f g : Circle → ℂ}
    (hf : HasNonnegativeSeries f) (hg : HasNonnegativeSeries g) (N : ℕ) :
    0 ≤ (coefficient (fun α => f α * g α) N).re := by
  obtain ⟨a, ha, ha₀, rfl⟩ := hf
  obtain ⟨b, hb, hb₀, rfl⟩ := hg
  have ha' : Summable fun n => ‖(a n : ℂ)‖ := by
    simpa only [Complex.norm_of_nonneg (ha₀ _)] using ha
  have hb' : Summable fun n => ‖(b n : ℂ)‖ := by
    simpa only [Complex.norm_of_nonneg (hb₀ _)] using hb
  rw [coefficient_mul_tsum_frequency _ _ ha' hb', Complex.re_sum]
  apply sum_nonneg
  intro i _
  simpa only [← Complex.ofReal_mul, Complex.ofReal_re] using mul_nonneg (ha₀ i.1) (hb₀ i.2)
/-- The smoothed Mangoldt signal has a nonnegative one-sided Fourier series. -/
private theorem smoothedMangoldt_nonnegativeSeries (x : Scale) : HasNonnegativeSeries (smoothedMangoldt x) :=
  ⟨fun n => Λ n * x.damping n, summable_mangoldtDamped x,
    fun _ => mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _), rfl⟩
/-- A finite sum of natural frequencies with nonnegative weights has a nonnegative series representation. -/
theorem hasNonnegativeSeries_finset_frequency (S : Finset ℕ) (weights : ℕ → ℝ)
    (hweights : ∀ n ∈ S, 0 ≤ weights n) :
    HasNonnegativeSeries (fun α => ∑ n ∈ S, (weights n : ℂ) * frequency n α) := by
  let a (n : ℕ) := if n ∈ S then weights n else 0
  have hz (n : ℕ) (hn : n ∉ S) : a n = 0 := by simp [a, hn]
  have hs : Function.HasFiniteSupport a :=
    S.finite_toSet.subset (fun n hn => by
      by_contra h
      exact hn (hz n h))
  refine ⟨a, summable_of_hasFiniteSupport hs, fun n => ?_, ?_⟩
  · by_cases hn : n ∈ S
    · simpa [a, hn] using hweights n hn
    · rw [hz n hn]
  · funext α
    rw [tsum_eq_sum (s := S) (fun n hn => by simp [hz n hn])]
    exact sum_congr rfl (fun n hn => by simp [a, hn])
/-- Each signed part, considered separately, of the rough logarithmic sum has nonnegative Fourier weights. -/
private theorem roughLogSum_nonnegativeSeries (x : Scale) (p : RoughLogParameters c) (part : RoughLogPart) :
    HasNonnegativeSeries (roughLogSum x p part) :=
  hasNonnegativeSeries_finset_frequency _ _ (fun n _ => roughLogCoefficient_nonneg x p part n)

/-- The two omitted cross and negative-square terms have nonnegative Fourier coefficients. -/
theorem roughSignedSquare_coefficient_le (x : Scale) (p : RoughLogParameters c) (N : ℕ) :
    (coefficient (roughSignedSquare x p) N).re ≤
      (coefficient (fun α => smoothedMangoldt x α ^ 2) N).re +
        (coefficient (fun α => roughLogSum x p .positive α ^ 2) N).re := by
  let F := smoothedMangoldt x
  let V := roughLogSum x p .positive
  let W := roughLogSum x p .negative
  have hF : Continuous F := continuous_smoothedMangoldt x
  have hV : Continuous V := continuous_roughLogSum x p .positive
  have hW : Continuous W := continuous_roughLogSum x p .negative
  have hI {f : Circle → ℂ} (h : Continuous f) : Integrable f circleMeasure :=
    h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hfun : roughSignedSquare x p =
      fun α => (F α ^ 2 + V α ^ 2) - (2 * (F α * V α) + W α ^ 2) := by
    funext α
    change (F α - V α) ^ 2 - (-W α) ^ 2 = _
    ring
  have h₁ := (smoothedMangoldt_nonnegativeSeries x).mul_coefficient_nonneg
    (roughLogSum_nonnegativeSeries x p .positive) N
  have hw := roughLogSum_nonnegativeSeries x p .negative
  have h₂ : 0 ≤ (coefficient (fun α => W α ^ 2) N).re := by
    simpa only [pow_two] using hw.mul_coefficient_nonneg hw N
  have hIF : Integrable (fun α => F α ^ 2) circleMeasure := hI (hF.pow 2)
  have hIV : Integrable (fun α => V α ^ 2) circleMeasure := hI (hV.pow 2)
  have hIW : Integrable (fun α => W α ^ 2) circleMeasure := hI (hW.pow 2)
  have hIX : Integrable (fun α => (2 : ℂ) * (F α * V α)) circleMeasure :=
    hI (continuous_const.mul (hF.mul hV))
  have hIL : Integrable (fun α => F α ^ 2 + V α ^ 2) circleMeasure := hIF.add hIV
  have hIR : Integrable (fun α => 2 * (F α * V α) + W α ^ 2) circleMeasure := hIX.add hIW
  rw [hfun, coefficient_sub_of_integrable hIL hIR,
    coefficient_add_of_integrable hIF hIV, coefficient_add_of_integrable hIX hIW, coefficient_const_mul]
  simp only [Complex.sub_re, Complex.add_re]
  have ht : (2 * coefficient (fun α => F α * V α) N).re =
      2 * (coefficient (fun α => F α * V α) N).re := by norm_num [Complex.mul_re]
  rw [ht]
  change 0 ≤ (coefficient (fun α => F α * V α) N).re at h₁
  change _ ≤ (coefficient (fun α => F α ^ 2) N).re + (coefficient (fun α => V α ^ 2) N).re
  linarith only [h₁, h₂]

/- Archived historical estimate. /-- The error of the major-arc coefficient after the continuous replacement is uniform in (N). -/
theorem roughMajorReference_coefficient (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
      Even N →
      ‖coefficient (roughMajorReference x p) N -
        ((singularSeries N * roughSignedConvolution x p N : ℝ) : ℂ)‖ ≤ ε * x.X := by
  sorry -/
/-- Uniformly bound the squared Mangoldt coefficient by the damped prime-pair weight plus an arbitrarily small multiple of X. -/
theorem eventually_mangoldtSquare_coefficient_le (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → (N : ℝ) ≤ 2 * x.X →
      (coefficient (fun α => smoothedMangoldt x α ^ 2) N).re ≤
        x.damping N * goldbachWeight N + ε * x.X := by
  obtain ⟨P, _, hPower⟩ := primePowers_weightError
  obtain ⟨Y, hY, hLog⟩ := Scale.eventually_log_pow_le_rpow 3 (1 / 4) (by norm_num)
  have hsmall : ∀ᶠ X : ℝ in Filter.atTop, P * X ^ (-(1 / 4 : ℝ)) < ε :=
    ((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).const_mul P).eventually_lt_const
      (by simpa using hε)
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp hsmall
  refine ⟨max Y Z, hY.trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  rw [mangoldtSquare_coefficient, Complex.ofReal_re]
  have hX : 0 < x.X := by linarith [x.two_le]
  have hD : x.damping N ≤ 1 :=
    Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg _)) hX.le)
  obtain ⟨hE₀, hE⟩ := hPower x N hN
  have hErr : x.damping N * (mangoldtGoldbachWeight N - goldbachWeight N) ≤ ε * x.X := calc
    _ ≤ mangoldtGoldbachWeight N - goldbachWeight N := mul_le_of_le_one_left hE₀ hD
    _ ≤ P * Real.sqrt x.X * x.log ^ 3 := hE
    _ ≤ P * Real.sqrt x.X * x.X ^ (1 / 4 : ℝ) :=
      mul_le_mul_of_nonneg_left (hLog x ((le_max_left _ _).trans hx)) (by positivity)
    _ = P * x.X ^ (3 / 4 : ℝ) := by
      rw [Real.sqrt_eq_rpow, mul_assoc, ← Real.rpow_add hX]
      norm_num
    _ = (P * x.X ^ (-(1 / 4 : ℝ))) * x.X := by
      rw [show (3 / 4 : ℝ) = -(1 / 4 : ℝ) + 1 by norm_num, Real.rpow_add hX, Real.rpow_one]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (hZ x.X ((le_max_right _ _).trans hx)).le hX.le
  nlinarith only [hErr]

/- Archived historical estimate. theorem roughLowRepresentation_errorCoefficient (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c) :
    ∃ a X₀ : ℝ, 0 < a ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
      N ∈ dyadicLowRepresentationEvenNumbersAt c.threshold x.X →
      (coefficient (roughSquareError x p) N).re ≤ -a * x.X := by
  classical
  obtain ⟨b, hb, hSeries⟩ := binarySingularSeries_evenLowerBound
  let δ := (c.retainedProportion - c.threshold) / 4
  have hδ : 0 < δ := div_pos (sub_pos.mpr c.threshold_lt_retainedProportion) (by norm_num)
  let a := δ * (Real.exp (-2) * b)
  have ha : 0 < a := mul_pos hδ (mul_pos (Real.exp_pos _) hb)
  obtain ⟨YS, _, hSieve⟩ := roughLog_positiveSquare_bound p δ hδ
  obtain ⟨YD, _, hDensity⟩ := roughSignedConvolution_lower p δ hδ
  obtain ⟨YR, _, hReference⟩ := roughMajorReference_coefficient hGRH p (a / 2) (half_pos ha)
  obtain ⟨YP, _, hPrime⟩ := eventually_mangoldtSquare_coefficient_le (a / 2) (half_pos ha)
  obtain ⟨A, YA, hA, _, hLeft⟩ := roughSquareLeft_arcBounds hGRH p 1 zero_lt_one
  obtain ⟨B, YB, hB, _, hRight⟩ := roughSquareRight_arcBounds hGRH p 1 zero_lt_one
  refine ⟨a, max 16 (max YS (max YD (max YR (max YP (max YA YB))))), ha,
    (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  simp only [max_le_iff] at hx
  obtain ⟨hx₁₆, hxS, hxD, hxR, hxP, hxA, hxB⟩ := hx
  have hX : 0 < x.X := by linarith [x.two_le]
  obtain ⟨hIn, hOut⟩ := Finset.mem_sdiff.mp hN
  obtain ⟨hInterval, hEven, hLow⟩ := Finset.mem_filter.mp hIn
  obtain ⟨hN₄, hFloor⟩ := Finset.mem_Icc.mp hInterval
  have hNhi : (N : ℝ) ≤ 2 * x.X := (Nat.le_floor_iff (by positivity)).mp hFloor
  have hNlo : x.X < (N : ℝ) := by
    by_contra! hle
    exact hOut (Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hN₄, Nat.le_floor hle⟩, hEven, hLow⟩)
  have hI (f : ArcSignal) (K : ℝ) (hK : 0 < K)
      (hArc : ArcBounds x (f.value x) (f.reference x) 1 K) :
      Integrable (arcMajorSquare x f) circleMeasure :=
    memLp_one_iff_integrable.mp (majorSquare_memLp x hx₁₆ hK (f.measurable_reference x) hArc 1)
  have hM : Integrable (roughMajorReference x p) circleMeasure :=
    (hI _ A hA (hLeft x hxA)).sub (hI _ B hB (hRight x hxB))
  have hJ : Integrable (roughSignedSquare x p) circleMeasure := by
    have hc : Continuous (roughSignedSquare x p) :=
      (((roughSquareLeft p).continuous_value x).pow 2).sub (((roughSquareRight p).continuous_value x).pow 2)
    exact hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hEq : coefficient (roughSquareError x p) N =
      coefficient (roughSignedSquare x p) N - coefficient (roughMajorReference x p) N :=
    coefficient_sub_of_integrable hJ hM N
  let M : ℝ := N * x.damping N * singularSeries N
  have hSeriesN : b ≤ singularSeries N := hSeries N hN₄ hEven
  have hSeries₀ : 0 ≤ singularSeries N := hb.le.trans hSeriesN
  have hDamp : Real.exp (-2) ≤ x.damping N := by
    apply Real.exp_le_exp.mpr
    rw [le_div_iff₀ hX]
    linarith
  have hMain : x.X * (Real.exp (-2) * b) ≤ M := by
    rw [← mul_assoc]
    exact mul_le_mul (mul_le_mul hNlo.le hDamp (Real.exp_nonneg _) (Nat.cast_nonneg _))
      hSeriesN hb.le (mul_nonneg (Nat.cast_nonneg _) (Real.exp_nonneg _))
  have hMainLower :
      (1 - 2 * c.positiveDensityBound - c.negativeDensityBound ^ 2 - δ) * M ≤
        singularSeries N * roughSignedConvolution x p N := by
    convert mul_le_mul_of_nonneg_left (hDensity x N hxD hNlo hNhi) hSeries₀ using 1
    dsimp only [M]
    ring
  have hMajorLower :
      singularSeries N * roughSignedConvolution x p N - a / 2 * x.X ≤
        (coefficient (roughMajorReference x p) N).re := by
    have h := (Complex.abs_re_le_norm _).trans (hReference x N hxR hNlo hNhi hEven)
    simp only [Complex.sub_re, Complex.ofReal_re] at h
    linarith only [h, neg_le_abs ((coefficient (roughMajorReference x p) N).re -
      singularSeries N * roughSignedConvolution x p N)]
  have hSieveN : (coefficient (fun α => roughLogSum x p .positive α ^ 2) N).re ≤
      (c.sieveBound + δ) * M := hSieve x N hxS hNlo hNhi hEven
  have hGold : x.damping N * goldbachWeight N ≤ c.threshold * M := by
    change LowRepresentationAt c.threshold N at hLow
    calc
      _ ≤ x.damping N * (c.threshold * N * singularSeries N) :=
        mul_le_mul_of_nonneg_left hLow.le (Real.exp_nonneg _)
      _ = _ := by dsimp only [M]; ring
  have hNegative : (coefficient (roughSquareError x p) N).re ≤ -(2 * δ) * M + a * x.X := by
    rw [hEq, Complex.sub_re]
    have hRet : c.threshold + (c.sieveBound + δ) -
        (1 - 2 * c.positiveDensityBound - c.negativeDensityBound ^ 2 - δ) = -(2 * δ) := by
      dsimp [δ, RoughLogCase.retainedProportion]
      ring
    have hBudget := congrArg (fun r : ℝ => r * M) hRet
    nlinarith only [roughSignedSquare_coefficient_le x p N, hPrime x N hxP hNhi, hGold,
      hSieveN, hMainLower, hMajorLower, hBudget]
  have h := mul_le_mul_of_nonneg_left hMain (show 0 ≤ 2 * δ by positivity)
  dsimp only [a] at hNegative ⊢
  nlinarith only [hNegative, h] -/

/- Archived historical estimate. /-- The three pairs of a low-representation threshold and a cumulative exponent in equation (1). -/
theorem roughLogLowRepresentationCount_bound (hGRH : DirichletLZerosOnLine) (c : RoughLogCase)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt c.threshold X : ℝ) ≤ C * X ^ (c.exponent + ε) := by
  obtain ⟨p, η, hη, hExp⟩ := RoughLogParameters.exists_exponent_le c ε hε
  have hγ : 0 < 1 / 2 - p.sampling.delta + η := by linarith [p.sampling.delta_lt]
  obtain ⟨C, hC, h⟩ := dyadicLowRepresentationAt_summation c.threshold _ hγ
    (dyadicLowRepresentationCount_of_squareError c.threshold p.sampling.delta η (fun x => roughSquareError x p)
      (roughLowRepresentation_errorCoefficient hGRH p) (roughWholeCircleSquareError hGRH p η hη))
  refine ⟨C, hC, fun X hX => (h X hX).trans ?_⟩
  exact mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ X) hExp) hC.le -/

/- Archived historical estimate. /-- The low-representation count at the smallest exponent in equation (1). -/
theorem lowRepresentationCount_bound (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (4 / 25) X : ℝ) ≤ C * X ^ (2 / 5 + ε) := by
  have h : RoughLogCase.oneTenth.exponent = (2 / 5 : ℝ) := by
    norm_num [RoughLogCase.exponent, RoughLogCase.endpoint]
  simpa only [RoughLogCase.threshold, h] using roughLogLowRepresentationCount_bound hGRH .oneTenth ε hε -/

/- Archived historical estimate. theorem lowRepresentationCount_bound_17_42 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (4 / 5) X : ℝ) ≤ C * X ^ (17 / 42 + ε) := by
  have h : RoughLogCase.twoOver21.exponent = (17 / 42 : ℝ) := by
    norm_num [RoughLogCase.exponent, RoughLogCase.endpoint]
  simpa only [RoughLogCase.threshold, h] using roughLogLowRepresentationCount_bound hGRH .twoOver21 ε hε -/

/- Archived historical estimate. theorem lowRepresentationCount_bound_203_500 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (87 / 100) X : ℝ) ≤ C * X ^ (203 / 500 + ε) := by
  have h : RoughLogCase.fortySevenOver500.exponent = (203 / 500 : ℝ) := by
    norm_num [RoughLogCase.exponent, RoughLogCase.endpoint]
  simpa only [RoughLogCase.threshold, h] using
    roughLogLowRepresentationCount_bound hGRH .fortySevenOver500 ε hε -/

/- Archived historical estimate. /-- The cumulative count of every even integer without a Goldbach representation. -/
theorem exceptionCount_bound (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (exceptionCount X : ℝ) ≤ C * X ^ (2 / 5 + ε) := by
  obtain ⟨C, hC, h⟩ := lowRepresentationCount_bound hGRH ε hε
  exact ⟨C, hC, fun X hX =>
    (Nat.cast_le.mpr (exceptionCount_le_lowRepresentationCountAt (4 / 25) (by norm_num) X)).trans (h X hX)⟩ -/

end LeanGoldbach
