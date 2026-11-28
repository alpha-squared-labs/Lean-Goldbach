/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.GroupedLogArcs
import LeanGoldbach.GroupedCoverage
import LeanGoldbach.MajorArcCoefficients
import LeanGoldbach.RoughLogExceptionalSet

/-! Archived grouped-log exceptional-set estimates. The earlier declarations below are inactive. -/
/-
noncomputable section

open Finset MeasureTheory
open scoped ENNReal

namespace LeanGoldbach

variable {c : GroupedLogCase} {p : GroupedLogParameters c}

def groupedLogConvolution (x : Scale) (m : GroupedLogMarking p) (n : ℝ) : ℝ :=
  groupedCrossConvolution x (groupedLogDensity x m .positive) (groupedLogDensity x m .negative)
    (groupedLogDensity x m .compensation) n

/-- The main term of (DLV-E43), with the entire positive-negative cross term. -/
def groupedExactConvolution (x : Scale) (m : GroupedLogMarking p) (n : ℝ) : ℝ :=
  groupedLogConvolution x m n + 2 *
    ∫ u, groupedLogDensity x m .positive u * groupedLogDensity x m .negative (n - u)

theorem groupedLogConvolution_le_exact (x : Scale) (m : GroupedLogMarking p) (n : ℝ) :
    groupedLogConvolution x m n ≤ groupedExactConvolution x m n := by
  apply le_add_of_nonneg_right
  exact mul_nonneg (by norm_num) (integral_nonneg fun u =>
    mul_nonneg (groupedLogDensity_nonneg x m .positive u) (groupedLogDensity_nonneg x m .negative (n - u)))

def groupedCompensationCrossTerm (x : Scale) (m : GroupedLogMarking p) (α : Circle) : ℂ :=
  (groupedLogSum x m .positive α - groupedLogSum x m .compensation α) *
    groupedLogSum x m .negative α

