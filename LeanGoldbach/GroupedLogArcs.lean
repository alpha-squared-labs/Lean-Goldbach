/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.GroupedLog
import LeanGoldbach.RoughLogArcs

/-! The arc references and the two square errors whose combination gives (DLV-E43). -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal

namespace LeanGoldbach

variable {c : GroupedLogCase} {p : GroupedLogParameters c}

/-- The subgroup of short-factor primes bounds the number of rows on a rank-one line. -/
theorem groupedPrimeSupport_rankOne_bound (x : Scale) (p : GroupedLogParameters c)
    (rows : Finset GramRow) (g : ℕ) {k : ℕ} (S large : Finset (Fin k))
    (group : Fin k → ℕ) (a : GramRow → Fin k → ℕ) (e : ℝ)
    (hRank : rowRank rows = 1) (hPos : ∀ v ∈ rows, 0 < v 0)
    (hGcd : ∀ v ∈ rows, (gramRowGcd v : ℝ) < x.X ^ (p.sampling.delta + p.sampling.sigma))
    (hPrime : ∀ v ∈ rows, ∀ i ∈ S, (a v i).Prime)
    (hProduct : ∀ v ∈ rows, g * (v 0).natAbs = ∏ i ∈ S, a v i)
    (hWindow : ∀ v ∈ rows,
      groupedPrimeSupportWindow p (fun i => roughAtomScale x (a v i)) S large group ≠ 0)
    (hScale : ∀ v ∈ rows, ∀ B ∈ groupedPossibleMultipliers p (S \ large) group,
      ((∏ i ∈ B, a v i : ℕ) : ℝ) ≤ x.X ^ e) :
    (rows.card : ℝ) ≤ x.X ^ e := by
  refine gramRows_rankOne_card_le_of_gcd_le rows _ (Real.rpow_nonneg (by linarith [x.two_le]) _)
    hRank hPos fun v hv => ?_
  have hg : 0 < gramRowGcd v := Nat.gcd_pos_of_pos_left _ (Int.natAbs_pos.mpr (hPos v hv).ne')
  have hDiv : gramRowGcd v ∣ ∏ i ∈ S, a v i := by
    rw [← hProduct v hv]
    exact dvd_mul_of_dvd_right (Nat.gcd_dvd_left _ _) _
  obtain ⟨B, hB, hEq⟩ := groupedPrimeSupportWindow_divisor p x (a v) (hPrime v hv)
    (hWindow v hv) hg hDiv (hGcd v hv)
  rw [hEq]
  exact hScale v hv B hB
/-- For fixed exponents and marks, the grouped logarithmic tuple weight is measurable in its real coordinates. -/
theorem measurable_groupedLogTupleWeight (x : Scale) (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ) :
    Measurable (groupedLogTupleWeight x m piece I j) := by
  let n (t : Fin k → ℝ) := ∏ i, t i
  let θ (t : Fin k → ℝ) (i : Fin k) := roughAtomScale x (t i)
  have hn : Measurable n := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hθ : Measurable θ := Measurable.of_eval fun i =>
    (Real.measurable_log.comp (measurable_pi_apply i)).div_const _
  have hd : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hw : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hP : Continuous (groupedSubsetAvoidance p (k := k)) := by
    unfold groupedSubsetAvoidance groupedInterval groupedLowerCut roughBlockScale
    fun_prop
  have hO : Continuous (fun φ : Fin k → ℝ => if ∀ i, j i = 1 then groupedPrimeAvoidance p φ else 1) := by
    split_ifs
    · unfold groupedPrimeAvoidance groupedPrimeSupportWindow groupedSinglePrimeWindow
        groupedInterval groupedLowerCut roughBlockScale
      fun_prop
    · exact continuous_const
  have hC : Continuous (groupedPartitionMultiplier p (k := k)) := by
    unfold groupedPartitionMultiplier roughPartitionMultiplier groupedBlockWindow roughBlockScale
    fun_prop
  have hM : Continuous (fun θ : Fin k → ℝ => groupedTupleMultiplier m I j θ piece) := by
    cases piece with
    | positive =>
      change Continuous (fun θ : Fin k → ℝ => max (groupedPartitionMultiplier p θ) 0)
      exact hC.max continuous_const
    | negative =>
      change Continuous (fun θ : Fin k → ℝ => max (-(groupedPartitionMultiplier p θ)) 0)
      exact hC.neg.max continuous_const
    | compensation =>
      change Continuous (fun θ : Fin k → ℝ => if ∀ i ∈ I, j i = 1 then
        m.weight I θ * groupedLowerCut p.gap p.lower (roughBlockScale θ (Finset.univ \ I)) else 0)
      split_ifs
      · apply (m.weight_smooth I).continuous.mul
        unfold groupedLowerCut roughBlockScale
        fun_prop
      · exact continuous_const
  exact ((((Real.measurable_log.comp hn).mul (hd.measurable.comp hn)).mul (hw.measurable.comp hn)).mul
    (((hP.measurable.comp hθ).mul (hO.measurable.comp hθ)).mul (hM.measurable.comp hθ))).div_const _
/-- The continuous prime-coordinate measure with density given by the grouped prime window divided by the logarithm on the truncated range. -/
def groupedContinuousCoordinate (x : Scale) (cutoff : ℝ) : Measure ℝ :=
  (volume.restrict (Set.Icc 1 (x.X * x.log ^ 2))).withDensity
    (fun t => ENNReal.ofReal (groupedPrimeWindow cutoff t / Real.log t))
/-- The continuous prime-coordinate measure has finite mass whenever its cutoff exceeds one. -/
theorem finite_groupedContinuousCoordinate (x : Scale) (cutoff : ℝ) (hc : 1 < cutoff) :
    IsFiniteMeasure (groupedContinuousCoordinate x cutoff) := by
  have hlog := Real.log_pos hc
  let I := Set.Icc 1 (x.X * x.log ^ 2)
  let C := ENNReal.ofReal (Real.log cutoff)⁻¹
  have hBound (t : ℝ) : ENNReal.ofReal (groupedPrimeWindow cutoff t / Real.log t) ≤ C := by
    by_cases ht : t ≤ cutoff
    · have h : t / cutoff ≤ 1 := (div_le_iff₀ (zero_lt_one.trans hc)).mpr (by simpa using ht)
      rw [groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (by linarith : t / cutoff - 1 ≤ 0)]
      simp
    · have h := Real.log_le_log (zero_lt_one.trans hc) (lt_of_not_ge ht).le
      apply ENNReal.ofReal_le_ofReal
      calc
        _ ≤ 1 / Real.log t := div_le_div_of_nonneg_right (Real.smoothTransition.le_one _) (hlog.le.trans h)
        _ ≤ (Real.log cutoff)⁻¹ := by
          rw [← one_div]
          exact one_div_le_one_div_of_le hlog h
  refine ⟨?_⟩
  change (volume.restrict I).withDensity _ Set.univ < ⊤
  rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ]
  calc
    _ ≤ ∫⁻ _ : ℝ, C ∂volume.restrict I := lintegral_mono hBound
    _ < ⊤ := by
      rw [lintegral_const, Measure.restrict_apply_univ]
      exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top (by simp [I, Real.volume_Icc])
