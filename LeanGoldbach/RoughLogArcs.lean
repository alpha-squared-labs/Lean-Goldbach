/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.RoughLog
import LeanGoldbach.SquareError
import LeanGoldbach.FoldedSampling

/-! Local references and the signed square in equation (14) of the two-fifths proof. -/

noncomputable section

open Finset MeasureTheory
open scoped BigOperators ENNReal

namespace LeanGoldbach

variable {c : RoughLogCase}
/-- The rough logarithmic tuple weight is measurable in the real coordinates for either sign and either choice of prime avoidance. -/
theorem measurable_roughLogTupleWeight (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) (ordinary : Bool) (k : ℕ) :
    Measurable (roughLogTupleWeight x p part ordinary (k := k)) := by
  have hn : Measurable (fun t : Fin k → ℝ => ∏ i, t i) :=
    Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hScale (i : Fin k) : Measurable (fun t : Fin k → ℝ => roughAtomScale x (t i)) :=
    ((Real.measurable_log.comp (measurable_pi_apply i)).div_const _)
  have hBlock (S : Finset (Fin k)) :
      Measurable (fun t : Fin k → ℝ => roughBlockScale (fun i => roughAtomScale x (t i)) S) :=
    Finset.measurable_sum _ (fun i _ => hScale i)
  have hg : Continuous roughBlockWindow := by unfold roughBlockWindow; fun_prop
  have hψ : Continuous (roughSubsetWindow p) := by unfold roughSubsetWindow roughLowerCut; fun_prop
  have hd : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hw : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hC : Measurable (fun t : Fin k → ℝ => roughPartitionMultiplier (fun i => roughAtomScale x (t i))) := by
    unfold roughPartitionMultiplier
    exact Finset.measurable_sum _ (fun π _ => (Finset.measurable_fun_prod _
      (fun S _ => hg.measurable.comp (hBlock S))).const_mul _)
  have hP : Measurable (fun t : Fin k → ℝ => roughSubsetProduct p (fun i => roughAtomScale x (t i))) := by
    unfold roughSubsetProduct
    exact Finset.measurable_fun_prod _ (fun S _ => measurable_const.sub (hψ.measurable.comp (hBlock S)))
  have hO : Measurable (fun t : Fin k → ℝ => if ordinary then
      roughPrimeAvoidanceProduct p (fun i => roughAtomScale x (t i)) else 1) := by
    have ha : Continuous (roughPrimeAvoidanceProduct p (k := k)) := by
      unfold roughPrimeAvoidanceProduct roughPrimeSubsetWindow roughPrimePairWindow roughLowerCut roughBlockScale
      fun_prop
    cases ordinary
    · exact measurable_const
    · exact ha.measurable.comp (Measurable.of_eval hScale)
  have hp : Continuous part.multiplier := by
    cases part <;> unfold RoughLogPart.multiplier <;> fun_prop
  exact ((((Real.measurable_log.comp hn).mul (hd.measurable.comp hn)).mul
    (hw.measurable.comp hn)).mul ((hP.mul hO).mul (hp.measurable.comp hC))).div_const _
/-- The product of the gcd factors at the coordinates preceding a given index. -/
def roughGcdPrefix {k : ℕ} (g : Fin k → ℕ) (i : Fin k) : ℕ :=
  ∏ l ∈ (Finset.univ : Finset (Fin k)).filter (· < i), g l
/-- The tuples of divisors of q whose total product divides q, indexing the successive gcd layers. -/
def roughGcdLayers (q k : ℕ) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset (fun _ => q.divisors)).filter (fun g => (∏ i, g i) ∣ q)
/-- The atomic measure on prime powers with prescribed gcd against q, with masses given by the rough prime-power weights. -/
def roughDiscreteCoordinate (x : Scale) (q j g : ℕ) : Measure ℝ :=
  ∑ a ∈ (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g),
    ENNReal.ofReal (roughPrimePowerWeight x a j) • Measure.dirac ((a ^ j : ℕ) : ℝ)