theorem groupedCompensationCrossTerm_coefficient (x : Scale) (m : GroupedLogMarking p) (N : ℕ)
    (hN : N ≤ x.H0) :
    (coefficient (groupedCompensationCrossTerm x m) N).re =
      ∑ n ∈ Ioo 0 N, (groupedLogCoefficient x m .positive n -
        groupedLogCoefficient x m .compensation n) * groupedLogCoefficient x m .negative (N - n) := by
  let K := Icc 1 x.H0
  let A (n : ℕ) := groupedLogCoefficient x m .positive n - groupedLogCoefficient x m .compensation n
  let B := groupedLogCoefficient x m .negative
  let a (w : ℕ → ℝ) (n : ℕ) : ℂ := if n ∈ K then (w n : ℂ) else 0
  have hsum (w : ℕ → ℝ) : Summable fun n => ‖a w n‖ :=
    summable_of_hasFiniteSupport (K.finite_toSet.subset fun n hn => by
      by_contra! hnK
      change n ∉ K at hnK
      exact hn (by simp [a, hnK]))
  have hSeries (w : ℕ → ℝ) (α : Circle) :
      (∑' n, a w n * frequency n α) = ∑ n ∈ K, (w n : ℂ) * frequency n α := by
    rw [tsum_eq_sum (s := K) (fun n hn => by simp [a, hn])]
    exact sum_congr rfl (fun n hn => by simp [a, hn])
  have hCross : groupedCompensationCrossTerm x m = fun α =>
      (∑' n, a A n * frequency n α) * (∑' n, a B n * frequency n α) := by
    funext α
    rw [hSeries, hSeries]
    unfold groupedCompensationCrossTerm groupedLogSum
    unfold K A B
    push_cast
    simp_rw [sub_mul, Finset.sum_sub_distrib]
    rw [sub_mul]
  rw [hCross, coefficient_mul_tsum_frequency _ _ (hsum A) (hsum B), Complex.re_sum,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  have hsub : Ioo 0 N ⊆ range (N + 1) := by
    intro n hn
    exact mem_range.mpr ((mem_Ioo.mp hn).2.trans (Nat.lt_succ_self _))
  rw [← Finset.sum_subset hsub (fun n hn hn' => ?_)]
  · apply Finset.sum_congr rfl
    intro n hn
    obtain ⟨hlo, hhi⟩ := mem_Ioo.mp hn
    have hna : n ∈ K := mem_Icc.mpr ⟨hlo, hhi.le.trans hN⟩
    have hnb : N - n ∈ K := mem_Icc.mpr ⟨by omega, (Nat.sub_le _ _).trans hN⟩
    simp only [a, hna, hnb, ite_true, ← Complex.ofReal_mul, Complex.ofReal_re, A, B]
  · have hnN := mem_range.mp hn
    have hb : n = 0 ∨ n = N := by
      by_contra! h
      exact hn' (mem_Ioo.mpr ⟨by omega, by omega⟩)
    rcases hb with rfl | rfl <;> simp [a, K]

/-- Domination on the central squarefree window and the continuous bounds in (DLV-E44). -/
structure GroupedMarkingCertificate (m : GroupedLogMarking p) (loss : ℝ) : Prop where
  coverage : ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (n : ℕ),
    X₀ ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) → (n : ℝ) ≤ 2 * x.X → Squarefree n →
    groupedLogCoefficient x m .positive n ≤ groupedLogCoefficient x m .compensation n
  density : ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
    ∃ U S D : ℝ → ℝ, Measurable U ∧ Measurable S ∧ Measurable D ∧
      (∀ᵐ u ∂volume, 0 ≤ U u ∧ U u ≤ c.positiveDensityBound * dampedPositiveDensity x u) ∧
      (∀ᵐ u ∂volume, 0 ≤ S u ∧ S u ≤ c.negativeDensityBound * dampedPositiveDensity x u) ∧
      (∀ᵐ u ∂volume, 0 ≤ D u ∧ D u ≤ c.compensationDensityBound * dampedPositiveDensity x u) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
        groupedCrossConvolution x U S D N - loss * (N * x.damping N) ≤ groupedLogConvolution x m N

/-- Only the small addends and those with a large square divisor can violate the coverage bound. -/
theorem GroupedMarkingCertificate.crossTerm_le {m : GroupedLogMarking p} {loss : ℝ}
    (hMark : GroupedMarkingCertificate m loss) (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → (N : ℝ) ≤ 2 * x.X →
      (coefficient (groupedCompensationCrossTerm x m) N).re ≤ ε * x.X := by
  classical
  obtain ⟨Y₁, hY₁, hCoverage⟩ := hMark.coverage
  obtain ⟨C, hC, hCoeffs⟩ := groupedLogCoefficient_le_log (c := c)
  obtain ⟨Y₂, _, hBudget⟩ := eventually_groupedCoverageBudget_le (C := C) p.roughExponent_pos hε
  refine ⟨max Y₁ (max Y₂ (Real.exp 2)), hY₁.trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  simp only [max_le_iff] at hx
  obtain ⟨hx₁, hx₂, hx₃⟩ := hx
  let z := p.roughExponent
  let B := groupedBadAddends N ⌊x.X / x.log ^ 8⌋₊ ⌈x.X ^ z⌉₊
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLog : 2 ≤ x.log := (Real.le_log_iff_exp_le (by positivity)).mpr (by linarith only [hx₃, hX])
  have hLog₂ : 2 ≤ x.log ^ 2 := by nlinarith only [hLog, sq_nonneg (x.log - 2)]
  have hH : N ≤ x.H0 := Nat.le_floor (hN.trans (by
    rw [mul_comm (2 : ℝ) x.X]
    exact mul_le_mul_of_nonneg_left hLog₂ hX.le))
  obtain ⟨hCut, hSmallBudget⟩ := hBudget x hx₂
  rw [groupedCompensationCrossTerm_coefficient x m N hH]
  let U := groupedLogCoefficient x m .positive
  let S := groupedLogCoefficient x m .negative
  let D := groupedLogCoefficient x m .compensation
  have hLogBound (n : ℕ) (hn₀ : 0 < n) (hn : n ≤ N) : Real.log (n : ℝ) ≤ x.log :=
    Real.log_le_log (Nat.cast_pos.mpr hn₀) ((Nat.cast_le.mpr hn).trans hN)
  have hGood (n : ℕ) (hn : n ∈ Ioo 0 N) (hnB : n ∉ B) : U n ≤ D n := by
    obtain ⟨hlo, hhi⟩ := mem_Ioo.mp hn
    by_cases hPos : 0 < U n
    · have hnN : n ∈ Icc 1 N := mem_Icc.mpr ⟨hlo, hhi.le⟩
      have hWindow : x.X / x.log ^ 8 ≤ (n : ℝ) := by
        by_contra! hnsmall
        exact hnB (mem_groupedBadAddends_iff.mpr ⟨hnN, Or.inl (Nat.le_floor hnsmall.le)⟩)
      have hSq : Squarefree n := by
        by_contra hSq
        rw [Nat.squarefree_iff_prime_squarefree] at hSq
        push Not at hSq
        obtain ⟨q, hq, hqdiv⟩ := hSq
        have hqd : q ∣ n := (dvd_mul_right q q).trans hqdiv
        have hqLarge := groupedPositive_primeDivisor_gt x m hPos hq hqd
        exact hnB (mem_groupedBadAddends_iff.mpr ⟨hnN, Or.inr
          ⟨q, Nat.ceil_le.mpr hqLarge.le, by simpa only [pow_two] using hqdiv⟩⟩)
      exact hCoverage x n hx₁ hWindow ((Nat.cast_le.mpr hhi.le).trans hN) hSq
    · exact (le_of_not_gt hPos).trans (groupedLogCoefficient_nonneg x m .compensation n)
  have hTerm (n : ℕ) (hn : n ∈ Ioo 0 N) :
      (U n - D n) * S (N - n) ≤ if n ∈ B then (C * x.log) ^ 2 else 0 := by
    have hS₀ := groupedLogCoefficient_nonneg x m .negative (N - n)
    by_cases hBad : n ∈ B
    · obtain ⟨hlo, hhi⟩ := mem_Ioo.mp hn
      have hU := (hCoeffs x m .positive (by decide) n).trans
        (mul_le_mul_of_nonneg_left (hLogBound n hlo hhi.le) hC.le)
      have hS := (hCoeffs x m .negative (by decide) (N - n)).trans
        (mul_le_mul_of_nonneg_left (hLogBound (N - n) (by omega) (Nat.sub_le _ _)) hC.le)
      rw [ite_eq_left hBad, pow_two]
      exact mul_le_mul ((sub_le_self _ (groupedLogCoefficient_nonneg x m .compensation n)).trans hU)
        hS hS₀ (mul_nonneg hC.le (by linarith))
    · rw [ite_eq_right hBad]
      exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (hGood n hn hBad)) hS₀
  calc
    _ ≤ ∑ n ∈ Ioo 0 N, if n ∈ B then (C * x.log) ^ 2 else 0 := Finset.sum_le_sum hTerm
    _ ≤ (B.card : ℝ) * (C * x.log) ^ 2 := by
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Finset.card_le_card fun n hn => (mem_filter.mp hn).2))
        (sq_nonneg _)
    _ ≤ ε * x.X := by
      have hCount := card_groupedBadAddends_le (N := N) (small := ⌊x.X / x.log ^ 8⌋₊) hCut
      have hFloor := Nat.floor_le (show 0 ≤ x.X / x.log ^ 8 by positivity)
      have hTail : 2 * (N : ℝ) / x.X ^ z ≤ 4 * x.X ^ (1 - z) := by
        rw [Real.rpow_sub hX, Real.rpow_one, ← mul_div_assoc]
        exact div_le_div_of_nonneg_right (by linarith only [hN]) (Real.rpow_nonneg hX.le _)
      have hCount' := mul_le_mul_of_nonneg_right ((show (B.card : ℝ) ≤ _ from hCount).trans
        (add_le_add hFloor hTail)) (sq_nonneg (C * x.log))
      have hNonneg : 0 ≤ (x.X / x.log ^ 8 + 4 * x.X ^ (1 - z)) * (C * x.log) ^ 2 := by positivity
      linarith only [hCount', hNonneg, hSmallBudget]

/-- Construct the marking from the high triples, their low complements, and the grouped residual
families. The choice includes the rounding and truncation losses in (DLV-E41)–(DLV-E45). -/
theorem groupedLogMarks_exist (c : GroupedLogCase) (loss : ℝ) (hLoss : 0 < loss) :
    ∃ (p : GroupedLogParameters c) (m : GroupedLogMarking p),
      p.gap ≤ loss ∧ GroupedMarkingCertificate m loss := by
  sorry

theorem GroupedMarkingCertificate.convolution_lower {m : GroupedLogMarking p} {loss : ℝ}
    (h : GroupedMarkingCertificate m loss) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ),
      X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
      (c.retainedProportion - loss) * (N * x.damping N) ≤ groupedLogConvolution x m N := by
  obtain ⟨X₀, hX₀, hD⟩ := h.density
  refine ⟨X₀, hX₀, ?_⟩
  intro x N hx hlo hhi
  obtain ⟨U, S, D, hU, hS, hD, hUb, hSb, hDb, hApprox⟩ := hD x hx
  have hβ : 0 ≤ c.positiveDensityBound := by cases c <;> norm_num [GroupedLogCase.positiveDensityBound]
  have hκ : 0 ≤ c.negativeDensityBound := by cases c <;> norm_num [GroupedLogCase.negativeDensityBound]
  have hδ : 0 ≤ c.compensationDensityBound := by cases c <;> norm_num [GroupedLogCase.compensationDensityBound]
  have hn : (0 : ℝ) ≤ N := Nat.cast_nonneg _
  have hLower := groupedCrossConvolution_lower_of_ae_densityBounds x hn hβ hκ hδ hU hS hD hUb hSb hDb
  have hError := hApprox N hlo hhi
  change c.retainedProportion * (N * x.damping N) ≤ _ at hLower
  nlinarith only [hLower, hError]