/-- The atomic measure on prime powers in a prescribed gcd layer, weighted with the grouped prime-power cutoff. -/
def groupedDiscreteCoordinate (x : Scale) (cutoff : ℝ) (q j g : ℕ) : Measure ℝ :=
  ∑ a ∈ (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g),
    ENNReal.ofReal (groupedPrimePowerWeight cutoff a j) • Measure.dirac ((a ^ j : ℕ) : ℝ)
/-- On selected coordinates keep the continuous measure only when the exponent and gcd are both one. Unselected coordinates carry the atomic measure at the residual modulus. -/
def groupedMixedCoordinate (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece)
    (q : ℕ) {k : ℕ} (j g : Fin k → ℕ) (I J : Finset (Fin k)) (i : Fin k) : Measure ℝ :=
  let cutoff := groupedPrimeCutoff x m piece I i
  if i ∈ J then
    if j i = 1 ∧ g i = 1 then groupedContinuousCoordinate x cutoff else 0
  else groupedDiscreteCoordinate x cutoff (q / roughGcdPrefix g i) (j i) (g i)
/-- Each coordinate measure used in the grouped discrete-to-continuous expansion has finite mass. -/
private theorem finite_groupedMixedCoordinate (x : Scale) (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) (q : ℕ) {k : ℕ} (j g : Fin k → ℕ)
    (I J : Finset (Fin k)) (i : Fin k) :
    IsFiniteMeasure (groupedMixedCoordinate x m piece q j g I J i) := by
  unfold groupedMixedCoordinate
  dsimp only
  split_ifs
  · exact finite_groupedContinuousCoordinate x _ (groupedPrimeCutoff_one_lt x m piece I i)
  · infer_instance
  · unfold groupedDiscreteCoordinate
    let hFinite (a : ℕ) :
        IsFiniteMeasure (ENNReal.ofReal (groupedPrimePowerWeight (groupedPrimeCutoff x m piece I i) a (j i)) •
          Measure.dirac ((a ^ j i : ℕ) : ℝ)) :=
      (Measure.dirac _).smul_finite ENNReal.ofReal_ne_top
    infer_instance