/-- The continuous prime-coordinate measure with density equal to the rough prime window divided by the logarithm on the truncated range. -/
def roughContinuousCoordinate (x : Scale) : Measure ℝ :=
  (volume.restrict (Set.Icc 1 (x.X * x.log ^ 2))).withDensity
    (fun t => ENNReal.ofReal (roughPrimeWindow x t / Real.log t))
/-- The continuous rough prime-coordinate measure has finite mass. -/
private theorem finite_roughContinuousCoordinate (x : Scale) : IsFiniteMeasure (roughContinuousCoordinate x) := by
  have hy : 1 < roughPrimeCutoff x := Real.one_lt_rpow (by linarith [x.two_le]) (by norm_num)
  have hl : 0 < Real.log (roughPrimeCutoff x) := Real.log_pos hy
  let I := Set.Icc 1 (x.X * x.log ^ 2)
  let C := ENNReal.ofReal (Real.log (roughPrimeCutoff x))⁻¹
  have hBound (t : ℝ) : ENNReal.ofReal (roughPrimeWindow x t / Real.log t) ≤ C := by
    by_cases ht : t ≤ roughPrimeCutoff x
    · have hw : roughPrimeWindow x t = 0 := by
        apply Real.smoothTransition.zero_of_nonpos
        have ht' : t / roughPrimeCutoff x ≤ 1 :=
          (div_le_iff₀ (zero_lt_one.trans hy)).2 (by simpa using ht)
        linarith
      simp [hw]
    · have hlog := Real.log_le_log (zero_lt_one.trans hy) (lt_of_not_ge ht).le
      apply ENNReal.ofReal_le_ofReal
      calc
        _ ≤ 1 / Real.log t := div_le_div_of_nonneg_right (Real.smoothTransition.le_one _) (hl.le.trans hlog)
        _ ≤ (Real.log (roughPrimeCutoff x))⁻¹ := by
          rw [← one_div]
          exact one_div_le_one_div_of_le hl hlog
  refine ⟨?_⟩
  change (volume.restrict I).withDensity _ Set.univ < ⊤
  rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ]
  calc
    _ ≤ ∫⁻ _ : ℝ, C ∂volume.restrict I := lintegral_mono hBound
    _ < ⊤ := by
      rw [lintegral_const, Measure.restrict_apply_univ]
      exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top (by simp [I, Real.volume_Icc])
/-- Selected coordinates carry continuous mass only for exponent one and gcd one. Unselected coordinates retain the atomic measure at the residual modulus. -/
def roughMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ} (j g : Fin k → ℕ)
    (J : Finset (Fin k)) (i : Fin k) : Measure ℝ :=
  if i ∈ J then
    if j i = 1 ∧ g i = 1 then roughContinuousCoordinate x else 0
  else roughDiscreteCoordinate x (q / roughGcdPrefix g i) (j i) (g i)
/-- Each coordinate measure in the mixed rough prime-power expansion has finite mass. -/
private theorem finite_roughMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ} (j g : Fin k → ℕ)
    (J : Finset (Fin k)) (i : Fin k) : IsFiniteMeasure (roughMixedCoordinate x q j g J i) := by
  unfold roughMixedCoordinate
  split_ifs
  · exact finite_roughContinuousCoordinate x
  · infer_instance
  · unfold roughDiscreteCoordinate
    let hFinite (a : ℕ) :
        IsFiniteMeasure (ENNReal.ofReal (roughPrimePowerWeight x a (j i)) •
          Measure.dirac ((a ^ j i : ℕ) : ℝ)) :=
      (Measure.dirac _).smul_finite ENNReal.ofReal_ne_top
    infer_instance