def groupedMajorArcCoefficientSum (x : Scale) (m : GroupedLogMarking p) (N : ℕ) : ℂ :=
  ∑ q ∈ Icc 1 x.Q0, TauCeti.ramanujanSum q (N : ℤ) *
    ∫ β in Set.Icc (-x.majorRadius q) (x.majorRadius q),
      groupedLocalMajorReference x m q β * frequency (-(N : ℤ)) (β : Circle)

/-- Replace the mixed reference in the local integrals by the full continuous convolution. -/
theorem groupedMajorArcCoefficientSum_estimate (hGRH : DirichletLZerosOnLine) (m : GroupedLogMarking p)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      (∀ q ∈ Icc 1 x.Q0, IntegrableOn (groupedLocalMajorReference x m q)
        (Set.Icc (-x.majorRadius q) (x.majorRadius q))) ∧
      ∀ N : ℕ, x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
        ‖groupedMajorArcCoefficientSum x m N -
          ((singularSeries N * groupedExactConvolution x m N : ℝ) : ℂ)‖ ≤ ε * x.X := by
  sorry

theorem groupedMajorReference_coefficient (hGRH : DirichletLZerosOnLine) (m : GroupedLogMarking p)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ),
      X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      ‖coefficient (groupedMajorReference x m) N -
        ((singularSeries N * groupedExactConvolution x m N : ℝ) : ℂ)‖ ≤ ε * x.X := by
  obtain ⟨X₀, hX₀, hSum⟩ := groupedMajorArcCoefficientSum_estimate hGRH m ε hε
  refine ⟨X₀, (by norm_num : (2 : ℝ) ≤ 16).trans hX₀, ?_⟩
  intro x N hx hlo hhi hEven
  have hX := hX₀.trans hx
  obtain ⟨hInt, hApprox⟩ := hSum x hx
  rw [groupedMajorReference_eq_piecewise x m hX,
    coefficient_piecewiseReference x.Q0 x.majorRadius (groupedLocalMajorReference x m)
      (fun q hq => x.majorRadius_lt_half hX (mem_Icc.mp hq).1)
      (measurable_groupedLocalMajorReference x m) hInt N]
  exact hApprox N hlo hhi hEven