/-- The local major-arc reference at denominator q and shift β, summing the mixed coordinate integrals by inclusion–exclusion over replaced prime coordinates. -/
def groupedLogReference (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece)
    (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ I ∈ groupedMarkSets k piece,
    ∑ g ∈ roughGcdLayers q k, gaussPrincipal (q / ∏ i, g i) *
      ∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
        (-1 : ℂ) ^ (J.card + 1) *
          ∫ t : Fin k → ℝ, (groupedLogTupleWeight x m piece I j t : ℂ) * e (β * ∏ i, t i)
            ∂(Measure.pi (groupedMixedCoordinate x m piece q j g I J))
/-- The grouped local reference for each piece and denominator is measurable in the arc shift. -/
theorem measurable_groupedLogReference (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece)
    (q : ℕ) : Measurable (groupedLogReference x m piece q) := by
  unfold groupedLogReference
  apply Finset.measurable_sum
  intro k _
  apply Finset.measurable_sum
  intro j _
  apply Finset.measurable_sum
  intro I _
  apply Finset.measurable_sum
  intro g _
  apply Measurable.const_mul
  apply Finset.measurable_sum
  intro J _
  apply Measurable.const_mul
  let hFinite (i : Fin k) := finite_groupedMixedCoordinate x m piece q j g I J i
  let n (z : ℝ × (Fin k → ℝ)) := ∏ i, z.2 i
  have hn : Measurable n :=
    Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have he : Continuous e := by unfold e; fun_prop
  have hw : Measurable (fun z : ℝ × (Fin k → ℝ) => (groupedLogTupleWeight x m piece I j z.2 : ℂ)) :=
    Complex.measurable_ofReal.comp ((measurable_groupedLogTupleWeight x m piece I j).comp measurable_snd)
  exact (hw.mul (he.measurable.comp (measurable_fst.mul hn))).stronglyMeasurable.integral_prod_right'
    (ν := Measure.pi (groupedMixedCoordinate x m piece q j g I J)) |>.measurable
/-- The integrand for the continuous product density at u after eliminating the last prime coordinate, including the change-of-variables factor. -/
private def groupedLogDensityIntegrand (x : Scale) (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) {k : ℕ} (I : Finset (Fin (k + 1))) (u : ℝ) (v : Fin k → ℝ) : ℝ :=
  let product := ∏ i, v i
  let last := u / product
  let cutoff := groupedPrimeCutoff x m piece I (Fin.last k)
  groupedLogTupleWeight x m piece I (fun _ => 1) (Fin.snoc v last) *
    (groupedPrimeWindow cutoff last / (product * Real.log last))

/-- The fully continuous multiplicative density, using the final atom as the product coordinate. -/
def groupedLogDensity (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece) (u : ℝ) : ℝ :=
  if 0 < u then
    ∑ k ∈ range groupedMaxAtoms, ∑ I ∈ groupedMarkSets (k + 1) piece,
      ∫ v : Fin k → ℝ, groupedLogDensityIntegrand x m piece I u v
        ∂(Measure.pi (fun i : Fin k =>
          groupedContinuousCoordinate x (groupedPrimeCutoff x m piece I i.castSucc)))
  else 0
/-- The continuous grouped logarithmic density is measurable in the product variable. -/
theorem measurable_groupedLogDensity (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece) :
    Measurable (groupedLogDensity x m piece) := by
  unfold groupedLogDensity
  refine Measurable.ite (measurableSet_lt measurable_const measurable_id') ?_ measurable_const
  apply Finset.measurable_sum
  intro k _
  apply Finset.measurable_sum
  intro I _
  let cutoff (i : Fin (k + 1)) := groupedPrimeCutoff x m piece I i
  let μ (i : Fin k) := groupedContinuousCoordinate x (cutoff i.castSucc)
  let hFinite (i : Fin k) := finite_groupedContinuousCoordinate x _ (groupedPrimeCutoff_one_lt x m piece I i.castSucc)
  let product (v : ℝ × (Fin k → ℝ)) : ℝ := ∏ i, v.2 i
  let last (v : ℝ × (Fin k → ℝ)) : ℝ := v.1 / product v
  have hProduct : Measurable product :=
    Finset.measurable_fun_prod _ (fun i _ => (measurable_pi_apply i).comp measurable_snd)
  have hLast : Measurable last := measurable_fst.div hProduct
  have hTuple : Measurable (fun v : ℝ × (Fin k → ℝ) => (Fin.snoc v.2 (last v) : Fin (k + 1) → ℝ)) := by
    refine Measurable.of_eval (fun i => Fin.lastCases ?_ (fun j => ?_) i)
    · simpa only [Fin.snoc_last] using hLast
    · simpa only [Fin.snoc_castSucc, Function.comp_def] using (measurable_pi_apply j).comp measurable_snd
  have hWindow : Continuous (groupedPrimeWindow (cutoff (Fin.last k))) := by
    unfold groupedPrimeWindow
    fun_prop
  have hWeight := (measurable_groupedLogTupleWeight x m piece I (fun _ => 1)).comp hTuple
  have hIntegrand := hWeight.mul ((hWindow.measurable.comp hLast).div (hProduct.mul (Real.measurable_log.comp hLast)))
  exact (hIntegrand.stronglyMeasurable.integral_prod_right' (ν := Measure.pi μ)).measurable
/-- The continuous grouped logarithmic density is nonnegative at every real argument. -/
theorem groupedLogDensity_nonneg (x : Scale) (m : GroupedLogMarking p) (piece : GroupedLogPiece)
    (u : ℝ) : 0 ≤ groupedLogDensity x m piece u := by
  unfold groupedLogDensity
  split_ifs with hu
  · apply sum_nonneg
    intro k _
    apply sum_nonneg
    intro I _
    let cutoff (i : Fin (k + 1)) := groupedPrimeCutoff x m piece I i
    let μ (i : Fin k) := groupedContinuousCoordinate x (cutoff i.castSucc)
    let hFinite (i : Fin k) := finite_groupedContinuousCoordinate x _ (groupedPrimeCutoff_one_lt x m piece I i.castSucc)
    have hCoord (i : Fin k) : ∀ᵐ t ∂μ i, 1 ≤ t :=
      (withDensity_absolutelyContinuous _ _).ae_le
        ((ae_restrict_mem (μ := volume) (measurableSet_Icc (a := (1 : ℝ)) (b := x.X * x.log ^ 2))).mono
          (fun _ ht => ht.1))
    have hAll : ∀ᵐ v ∂Measure.pi μ, ∀ i, 1 ≤ v i :=
      Filter.eventually_all.mpr fun i => (Measure.tendsto_eval_ae_ae (i := i)).eventually (hCoord i)
    apply integral_nonneg_of_ae
    filter_upwards [hAll] with v hv
    let product := ∏ i, v i
    have hProduct : 1 ≤ product := Finset.one_le_prod₀ (fun i _ => hv i)
    have hP₀ : 0 < product := zero_lt_one.trans_le hProduct
    have hCutoff : 1 < cutoff (Fin.last k) := groupedPrimeCutoff_one_lt x m piece I (Fin.last k)
    change 0 ≤ groupedLogTupleWeight x m piece I (fun _ => 1) (Fin.snoc v (u / product)) *
      (groupedPrimeWindow (cutoff (Fin.last k)) (u / product) / (product * Real.log (u / product)))
    by_cases h : u / product ≤ cutoff (Fin.last k)
    · have hRatio := (div_le_one (zero_lt_one.trans hCutoff)).mpr h
      simp [groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hRatio)]
    · have hLast : 1 < u / product := hCutoff.trans (lt_of_not_ge h)
      apply mul_nonneg (groupedLogTupleWeight_nonneg x m piece I _ _ ?_)
        (div_nonneg (Real.smoothTransition.nonneg _) (mul_nonneg hP₀.le (Real.log_pos hLast).le))
      rw [Fin.prod_univ_castSucc]
      simp only [Fin.snoc_castSucc, Fin.snoc_last]
      exact one_le_mul_of_one_le_of_one_le hProduct hLast.le
  · exact le_rfl
/-- The arc signal pairing a grouped logarithmic Fourier sum with its denominator-dependent major-arc reference. -/
def groupedLogSignal (m : GroupedLogMarking p) (piece : GroupedLogPiece) : ArcSignal where
  value x := groupedLogSum x m piece
  reference x := groupedLogReference x m piece
  continuous_value x := continuous_groupedLogSum x m piece
  measurable_reference x := measurable_groupedLogReference x m piece
/-- Each grouped logarithmic signal has an exact sampling truncation through its finite Fourier expansion. -/
theorem groupedLogSignal_hasSamplingTruncation (m : GroupedLogMarking p) (piece : GroupedLogPiece) :
    (groupedLogSignal m piece).HasSamplingTruncation :=
  (groupedLogSignal m piece).hasSamplingTruncation_of_positiveSum
    (fun x => ⟨fun n => (groupedLogCoefficient x m piece n : ℂ), fun _ => rfl⟩)
/-- The signed grouped comparison signal obtained by subtracting the negative piece from the positive piece. -/
def groupedComparisonSignal (m : GroupedLogMarking p) : ArcSignal :=
  (groupedLogSignal m .positive).sub (groupedLogSignal m .negative)
/-- Twice the grouped compensation signal, used in comparing the two cross-term signals. -/
def groupedCompensationDouble (m : GroupedLogMarking p) : ArcSignal :=
  (groupedLogSignal m .compensation).sub (groupedLogSignal m .compensation).neg
/-- The zero signal obtained by subtracting the grouped compensation signal from itself. -/
def groupedCompensationZero (m : GroupedLogMarking p) : ArcSignal :=
  (groupedLogSignal m .compensation).sub (groupedLogSignal m .compensation)
/-- The sum of the negative comparison and compensation signals in the cross-term square. -/
def groupedCrossLeft (m : GroupedLogMarking p) : ArcSignal :=
  (groupedLogSignal m .negative).sub (groupedLogSignal m .compensation).neg
/-- The negative comparison signal minus the compensation signal in the cross-term square. -/
def groupedCrossRight (m : GroupedLogMarking p) : ArcSignal :=
  (groupedLogSignal m .negative).sub (groupedLogSignal m .compensation)
/-- The difference of the Mangoldt and comparison squares corrected by half the difference of the two cross-term squares. -/
def groupedSignedSquare (x : Scale) (m : GroupedLogMarking p) (α : Circle) : ℂ :=
  arcSquareDifference x mangoldtSignal (groupedComparisonSignal m) α -
    (1 / 2 : ℂ) * arcSquareDifference x (groupedCrossLeft m) (groupedCrossRight m) α
/-- The major-arc square reference for the grouped comparison with its compensation correction. -/
def groupedMajorReference (x : Scale) (m : GroupedLogMarking p) (α : Circle) : ℂ :=
  (arcMajorSquare x mangoldtSignal α - arcMajorSquare x (groupedComparisonSignal m) α) -
    (1 / 2 : ℂ) * (arcMajorSquare x (groupedCrossLeft m) α - arcMajorSquare x (groupedCrossRight m) α)
/-- The denominator-local major-arc expression subtracting the signed comparison square and twice the compensation–negative product from the Mangoldt square. -/
def groupedLocalMajorReference (x : Scale) (m : GroupedLogMarking p) (q : ℕ) (β : ℝ) : ℂ :=
  mangoldtReference x q β ^ 2 -
    (groupedLogReference x m .positive q β - groupedLogReference x m .negative q β) ^ 2 -
    2 * groupedLogReference x m .compensation q β * groupedLogReference x m .negative q β
/-- At each denominator the local grouped major-arc square reference is measurable in the arc shift. -/
theorem measurable_groupedLocalMajorReference (x : Scale) (m : GroupedLogMarking p) (q : ℕ) :
    Measurable (groupedLocalMajorReference x m q) := by
  have hF := (continuous_mangoldtReference x q).measurable
  have hU := measurable_groupedLogReference x m .positive q
  have hS := measurable_groupedLogReference x m .negative q
  have hD := measurable_groupedLogReference x m .compensation q
  exact ((hF.pow_const 2).sub ((hU.sub hS).pow_const 2)).sub ((measurable_const.mul hD).mul hS)
/-- For scale at least 16, the grouped major-arc reference is the piecewise extension of its denominator-local formula. -/
theorem groupedMajorReference_eq_piecewise (x : Scale) (m : GroupedLogMarking p) (hX : 16 ≤ x.X) :
    groupedMajorReference x m = piecewiseReference x.Q0 x.majorRadius (groupedLocalMajorReference x m) := by
  funext α
  by_cases h : α ∈ x.majorArcs
  · obtain ⟨q, hq, a, ha, β, hβ, rfl⟩ := h
    have hRef (ref : ℕ → ℝ → ℂ) :
        piecewiseReference x.Q0 x.majorRadius ref (rationalPoint q a + (β : Circle)) = ref q β :=
      piecewiseReference_eq_of_arcPoint x hX ref hq ha hβ
    simp only [groupedMajorReference, arcMajorSquare, hRef,
      groupedLocalMajorReference, mangoldtSignal, groupedComparisonSignal, groupedCrossLeft, groupedCrossRight,
      groupedLogSignal, ArcSignal.sub, ArcSignal.neg]
    ring
  · change α ∈ x.minorArcs at h
    simp [groupedMajorReference, arcMajorSquare, piecewiseReference_eq_zero_of_mem_minorArcs x _ h]
/-- The grouped square error combines the comparison and cross-term major-arc approximation errors with their signed-square coefficients. -/
def groupedSquareError (x : Scale) (m : GroupedLogMarking p) (α : Circle) : ℂ :=
  arcSquareError x mangoldtSignal (groupedComparisonSignal m) α -
    (1 / 2 : ℂ) * arcSquareError x (groupedCrossLeft m) (groupedCrossRight m) α

/-- In (DLV-E43) at h = 0, the signed square expands into the Mangoldt square, the two comparison squares, and the cross term coupling the negative piece to the positive piece minus compensation. -/
theorem groupedSignedSquare_factorization (x : Scale) (m : GroupedLogMarking p) (α : Circle) :
    groupedSignedSquare x m α = smoothedMangoldt x α ^ 2 -
      groupedLogSum x m .positive α ^ 2 - groupedLogSum x m .negative α ^ 2 +
      2 * ((groupedLogSum x m .positive α - groupedLogSum x m .compensation α) *
        groupedLogSum x m .negative α) := by
  dsimp [groupedSignedSquare, arcSquareDifference, groupedComparisonSignal, groupedCrossLeft,
    groupedCrossRight, groupedLogSignal, mangoldtSignal, ArcSignal.sub, ArcSignal.neg]
  ring
/-- The grouped square error equals the signed square minus its major-arc reference. -/
theorem groupedSquareError_eq_sub (x : Scale) (m : GroupedLogMarking p) :
    groupedSquareError x m = fun α => groupedSignedSquare x m α - groupedMajorReference x m α := by
  funext α
  unfold groupedSquareError groupedSignedSquare groupedMajorReference arcSquareError
  ring
/-- The corrected signed square is continuous on the circle. -/
theorem continuous_groupedSignedSquare (x : Scale) (m : GroupedLogMarking p) :
    Continuous (groupedSignedSquare x m) :=
  ((mangoldtSignal.continuous_value x).pow 2 |>.sub (((groupedComparisonSignal m).continuous_value x).pow 2)).sub
    (continuous_const.mul ((((groupedCrossLeft m).continuous_value x).pow 2).sub
      (((groupedCrossRight m).continuous_value x).pow 2)))

/- Archived historical estimate. theorem groupedLog_arcBounds (hGRH : DirichletLZerosOnLine) (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) : (groupedLogSignal m piece).HasArcBounds := by
  sorry -/

/- Archived historical estimate. /-- The two folded local-mass bounds used in the proof of (DLV-E43). -/
theorem groupedLog_foldedLargeValues (hGRH : DirichletLZerosOnLine) (m : GroupedLogMarking p) :
    HasFoldedLargeValues p.sampling mangoldtSignal (groupedComparisonSignal m) ∧
      HasFoldedLargeValues p.sampling (groupedCompensationDouble m) (groupedCompensationZero m) := by
  have hU := groupedLog_arcBounds hGRH m .positive
  have hS := groupedLog_arcBounds hGRH m .negative
  have hD := groupedLog_arcBounds hGRH m .compensation
  have ht := groupedLogSignal_hasSamplingTruncation m
  exact ⟨hasFoldedLargeValues_of_samplingTruncation p.sampling p.sampling.delta_lt.le _ _
    (mangoldt_arcBounds hGRH) (hU.sub hS) mangoldtSignal_hasSamplingTruncation
      ((ht .positive).sub (ht .negative)),
    hasFoldedLargeValues_of_samplingTruncation p.sampling p.sampling.delta_lt.le _ _
      (hD.sub hD.neg) (hD.sub hD) ((ht .compensation).sub (ht .compensation).neg)
        ((ht .compensation).sub (ht .compensation))⟩ -/

/- Archived historical estimate. /-- First the rough-number truncation, then the grouped windows via (DLV-E40). -/
theorem groupedLog_sampleApproximation (m : GroupedLogMarking p) :
    HasSampleApproximation p.sampling mangoldtSignal (groupedComparisonSignal m) := by
  sorry -/

/- Archived historical estimate. /-- The long free cofactor and the same grouped windows control the compensation on its own. -/
theorem groupedCompensation_sampleApproximation (m : GroupedLogMarking p) :
    HasSampleApproximation p.sampling (groupedCompensationDouble m) (groupedCompensationZero m) := by
  sorry -/
/-- A height budget for the doubled compensation signal against zero transfers to the two cross-term signals. -/
theorem groupedCross_heightBudget (m : GroupedLogMarking p)
    (h : HasHeightBudget p.sampling (groupedCompensationDouble m) (groupedCompensationZero m)) :
    HasHeightBudget p.sampling (groupedCrossLeft m) (groupedCrossRight m) := by
  apply h.congr
  intro x α
  dsimp [groupedCrossLeft, groupedCrossRight, groupedCompensationDouble, groupedCompensationZero,
    ArcSignal.sub, ArcSignal.neg]
  ring

/- Archived historical estimate. theorem groupedWholeCircleSquareError (hGRH : DirichletLZerosOnLine) (m : GroupedLogMarking p)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (groupedSquareError x m) 2 circleMeasure ∧
      squareIntegral (groupedSquareError x m) Set.univ ≤ C * x.X ^ (5 / 2 - p.sampling.delta + ε) := by
  let F := mangoldtSignal
  let T := groupedComparisonSignal m
  let L := groupedCrossLeft m
  let R := groupedCrossRight m
  have hF : F.HasArcBounds := mangoldt_arcBounds hGRH
  have hU := groupedLog_arcBounds hGRH m .positive
  have hS := groupedLog_arcBounds hGRH m .negative
  have hD := groupedLog_arcBounds hGRH m .compensation
  have hT : T.HasArcBounds := hU.sub hS
  have hL : L.HasArcBounds := hS.sub hD.neg
  have hR : R.HasArcBounds := hS.sub hD
  obtain ⟨hFoldT, hFoldD⟩ := groupedLog_foldedLargeValues hGRH m
  have hBudgetT := largeDifferenceDenominators_heightIntervalBudget p.sampling F T hFoldT
    (groupedLog_sampleApproximation m)
  have hBudgetD := largeDifferenceDenominators_heightIntervalBudget p.sampling _ _ hFoldD
    (groupedCompensation_sampleApproximation m)
  obtain ⟨C₁, X₁, hC₁, hX₁, hM₁⟩ := wholeCircleSquareError_of_heightBudget p.sampling F T hF hT hBudgetT ε hε
  obtain ⟨C₂, X₂, hC₂, hX₂, hM₂⟩ := wholeCircleSquareError_of_heightBudget p.sampling L R hL hR
    (groupedCross_heightBudget m hBudgetD) ε hε
  refine ⟨2 * (C₁ + C₂), max X₁ X₂, by positivity, hX₁.trans (le_max_left _ _), ?_⟩
  intro x hx
  obtain ⟨hLp₁, hSq₁⟩ := hM₁ x ((le_max_left _ _).trans hx)
  obtain ⟨hLp₂, hSq₂⟩ := hM₂ x ((le_max_right _ _).trans hx)
  exact ⟨hLp₁.sub (hLp₂.const_mul (1 / 2 : ℂ)), by
    let f := arcSquareError x F T
    let g := arcSquareError x L R
    have h₁ : Integrable (fun α => ‖f α‖ ^ 2) circleMeasure :=
      (memLp_two_iff_integrable_sq_norm hLp₁.aestronglyMeasurable).mp hLp₁
    have h₂ : Integrable (fun α => ‖g α‖ ^ 2) circleMeasure :=
      (memLp_two_iff_integrable_sq_norm hLp₂.aestronglyMeasurable).mp hLp₂
    have hTwo : ‖(1 / 2 : ℂ)‖ ≤ 1 := by norm_num [norm_div]
    have hpoint (α : Circle) : ‖groupedSquareError x m α‖ ^ 2 ≤
        2 * (‖f α‖ ^ 2 + ‖g α‖ ^ 2) := by
      have hNorm : ‖groupedSquareError x m α‖ ≤ ‖f α‖ + ‖g α‖ :=
        (norm_sub_le (f α) ((1 / 2 : ℂ) * g α)).trans (add_le_add_right
          ((norm_mul _ _).trans_le (mul_le_of_le_one_left (norm_nonneg _) hTwo)) _)
      exact (pow_le_pow_left₀ (norm_nonneg _) hNorm 2).trans
        (by nlinarith only [sq_nonneg (‖f α‖ - ‖g α‖)])
    calc
      _ ≤ 2 * (squareIntegral f Set.univ + squareIntegral g Set.univ) := by
        unfold squareIntegral
        simp only [Measure.restrict_univ]
        rw [← integral_add h₁ h₂, ← integral_const_mul]
        exact integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => sq_nonneg _))
          ((h₁.add h₂).const_mul _) (Filter.Eventually.of_forall hpoint)
      _ ≤ _ := by
        rw [mul_assoc, add_mul]
        exact mul_le_mul_of_nonneg_left (add_le_add hSq₁ hSq₂) (by norm_num)⟩ -/

end LeanGoldbach