/-- The principal-character reference with at least one ordinary prime coordinate replaced by its
continuous density. Prime powers of order at least two stay discrete. -/
def roughLogReference (x : Scale) (p : RoughLogParameters c) (part : RoughLogPart)
    (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 25, ∑ j ∈ roughExponents k, ∑ g ∈ roughGcdLayers q k,
    gaussPrincipal (q / ∏ i, g i) *
      ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
        (-1 : ℂ) ^ (J.card + 1) *
          ∫ t : Fin k → ℝ, (roughLogTupleWeight x p part (decide (∀ i, j i = 1)) t : ℂ) * e (β * ∏ i, t i)
            ∂(Measure.pi (roughMixedCoordinate x q j g J))
/-- At fixed denominator, the local major-arc reference for either rough signed part is measurable in the shift. -/
theorem measurable_roughLogReference (x : Scale) (p : RoughLogParameters c) (part : RoughLogPart)
    (q : ℕ) : Measurable (roughLogReference x p part q) := by
  unfold roughLogReference
  apply Finset.measurable_sum
  intro k _
  apply Finset.measurable_sum
  intro j _
  apply Finset.measurable_sum
  intro g _
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro J _
  apply Measurable.const_mul
  let hFinite (i : Fin k) := finite_roughMixedCoordinate x q j g J i
  let n (z : ℝ × (Fin k → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n :=
    Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have he : Continuous e := by unfold e; fun_prop
  have hw : Measurable (fun z : ℝ × (Fin k → ℝ) =>
      (roughLogTupleWeight x p part (decide (∀ i, j i = 1)) z.2 : ℂ)) :=
    Complex.measurable_ofReal.comp
      ((measurable_roughLogTupleWeight x p part (decide (∀ i, j i = 1)) k).comp measurable_snd)
  exact (hw.mul (he.measurable.comp (measurable_fst.mul hn))).stronglyMeasurable.integral_prod_right'
    (ν := Measure.pi (roughMixedCoordinate x q j g J)) |>.measurable
/-- The arc signal pairing a signed rough Fourier sum with its major-arc reference. -/
def roughLogSignal (p : RoughLogParameters c) (part : RoughLogPart) : ArcSignal where
  value x := roughLogSum x p part
  reference x := roughLogReference x p part
  continuous_value x := continuous_roughLogSum x p part
  measurable_reference x := measurable_roughLogReference x p part
/-- The arc signal obtained by subtracting the negative rough piece from the positive rough piece. -/
def roughComparisonSignal (p : RoughLogParameters c) : ArcSignal :=
  (roughLogSignal p .positive).sub (roughLogSignal p .negative)
/-- Each rough signed-part signal satisfies sampling truncation through its finite Fourier expansion. -/
theorem roughLogSignal_hasSamplingTruncation (p : RoughLogParameters c) (part : RoughLogPart) :
    (roughLogSignal p part).HasSamplingTruncation :=
  (roughLogSignal p part).hasSamplingTruncation_of_positiveSum
    (fun x => ⟨fun n => (roughLogCoefficient x p part n : ℂ), fun _ => rfl⟩)
/-- The Mangoldt signal minus the positive rough comparison signal, used in the first square. -/
def roughSquareLeft (p : RoughLogParameters c) : ArcSignal :=
  mangoldtSignal.sub (roughLogSignal p .positive)
/-- The negated negative-part signal used in the second square. -/
def roughSquareRight (p : RoughLogParameters c) : ArcSignal :=
  (roughLogSignal p .negative).neg
/-- The difference of the squares of the two rough comparison signals built for the signed-square estimate. -/
def roughSignedSquare (x : Scale) (p : RoughLogParameters c) : Circle → ℂ :=
  arcSquareDifference x (roughSquareLeft p) (roughSquareRight p)
/-- The difference of the major-arc references for the left and right squares. -/
def roughMajorReference (x : Scale) (p : RoughLogParameters c) : Circle → ℂ :=
  fun α => arcMajorSquare x (roughSquareLeft p) α - arcMajorSquare x (roughSquareRight p) α
/-- The approximation error for the rough signed square relative to its major-arc reference. -/
def roughSquareError (x : Scale) (p : RoughLogParameters c) : Circle → ℂ :=
  arcSquareError x (roughSquareLeft p) (roughSquareRight p)
/-- The rough signed square factors into the Mangoldt comparison error times a second linear combination of the Fourier sums. -/
theorem roughSignedSquare_factorization (x : Scale) (p : RoughLogParameters c) (α : Circle) :
    roughSignedSquare x p α =
      (smoothedMangoldt x α - roughLogComparison x p α) *
        (smoothedMangoldt x α + roughLogComparison x p α - 2 * roughLogSum x p .positive α) := by
  dsimp [roughSignedSquare, arcSquareDifference, roughSquareLeft, roughSquareRight, ArcSignal.sub,
    ArcSignal.neg, mangoldtSignal, roughLogSignal, roughLogComparison]
  ring

/- Archived historical estimate. /-- The local estimates for each signed part, by prime-power layers and Mellin separation. -/
theorem roughLog_arcBounds (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c)
    (part : RoughLogPart) : (roughLogSignal p part).HasArcBounds := by
  sorry -/

/-- The localized mass bound for the two signals used to choose the sample points. -/
theorem roughLog_foldedLargeValues (p : RoughLogParameters c)
    (hF : mangoldtSignal.HasArcBounds)
    (hT : (roughComparisonSignal p).HasArcBounds) :
    HasFoldedLargeValues p.sampling mangoldtSignal (roughComparisonSignal p) :=
  hasFoldedLargeValues_of_samplingTruncation p.sampling p.sampling.delta_lt.le _ _
    hF hT mangoldtSignal_hasSamplingTruncation
    ((roughLogSignal_hasSamplingTruncation p .positive).sub (roughLogSignal_hasSamplingTruncation p .negative))

/- Archived historical estimate. /-- The two telescoping expansions and the ordinary and prime-supported bilinear bounds. -/
theorem roughLog_sampleApproximation (p : RoughLogParameters c) :
    HasSampleApproximation p.sampling mangoldtSignal (roughComparisonSignal p) := by
  sorry -/

/- Archived historical estimate. theorem roughSignedSquare_heightBudget (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c) :
    HasHeightBudget p.sampling (roughSquareLeft p) (roughSquareRight p) := by
  have hF : mangoldtSignal.HasArcBounds := mangoldt_arcBounds hGRH
  have hT : (roughComparisonSignal p).HasArcBounds :=
    (roughLog_arcBounds hGRH p .positive).sub (roughLog_arcBounds hGRH p .negative)
  have h := largeDifferenceDenominators_heightIntervalBudget p.sampling mangoldtSignal
    (roughComparisonSignal p) (roughLog_foldedLargeValues p hF hT) (roughLog_sampleApproximation p)
  apply h.congr
  intro x α
  dsimp [roughSquareLeft, roughSquareRight, roughComparisonSignal, ArcSignal.sub, ArcSignal.neg]
  ring -/

/- Archived historical estimate. theorem roughSquareLeft_arcBounds (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c) :
    (roughSquareLeft p).HasArcBounds :=
  ArcSignal.HasArcBounds.sub (mangoldt_arcBounds hGRH) (roughLog_arcBounds hGRH p .positive) -/

/- Archived historical estimate. theorem roughSquareRight_arcBounds (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c) :
    (roughSquareRight p).HasArcBounds := (roughLog_arcBounds hGRH p .negative).neg -/

/- Archived historical estimate. /-- Equation (14), using the height budget for F − T and the arc estimates for F − V and −W. -/
theorem roughWholeCircleSquareError (hGRH : DirichletLZerosOnLine) (p : RoughLogParameters c)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (roughSquareError x p) 2 circleMeasure ∧
      squareIntegral (roughSquareError x p) Set.univ ≤ C * x.X ^ (5 / 2 - p.sampling.delta + ε) :=
  wholeCircleSquareError_of_heightBudget p.sampling (roughSquareLeft p) (roughSquareRight p)
    (roughSquareLeft_arcBounds hGRH p) (roughSquareRight_arcBounds hGRH p)
    (roughSignedSquare_heightBudget hGRH p) ε hε -/

end LeanGoldbach