theorem groupedSignedSquare_coefficient_le (x : Scale) (m : GroupedLogMarking p) (N : ℕ) :
    (coefficient (groupedSignedSquare x m) N).re ≤
      (coefficient (fun α => smoothedMangoldt x α ^ 2) N).re +
        2 * (coefficient (groupedCompensationCrossTerm x m) N).re := by
  let F := smoothedMangoldt x
  let U := groupedLogSum x m .positive
  let S := groupedLogSum x m .negative
  let D := groupedLogSum x m .compensation
  let T := groupedCompensationCrossTerm x m
  have hF := continuous_smoothedMangoldt x
  have hU := continuous_groupedLogSum x m .positive
  have hS := continuous_groupedLogSum x m .negative
  have hD := continuous_groupedLogSum x m .compensation
  have hT : Continuous T := (hU.sub hD).mul hS
  have hI {f : Circle → ℂ} (hf : Continuous f) : Integrable f circleMeasure :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hJ : groupedSignedSquare x m = fun α => (F α ^ 2 + 2 * T α) - (U α ^ 2 + S α ^ 2) := by
    funext α
    rw [groupedSignedSquare_factorization]
    change F α ^ 2 - U α ^ 2 - S α ^ 2 + 2 * T α = _
    ring
  have hNonneg (piece : GroupedLogPiece) : HasNonnegativeSeries (groupedLogSum x m piece) :=
    hasNonnegativeSeries_finset_frequency _ _ (fun n _ => groupedLogCoefficient_nonneg x m piece n)
  have hU₂ : 0 ≤ (coefficient (fun α => U α ^ 2) N).re := by
    simpa only [pow_two] using (hNonneg .positive).mul_coefficient_nonneg (hNonneg .positive) N
  have hS₂ : 0 ≤ (coefficient (fun α => S α ^ 2) N).re := by
    simpa only [pow_two] using (hNonneg .negative).mul_coefficient_nonneg (hNonneg .negative) N
  have hIF : Integrable (fun α => F α ^ 2) circleMeasure := hI (hF.pow 2)
  have hIU : Integrable (fun α => U α ^ 2) circleMeasure := hI (hU.pow 2)
  have hIS : Integrable (fun α => S α ^ 2) circleMeasure := hI (hS.pow 2)
  have hIT : Integrable (fun α => (2 : ℂ) * T α) circleMeasure := hI (continuous_const.mul hT)
  rw [hJ]
  change (coefficient (fun α => ((fun β => F β ^ 2) + fun β => 2 * T β) α -
    ((fun β => U β ^ 2) + fun β => S β ^ 2) α) N).re ≤ _
  rw [coefficient_sub_of_integrable (hIF.add hIT) (hIU.add hIS)]
  change (coefficient (fun α => F α ^ 2 + 2 * T α) N -
    coefficient (fun α => U α ^ 2 + S α ^ 2) N).re ≤ _
  rw [coefficient_add_of_integrable hIF hIT, coefficient_add_of_integrable hIU hIS, coefficient_const_mul]
  simp only [Complex.sub_re, Complex.add_re]
  have hTwice : (2 * coefficient T N).re = 2 * (coefficient T N).re := by norm_num [Complex.mul_re]
  rw [hTwice]
  change _ ≤ (coefficient (fun α => F α ^ 2) N).re + 2 * (coefficient T N).re
  linarith only [hU₂, hS₂]

set_option maxHeartbeats 450000 in
theorem groupedLowRepresentation_errorCoefficient (hGRH : DirichletLZerosOnLine)
    (m : GroupedLogMarking p) {loss : ℝ} (hMark : GroupedMarkingCertificate m loss)
    (hLoss : loss ≤ (c.retainedProportion - c.threshold) / 4) :
    ∃ a X₀ : ℝ, 0 < a ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
      N ∈ dyadicLowRepresentationEvenNumbersAt c.threshold x.X →
      (coefficient (groupedSquareError x m) N).re ≤ -a * x.X := by
  classical
  obtain ⟨b, hb, hSeries⟩ := binarySingularSeries_evenLowerBound
  let δ := (c.retainedProportion - c.threshold) / 4
  have hδ : 0 < δ := div_pos (sub_pos.mpr c.threshold_lt_retainedProportion) (by norm_num)
  let a := δ * (Real.exp (-2) * b)
  have ha : 0 < a := mul_pos hδ (mul_pos (Real.exp_pos _) hb)
  have hQuarter : 0 < a / 4 := by positivity
  obtain ⟨Y₁, hY₁, hDensity⟩ := hMark.convolution_lower
  obtain ⟨Y₂, _, hCoverage⟩ := hMark.crossTerm_le (a / 4) hQuarter
  obtain ⟨Y₃, _, hReference⟩ := groupedMajorReference_coefficient hGRH m (a / 4) hQuarter
  obtain ⟨Y₄, _, hPrime⟩ := eventually_mangoldtSquare_coefficient_le (a / 4) hQuarter
  obtain ⟨_, Y₅, _, _, hLp⟩ := groupedWholeCircleSquareError hGRH m 1 zero_lt_one
  refine ⟨a, max Y₁ (max Y₂ (max Y₃ (max Y₄ Y₅))), ha, hY₁.trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  simp only [max_le_iff] at hx
  obtain ⟨hx₁, hx₂, hx₃, hx₄, hx₅⟩ := hx
  obtain ⟨hIn, hOut⟩ := Finset.mem_sdiff.mp hN
  obtain ⟨hInterval, hEven, hLow⟩ := Finset.mem_filter.mp hIn
  obtain ⟨hN₄, hFloor⟩ := Finset.mem_Icc.mp hInterval
  have hX : 0 < x.X := by linarith [x.two_le]
  have hNhi : (N : ℝ) ≤ 2 * x.X := (Nat.le_floor_iff (by positivity)).mp hFloor
  have hNlo : x.X < (N : ℝ) := by
    by_contra! hle
    exact hOut (Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hN₄, Nat.le_floor hle⟩, hEven, hLow⟩)
  have hJI : Integrable (groupedSignedSquare x m) circleMeasure :=
    (continuous_groupedSignedSquare x m).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hEI : Integrable (groupedSquareError x m) circleMeasure :=
    MemLp.integrable (by norm_num : (1 : ℝ≥0∞) ≤ 2) (hLp x hx₅).1
  have hRefI : Integrable (groupedMajorReference x m) circleMeasure := by
    convert hJI.sub hEI using 1
    funext α
    rw [groupedSquareError_eq_sub]
    simp
  have hEq : coefficient (groupedSquareError x m) N =
      coefficient (groupedSignedSquare x m) N - coefficient (groupedMajorReference x m) N := by
    rw [groupedSquareError_eq_sub, coefficient_sub_of_integrable hJI hRefI]
  let M : ℝ := (N : ℝ) * x.damping N * singularSeries N
  have hSeriesN : b ≤ singularSeries N := hSeries N hN₄ hEven
  have hSeries₀ : 0 ≤ singularSeries N := hb.le.trans hSeriesN
  have hDamp₀ : 0 ≤ x.damping N := Real.exp_nonneg _
  have hM₀ : 0 ≤ M := mul_nonneg (mul_nonneg (Nat.cast_nonneg _) hDamp₀) hSeries₀
  have hDamp : Real.exp (-2) ≤ x.damping N := by
    apply Real.exp_le_exp.mpr
    rw [le_div_iff₀ hX]
    linarith only [hNhi]
  have hMain : x.X * (Real.exp (-2) * b) ≤ M := by
    rw [← mul_assoc]
    exact mul_le_mul (mul_le_mul hNlo.le hDamp (Real.exp_nonneg _) (Nat.cast_nonneg _))
      hSeriesN hb.le (mul_nonneg (Nat.cast_nonneg _) (Real.exp_nonneg _))
  have hMainLower : (c.retainedProportion - loss) * M ≤ singularSeries N * groupedLogConvolution x m N := by
    convert mul_le_mul_of_nonneg_left (hDensity x N hx₁ hNlo hNhi) hSeries₀ using 1
    dsimp only [M]
    ring
  have hMajorLower : singularSeries N * groupedLogConvolution x m N - a / 4 * x.X ≤
      (coefficient (groupedMajorReference x m) N).re := by
    have h := (Complex.abs_re_le_norm _).trans (hReference x N hx₃ hNlo hNhi hEven)
    simp only [Complex.sub_re, Complex.ofReal_re] at h
    have hc := mul_le_mul_of_nonneg_left (groupedLogConvolution_le_exact x m N) hSeries₀
    linarith only [hc, h, neg_le_abs ((coefficient (groupedMajorReference x m) N).re -
      singularSeries N * groupedExactConvolution x m N)]
  have hGold : x.damping N * goldbachWeight N ≤ c.threshold * M := by
    change LowRepresentationAt c.threshold N at hLow
    calc
      _ ≤ x.damping N * (c.threshold * N * singularSeries N) := mul_le_mul_of_nonneg_left hLow.le hDamp₀
      _ = _ := by dsimp only [M]; ring
  have hRet : 3 * δ ≤ c.retainedProportion - loss - c.threshold := by
    change loss ≤ δ at hLoss
    dsimp [δ] at hLoss ⊢
    linarith only [hLoss]
  have hBound : (coefficient (groupedSquareError x m) N).re ≤ -(3 * δ) * M + a * x.X := by
    rw [hEq, Complex.sub_re]
    nlinarith only [groupedSignedSquare_coefficient_le x m N, hPrime x N hx₄ hNhi, hGold, hMainLower,
      hMajorLower, hCoverage x N hx₂ hNhi, mul_le_mul_of_nonneg_right hRet hM₀]
  have hh := mul_le_mul_of_nonneg_left hMain (show 0 ≤ 3 * δ by positivity)
  dsimp only [a] at hBound ⊢
  nlinarith only [hBound, hh, mul_nonneg ha.le hX.le]

theorem groupedLowRepresentationCount_bound (hGRH : DirichletLZerosOnLine) (c : GroupedLogCase)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt c.threshold X : ℝ) ≤ C * X ^ (c.exponent + ε) := by
  let loss := min (ε / 4) ((c.retainedProportion - c.threshold) / 4)
  have hl : 0 < loss := lt_min (by positivity) (by linarith [c.threshold_lt_retainedProportion])
  obtain ⟨p, m, hGap, hMark⟩ := groupedLogMarks_exist c loss hl
  let η := ε / 2
  have hη : 0 < η := by positivity
  have hγ : 0 < 1 / 2 - p.sampling.delta + η := by linarith [p.sampling.delta_lt]
  have hExp : 1 / 2 - p.sampling.delta + η ≤ c.exponent + ε := by
    have hg := hGap.trans (min_le_left _ _)
    dsimp only [GroupedLogParameters.sampling, GroupedLogCase.exponent, η]
    linarith only [hg, hε]
  obtain ⟨C, hC, h⟩ := dyadicLowRepresentationAt_summation c.threshold _ hγ
    (dyadicLowRepresentationCount_of_squareError c.threshold p.sampling.delta η (fun x => groupedSquareError x m)
      (groupedLowRepresentation_errorCoefficient hGRH m hMark (min_le_right _ _))
      (groupedWholeCircleSquareError hGRH m η hη))
  refine ⟨C, hC, fun X hX => (h X hX).trans ?_⟩
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ X) hExp) hC.le

theorem lowRepresentationCount_bound_7_18 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (1 / 25) X : ℝ) ≤ C * X ^ (7 / 18 + ε) := by
  have h : GroupedLogCase.oneNinth.exponent = (7 / 18 : ℝ) := by
    norm_num [GroupedLogCase.exponent, GroupedLogCase.endpoint]
  simpa only [GroupedLogCase.threshold, h] using groupedLowRepresentationCount_bound hGRH .oneNinth ε hε

theorem lowRepresentationCount_bound_39_100 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (3 / 8) X : ℝ) ≤ C * X ^ (39 / 100 + ε) := by
  have h : GroupedLogCase.elevenOver100.exponent = (39 / 100 : ℝ) := by
    norm_num [GroupedLogCase.exponent, GroupedLogCase.endpoint]
  simpa only [GroupedLogCase.threshold, h] using groupedLowRepresentationCount_bound hGRH .elevenOver100 ε hε

theorem lowRepresentationCount_bound_11_28 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCountAt (7 / 10) X : ℝ) ≤ C * X ^ (11 / 28 + ε) := by
  have h : GroupedLogCase.threeOver28.exponent = (11 / 28 : ℝ) := by
    norm_num [GroupedLogCase.exponent, GroupedLogCase.endpoint]
  simpa only [GroupedLogCase.threshold, h] using groupedLowRepresentationCount_bound hGRH .threeOver28 ε hε

/-- The cumulative exceptional-set count in (DLV-E46). -/
theorem exceptionCount_bound_7_18 (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (exceptionCount X : ℝ) ≤ C * X ^ (7 / 18 + ε) := by
  obtain ⟨C, hC, h⟩ := lowRepresentationCount_bound_7_18 hGRH ε hε
  exact ⟨C, hC, fun X hX =>
    (Nat.cast_le.mpr (exceptionCount_le_lowRepresentationCountAt (1 / 25) (by norm_num) X)).trans (h X hX)⟩

end LeanGoldbach -/
