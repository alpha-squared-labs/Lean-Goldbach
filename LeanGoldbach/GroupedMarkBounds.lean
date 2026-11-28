/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic

/-! Residual exponents and the Buchstab estimates for the grouped marks. -/

public noncomputable section

open MeasureTheory Set

namespace LeanGoldbach

/-- Check the linear objective bound supplied by nonnegative dual multipliers
on a normalized exponent region. The offset can include any certified residual. -/
theorem normalizedExponentRegion_linearBound {ι κ : Type*}
    (coordinates : Finset ι) (constraints : Finset κ) (x objective : ι → ℝ)
    (row : κ → ι → ℝ) (rhs multiplier : κ → ℝ) (offset : ℝ)
    (hx : ∀ i ∈ coordinates, 0 ≤ x i) (hTotal : ∑ i ∈ coordinates, x i = 1)
    (hRows : ∀ r ∈ constraints, (∑ i ∈ coordinates, row r i * x i) ≤ rhs r)
    (hMultiplier : ∀ r ∈ constraints, 0 ≤ multiplier r)
    (hDual : ∀ i ∈ coordinates, objective i ≤ offset + ∑ r ∈ constraints, multiplier r * row r i) :
    (∑ i ∈ coordinates, objective i * x i) ≤ offset + ∑ r ∈ constraints, multiplier r * rhs r := by
  calc
    _ ≤ ∑ i ∈ coordinates, (offset + ∑ r ∈ constraints, multiplier r * row r i) * x i :=
      Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (hDual i hi) (hx i hi))
    _ = (∑ i ∈ coordinates, offset * x i) + ∑ i ∈ coordinates, ∑ r ∈ constraints,
        multiplier r * (row r i * x i) := by
      simp only [add_mul, Finset.sum_add_distrib, Finset.sum_mul, mul_assoc]
    _ = offset + ∑ r ∈ constraints, multiplier r * ∑ i ∈ coordinates, row r i * x i := by
      rw [← Finset.mul_sum, hTotal, mul_one, Finset.sum_comm]
      simp only [Finset.mul_sum]
    _ ≤ _ := add_le_add le_rfl
      (Finset.sum_le_sum (fun r hr => mul_le_mul_of_nonneg_left (hRows r hr) (hMultiplier r hr)))

/-- On a cofactor interval, this entire prime interval would put its complementary
divisor in the deleted window. -/
theorem complementDivisor_mem_deletedWindow {a b lo hi v x : ℝ}
    (hv : v ∈ Set.Icc lo hi) (hx : x ∈ Set.Icc (hi - b) (lo - a)) :
    v - x ∈ Set.Icc a b := by
  exact ⟨by linarith only [hv.1, hx.2], by linarith only [hv.2, hx.1]⟩

/-- An admissible residual prime must avoid both deletions in (DLV-E45). -/
theorem residualPrime_mem_allowed {a b c w lo hi v x : ℝ}
    (hv : v ∈ Set.Icc lo hi) (hx : x ∈ Set.Icc w hi)
    (hPrime : x ∉ Set.Icc c b) (hComplement : v - x ∉ Set.Icc a b) :
    x ∈ Set.Icc w hi \ (Set.Icc c b ∪ Set.Icc (hi - b) (lo - a)) := by
  refine ⟨hx, ?_⟩
  rintro (h | h)
  · exact hPrime h
  · exact hComplement (complementDivisor_mem_deletedWindow hv h)

/-- Rounding the forbidden windows inward on the grid preserves the upper bound. -/
theorem roundedForbiddenInterval_subset {step lo hi : ℝ} (hStep : 0 < step) :
    Set.Icc ((⌈lo / step⌉ : ℤ) * step) ((⌊hi / step⌋ : ℤ) * step) ⊆ Set.Icc lo hi := by
  intro x hx
  have hLower : lo ≤ (⌈lo / step⌉ : ℤ) * step :=
    (div_le_iff₀ hStep).mp (Int.le_ceil _)
  have hUpper : (⌊hi / step⌋ : ℤ) * step ≤ hi :=
    (le_div_iff₀ hStep).mp (Int.floor_le _)
  exact ⟨hLower.trans hx.1, hx.2.trans hUpper⟩

/-- The two groups of an A-family complementary mark have deficits whose sum is
at most the trimming width. -/
theorem complementaryMark_groupDeficits {c trim s t : ℝ}
    (hs : s ≤ c) (ht : t ≤ c) (hTotal : 2 * c - trim ≤ s + t) :
    0 ≤ c - s ∧ 0 ≤ c - t ∧ (c - s) + (c - t) ≤ trim := by
  exact ⟨sub_nonneg.mpr hs, sub_nonneg.mpr ht, by linarith only [hTotal]⟩

/-- A group from a low A-family mark forces the remaining primes above (b-c).
The implication records survival of the independent single-small-prime window. -/
theorem complementaryMark_residualPrime_lower {b c trim s x : ℝ}
    (hs : s ≤ c) (hGroup : c - trim ≤ s) (hx : 2 * trim < x)
    (hSurvives : c ≤ s + x / 2 → b < s + x) :
    b - c < x := by
  have hAbove := hSurvives (by linarith only [hGroup, hx])
  linarith only [hAbove, hs]

/-- Each marked prime consumes more than \(c\) of the available exponent. -/
theorem residualMarkedPrime_count_le {ι : Type*} (indices : Finset ι)
    (x : ι → ℝ) {c top total : ℝ} (hc : 0 < c) (hTotal : 0 < total)
    (hx : ∀ i ∈ indices, 0 ≤ x i) (hSum : ∑ i ∈ indices, x i ≤ total) :
    (indices.filter (fun i => c < x i ∧ x i ≤ top)).card ≤ ⌈total / c⌉₊ - 1 := by
  let marked := indices.filter (fun i => c < x i ∧ x i ≤ top)
  have hSub : marked ⊆ indices := Finset.filter_subset _ _
  have hMarked : (marked.card : ℝ) * c < total := by
    rcases marked.eq_empty_or_nonempty with hm | hm
    · simpa only [hm, Finset.card_empty, Nat.cast_zero, zero_mul] using hTotal
    calc
      _ = ∑ _ ∈ marked, c := by simp [nsmul_eq_mul]
      _ < ∑ i ∈ marked, x i :=
        Finset.sum_lt_sum_of_nonempty hm (fun i hi => (Finset.mem_filter.mp hi).2.1)
      _ ≤ ∑ i ∈ indices, x i := Finset.sum_le_sum_of_subset_of_nonneg hSub (fun i hi _ => hx i hi)
      _ ≤ _ := hSum
  have hCard : marked.card < ⌈total / c⌉₊ := Nat.lt_ceil.mpr ((lt_div_iff₀ hc).mpr hMarked)
  change marked.card ≤ ⌈total / c⌉₊ - 1
  omega

/-- The initial interval and Volterra recurrence used for the ordinary Buchstab bound. -/
structure IsBuchstabSolution (ω : ℝ → ℝ) : Prop where
  intervalIntegrable : ∀ a b : ℝ, 1 ≤ a → a ≤ b → IntervalIntegrable ω volume a b
  initial : ∀ u ∈ Set.Icc (1 : ℝ) 2, ω u = 1 / u
  recurrence : ∀ u : ℝ, 2 ≤ u → u * ω u = 1 + ∫ t in (1 : ℝ)..(u - 1), ω t
/-- The explicit logarithmic inequality used in the Buchstab upper bound on [2,3]. -/
private theorem log_seven_fourths_lt_four_sevenths : Real.log (7 / 4 : ℝ) < 4 / 7 := by
  apply (Real.log_lt_iff_lt_exp (by norm_num)).mpr
  exact (show (7 / 4 : ℝ) < ∑ j ∈ Finset.range 4, (4 / 7 : ℝ) ^ j / j.factorial by
    norm_num [Finset.sum_range_succ, Nat.factorial_succ]).trans_le
      (Real.sum_le_exp_of_nonneg (by norm_num) 4)
/-- On [2,3] the Buchstab identity gives uω(u) = 1 + log(u−1). -/
theorem IsBuchstabSolution.value_two_to_three {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {u : ℝ} (hu : u ∈ Set.Icc (2 : ℝ) 3) :
    u * ω u = 1 + Real.log (u - 1) := by
  rw [hω.recurrence u hu.1]
  have hEnd : (1 : ℝ) ≤ u - 1 := by linarith only [hu.1]
  have hInt : (∫ t in (1 : ℝ)..(u - 1), ω t) = ∫ t in (1 : ℝ)..(u - 1), 1 / t := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hEnd]
    intro t ht
    exact hω.initial t ⟨ht.1, by linarith only [ht.2, hu.2]⟩
  rw [hInt, integral_one_div_of_pos (by norm_num) (by linarith only [hEnd]), div_one]
/-- A Buchstab solution is bounded below by one half for u ≥ 1. -/
theorem IsBuchstabSolution.lower_half {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {u : ℝ} (hu : 1 ≤ u) : 1 / 2 ≤ ω u := by
  have hBound (n : ℕ) : ∀ r : ℝ, 1 ≤ r → r ≤ (n : ℝ) + 2 → 1 / 2 ≤ ω r := by
    induction n with
    | zero =>
      intro r h₁ h₂
      have h₂' : r ≤ 2 := by simpa using h₂
      rw [hω.initial r ⟨h₁, h₂'⟩]
      exact one_div_le_one_div_of_le (by linarith only [h₁]) h₂'
    | succ n ih =>
      intro r h₁ h₂
      by_cases hShort : r ≤ 2
      · rw [hω.initial r ⟨h₁, hShort⟩]
        exact one_div_le_one_div_of_le (by linarith only [h₁]) hShort
      have hr : 2 ≤ r := le_of_lt (lt_of_not_ge hShort)
      have hEnd : 1 ≤ r - 1 := by linarith only [hr]
      have hOld : r - 1 ≤ (n : ℝ) + 2 := by
        rw [Nat.cast_succ] at h₂
        linarith only [h₂]
      have hInt : (∫ _ in (1 : ℝ)..(r - 1), (1 / 2 : ℝ)) ≤ ∫ t in (1 : ℝ)..(r - 1), ω t := by
        apply intervalIntegral.integral_mono_on hEnd intervalIntegrable_const
          (hω.intervalIntegrable 1 (r - 1) le_rfl hEnd)
        intro t ht
        exact ih t ht.1 (ht.2.trans hOld)
      rw [intervalIntegral.integral_const, smul_eq_mul] at hInt
      have hScaled : r * (1 / 2) ≤ r * ω r := by
        linarith only [hInt, hω.recurrence r hr]
      exact le_of_mul_le_mul_left hScaled (by linarith only [hr])
  obtain ⟨n, hn⟩ := exists_nat_ge u
  exact hBound n u hu (by linarith only [hn])
/-- The Buchstab solution is at most 4/7 on the first recursive interval [2,3]. -/
private theorem buchstab_upper_on_two_to_three {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {u : ℝ} (hu : u ∈ Set.Icc (2 : ℝ) 3) : ω u ≤ 4 / 7 := by
  have hv : 0 < u - 1 := by linarith only [hu.1]
  have hLog := Real.log_le_sub_one_of_pos (div_pos hv (by norm_num : 0 < (7 / 4 : ℝ)))
  rw [Real.log_div hv.ne' (by norm_num : (7 / 4 : ℝ) ≠ 0)] at hLog
  have hScaled : u * ω u ≤ u * (4 / 7) := by
    rw [hω.value_two_to_three hu]
    linarith only [hLog, log_seven_fourths_lt_four_sevenths]
  exact le_of_mul_le_mul_left hScaled (by linarith only [hu.1])
/-- Extend the 4/7 upper bound to every u ≥ 2. -/
theorem IsBuchstabSolution.upper_four_sevenths {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {u : ℝ} (hu : 2 ≤ u) : ω u ≤ 4 / 7 := by
  have hBound (n : ℕ) : ∀ r : ℝ, 2 ≤ r → r ≤ (n : ℝ) + 3 → ω r ≤ 4 / 7 := by
    induction n with
    | zero =>
      intro r h₁ h₂
      exact buchstab_upper_on_two_to_three hω ⟨h₁, by simpa using h₂⟩
    | succ n ih =>
      intro r h₁ h₂
      by_cases hShort : r ≤ 3
      · exact buchstab_upper_on_two_to_three hω ⟨h₁, hShort⟩
      have hr : 3 ≤ r := le_of_lt (lt_of_not_ge hShort)
      have hEnd : 2 ≤ r - 1 := by linarith only [hr]
      have hOld : r - 1 ≤ (n : ℝ) + 3 := by
        rw [Nat.cast_succ] at h₂
        linarith only [h₂]
      have hInt : (∫ t in (2 : ℝ)..(r - 1), ω t) ≤ ∫ _ in (2 : ℝ)..(r - 1), (4 / 7 : ℝ) := by
        apply intervalIntegral.integral_mono_on hEnd (hω.intervalIntegrable 2 (r - 1) (by norm_num) hEnd)
          intervalIntegrable_const
        intro t ht
        exact ih t ht.1 (ht.2.trans hOld)
      rw [intervalIntegral.integral_const, smul_eq_mul] at hInt
      have hIntAdd := intervalIntegral.integral_add_adjacent_intervals
        (hω.intervalIntegrable 1 2 le_rfl (by norm_num))
        (hω.intervalIntegrable 2 (r - 1) (by norm_num) hEnd)
      have hAtThree : (3 : ℝ) * ω 3 = 1 + ∫ t in (1 : ℝ)..2, ω t := by
        simpa only [show (3 : ℝ) - 1 = 2 by norm_num] using hω.recurrence 3 (by norm_num)
      have hThree := buchstab_upper_on_two_to_three hω (u := 3) (by norm_num)
      have hScaled : r * ω r ≤ r * (4 / 7) := by
        linarith only [hInt, hIntAdd, hAtThree, hThree, hω.recurrence r h₁]
      exact le_of_mul_le_mul_left hScaled (by linarith only [h₁])
  obtain ⟨n, hn⟩ := exists_nat_ge u
  exact hBound n u hu (by linarith only [hn])

/-- The positive-width marked loss in (DLV-E41) before dividing by multiplicity. -/
theorem IsBuchstabSolution.markedInterval_lower {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {c top v w : ℝ} (hc : 0 < c) (hTop : c ≤ top) (hw : 0 < w) (hResidual : top + w ≤ v) :
    Real.log (top / c) / (2 * w) ≤ (∫ x in c..top, (ω ((v - x) / w) / w) / x) := by
  have hLower : 1 ≤ (v - top) / w := (le_div_iff₀ hw).mpr (by linarith only [hResidual])
  have hOrdered : (v - top) / w ≤ (v - c) / w :=
    div_le_div_of_nonneg_right (sub_le_sub_left hTop v) hw.le
  have hScaled : IntervalIntegrable (fun y => ω (y / w)) volume (v - top) (v - c) := by
    have hRaw := (hω.intervalIntegrable _ _ hLower hOrdered).comp_mul_left (c := w⁻¹)
    have hCancel (y : ℝ) : y / w / w⁻¹ = y := by field_simp [hw.ne']
    rw [hCancel, hCancel] at hRaw
    simpa only [div_eq_inv_mul] using hRaw
  have hShifted : IntervalIntegrable (fun x => ω ((v - x) / w) / w) volume c top :=
    (by simpa only [sub_sub_cancel] using (hScaled.comp_sub_left v).symm :
      IntervalIntegrable (fun x => ω ((v - x) / w)) volume c top).div_const w
  have hInv : ContinuousOn (fun x : ℝ => 1 / x) (Set.uIcc c top) := by
    rw [uIcc_of_le hTop]
    exact continuousOn_const.div continuousOn_id (fun x hx => (hc.trans_le hx.1).ne')
  have hIntLower : IntervalIntegrable (fun x => (1 / (2 * w)) * (1 / x)) volume c top :=
    hInv.intervalIntegrable.const_mul (1 / (2 * w))
  have hIntUpper : IntervalIntegrable (fun x => (ω ((v - x) / w) / w) / x) volume c top := by
    simpa only [div_eq_mul_inv, one_mul] using hShifted.mul_continuousOn hInv
  calc
    _ = ∫ x in c..top, (1 / (2 * w)) * (1 / x) := by
      rw [intervalIntegral.integral_const_mul, integral_one_div_of_pos hc (hc.trans_le hTop)]
      ring
    _ ≤ _ := by
      refine intervalIntegral.integral_mono_on hTop hIntLower hIntUpper ?_
      intro x hx
      have h : 1 ≤ (v - x) / w := hLower.trans
        (div_le_div_of_nonneg_right (sub_le_sub_left hx.2 v) hw.le)
      have h' := div_le_div_of_nonneg_right (hω.lower_half h) hw.le
      rw [show 1 / (2 * w) = (1 / 2) / w by ring, ← div_eq_mul_one_div]
      exact div_le_div_of_nonneg_right h' (hc.trans_le hx.1).le

/-- Convert the marked loss to the bound in (DLV-E41) in the nonempty deletion case. -/
theorem IsBuchstabSolution.residualDensity_le_of_markedLoss {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {c top v w multiplicity density : ℝ} (hc : 0 < c) (hTop : c ≤ top) (hw : 0 < w)
    (hResidual : top + w ≤ v) (hLarge : 2 ≤ v / w) (hMultiplicity : 0 < multiplicity)
    (hLoss : (∫ x in c..top, (ω ((v - x) / w) / w) / x) ≤
      multiplicity * (ω (v / w) / w - density)) :
    density ≤ (4 / 7 - Real.log (top / c) / (2 * multiplicity)) / w := by
  have hMarked := (hω.markedInterval_lower hc hTop hw hResidual).trans hLoss
  have h := (div_le_iff₀ hMultiplicity).mpr (by
    simpa only [mul_comm multiplicity] using hMarked)
  have hUpper := div_le_div_of_nonneg_right (hω.upper_four_sevenths hLarge) hw.le
  have hNorm : (Real.log (top / c) / (2 * w)) / multiplicity =
      (Real.log (top / c) / (2 * multiplicity)) / w := by
    field_simp [hw.ne', hMultiplicity.ne']
  rw [hNorm] at h
  rw [sub_div]
  linarith only [h, hUpper]

/-- The harmonic density of an unordered light pair with sum s. -/
theorem complementaryLightPair_integral {d s : ℝ} (hd : 0 < d) (hds : 2 * d ≤ s) :
    (∫ x in d..s / 2, 1 / (x * (s - x))) = Real.log ((s - d) / d) / s := by
  have hHalf : d ≤ s / 2 := by linarith only [hds]
  have hPos : 0 < s / 2 := hd.trans_le hHalf
  have hs : 0 < s := by linarith only [hPos]
  have hEnd : s / 2 ≤ s - d := by linarith only [hHalf]
  have hOne : IntervalIntegrable (fun x : ℝ => 1 / x) volume d (s / 2) :=
    (continuousOn_const.div continuousOn_id
      (fun x hx => (hd.trans_le hx.1).ne')).intervalIntegrable_of_Icc hHalf
  have hOther : IntervalIntegrable (fun x : ℝ => 1 / (s - x)) volume d (s / 2) :=
    (continuousOn_const.div (continuousOn_const.sub continuousOn_id)
      (fun x hx => (show 0 < s - x by linarith only [hPos, hx.2]).ne')).intervalIntegrable_of_Icc hHalf
  calc
    _ = ∫ x in d..s / 2, (1 / x + 1 / (s - x)) / s := by
      apply intervalIntegral.integral_congr
      rw [uIcc_of_le hHalf]
      intro x hx
      have hx₁ : 0 < x := hd.trans_le hx.1
      have hx₂ : 0 < s - x := by linarith only [hPos, hx.2]
      field_simp [hx₁.ne', hx₂.ne', hs.ne']
      ring
    _ = _ := by
      rw [intervalIntegral.integral_div, intervalIntegral.integral_add hOne hOther,
        intervalIntegral.integral_comp_sub_left]
      have hArg : s - s / 2 = s / 2 := by ring
      rw [hArg, integral_one_div_of_pos hd hPos, integral_one_div_of_pos hPos (hPos.trans_le hEnd),
        ← Real.log_mul (div_ne_zero hPos.ne' hd.ne') (div_ne_zero (hPos.trans_le hEnd).ne' hPos.ne')]
      congr 2
      field_simp [hPos.ne']

/-- Integrating a uniform bound over the two group deficits costs the triangle area. -/
theorem complementaryMark_triangleIntegral_le {F : ℝ → ℝ → ℝ} {c trim bound : ℝ}
    (hTrim : 0 ≤ trim)
    (hInner : ∀ s ∈ Set.Icc (c - trim) c, IntervalIntegrable (F s) volume (2 * c - trim - s) c)
    (hOuter : IntervalIntegrable (fun s => ∫ t in (2 * c - trim - s)..c, F s t) volume (c - trim) c)
    (hBound : ∀ s ∈ Set.Icc (c - trim) c, ∀ t ∈ Set.Icc (2 * c - trim - s) c, F s t ≤ bound) :
    (∫ s in (c - trim)..c, ∫ t in (2 * c - trim - s)..c, F s t) ≤ bound * (trim ^ 2 / 2) := by
  have hLow : c - trim ≤ c := sub_le_self _ hTrim
  have hId : IntervalIntegrable (fun s : ℝ => s) volume (c - trim) c := continuous_id.intervalIntegrable _ _
  calc
    _ ≤ ∫ s in (c - trim)..c, bound * (s - (c - trim)) := by
      apply intervalIntegral.integral_mono_on hLow hOuter (hId.sub intervalIntegrable_const |>.const_mul bound)
      intro s hs
      have h := intervalIntegral.integral_mono_on (by linarith only [hs.1]) (hInner s hs)
        (intervalIntegrable_const (c := bound)) (hBound s hs)
      rw [intervalIntegral.integral_const, smul_eq_mul] at h
      convert h using 1
      ring
    _ = _ := by
      rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub hId intervalIntegrable_const,
        integral_id, intervalIntegral.integral_const, smul_eq_mul]
      ring
/-- Explicit upper-envelope expression for the cost of marking the complementary factor. -/
private def complementMarkExpression (d ell : ℝ) : ℝ :=
  let a := 1 / 4 + d
  let b := 1 / 2 - d
  let c := 1 / 4 + d / 2
  let trim := (49 / 100) * (b - a)
  4 / (7 * (b - c)) * (trim / (c - trim)) ^ 2 *
    (3 / 2 + (3 / 2) * ell + (9 / 14) * ell ^ 2)

/-- The complementary-mark expression of (DLV-E42) at trimming fraction \(49/100\). -/
def complementaryMarkConstant (d : ℝ) : ℝ :=
  complementMarkExpression d (Real.log ((1 / 4 + d / 2 - d) / d))

/-- The three low-triple complementary marks of (DLV-E42), with their unordered group weights. -/
def complementaryMarkIntegrand (ω : ℝ → ℝ) (d s t : ℝ) : ℝ :=
  let gap := 1 / 2 - d - (1 / 4 + d / 2)
  let one (u : ℝ) := 1 / u
  let pair (u : ℝ) := Real.log ((u - d) / d) / u
  (3 * one s * one t + 3 * one s * pair t + (9 / 7) * pair s * pair t) *
    (ω ((1 - s - t) / gap) / gap)

/-- A complementary-mark integrand dominated by the harmonic group densities and
the residual Buchstab density satisfies the bound in (DLV-E42). -/
theorem complementaryMark_integral_le {ω : ℝ → ℝ} (hω : IsBuchstabSolution ω)
    {d : ℝ} (hd₁ : 1 / 10 ≤ d) (hd₂ : d < 1 / 8) {F : ℝ → ℝ → ℝ} :
    let c : ℝ := 1 / 4 + d / 2
    let trim : ℝ := (49 / 100) * ((1 / 2 - d) - (1 / 4 + d))
    (∀ s ∈ Set.Icc (c - trim) c, IntervalIntegrable (F s) volume (2 * c - trim - s) c) →
    IntervalIntegrable (fun s => ∫ t in (2 * c - trim - s)..c, F s t) volume (c - trim) c →
    (∀ s ∈ Set.Icc (c - trim) c, ∀ t ∈ Set.Icc (2 * c - trim - s) c,
      F s t ≤ complementaryMarkIntegrand ω d s t) →
    (∫ s in (c - trim)..c, ∫ t in (2 * c - trim - s)..c, F s t) ≤ complementaryMarkConstant d := by
  intro c trim
  let gap : ℝ := 1 / 2 - d - c
  let ell : ℝ := Real.log ((c - d) / d)
  have hd : 0 < d := by linarith only [hd₁]
  have hTrim : 0 ≤ trim := by dsimp [trim]; linarith only [hd₂]
  have hGap : 0 < gap := by dsimp [gap, c]; linarith only [hd₂]
  have hPairFloor : 2 * d ≤ c - trim := by dsimp [c, trim]; linarith only [hd₁, hd₂]
  have hFloor : 0 < c - trim := by linarith only [hPairFloor, hd]
  have hOne (u : ℝ) (hu : u ∈ Set.Icc (c - trim) c) :
      0 ≤ 1 / u ∧ 1 / u ≤ 1 / (c - trim) :=
    ⟨one_div_nonneg.mpr (hFloor.trans_le hu.1).le, one_div_le_one_div_of_le hFloor hu.1⟩
  have hPair (u : ℝ) (hu : u ∈ Set.Icc (c - trim) c) :
      0 ≤ Real.log ((u - d) / d) / u ∧ Real.log ((u - d) / d) / u ≤ ell / (c - trim) := by
    have hRatio : 1 ≤ (u - d) / d := (le_div_iff₀ hd).mpr (by linarith only [hPairFloor, hu.1])
    have hLog := Real.log_nonneg hRatio
    have hLogUpper : Real.log ((u - d) / d) ≤ ell :=
      Real.log_le_log (zero_lt_one.trans_le hRatio)
        (div_le_div_of_nonneg_right (sub_le_sub_right hu.2 _) hd.le)
    exact ⟨div_nonneg hLog (hFloor.trans_le hu.1).le,
      (div_le_div_of_nonneg_right hLogUpper (hFloor.trans_le hu.1).le).trans
        (div_le_div_of_nonneg_left (hLog.trans hLogUpper) hFloor hu.1)⟩
  intro hInner hOuter hMajorant
  let bound : ℝ := (3 * (1 / (c - trim)) * (1 / (c - trim)) +
    3 * (1 / (c - trim)) * (ell / (c - trim)) + (9 / 7) * (ell / (c - trim)) * (ell / (c - trim))) *
    ((4 / 7) / gap)
  calc
    _ ≤ bound * (trim ^ 2 / 2) := by
      refine complementaryMark_triangleIntegral_le hTrim hInner hOuter (fun s hs t ht =>
        (hMajorant s hs t ht).trans ?_)
      have ht' : t ∈ Set.Icc (c - trim) c := ⟨by linarith only [ht.1, hs.2], ht.2⟩
      have hv : 2 ≤ (1 - s - t) / gap := (le_div_iff₀ hGap).mpr
        (by dsimp [gap, c] at *; linarith only [hs.2, ht.2, hd₁])
      have hResidual := div_le_div_of_nonneg_right (hω.upper_four_sevenths hv) hGap.le
      have hResidual₀ := div_nonneg ((by norm_num : (0 : ℝ) ≤ 1 / 2).trans
        (hω.lower_half (by linarith only [hv]))) hGap.le
      obtain ⟨hs₁, hs₂⟩ := hOne s hs
      obtain ⟨ht₁, ht₂⟩ := hOne t ht'
      obtain ⟨hs₃, hs₄⟩ := hPair s hs
      obtain ⟨ht₃, ht₄⟩ := hPair t ht'
      have hEllBound := hs₃.trans hs₄
      unfold complementaryMarkIntegrand bound
      dsimp only
      change _ * (ω ((1 - s - t) / gap) / gap) ≤ _
      gcongr
    _ = _ := by
      change bound * (trim ^ 2 / 2) = 4 / (7 * gap) * (trim / (c - trim)) ^ 2 *
        (3 / 2 + (3 / 2) * ell + (9 / 14) * ell ^ 2)
      unfold bound
      field_simp [hGap.ne', hFloor.ne']
      ring
/-- Increasing the nonnegative logarithmic parameter increases the complementary marking envelope. -/
private theorem complementMarkExpression_mono {d ell upper : ℝ} (hd : d < 1 / 8)
    (hEll : 0 ≤ ell) (hle : ell ≤ upper) :
    complementMarkExpression d ell ≤ complementMarkExpression d upper := by
  have hGap : 0 ≤ 1 / 2 - d - (1 / 4 + d / 2) := by linarith only [hd]
  have hPow := pow_le_pow_left₀ hEll hle 2
  unfold complementMarkExpression
  dsimp only
  gcongr
/-- Certify an upper bound for a logarithm using a finite odd-power series and a geometric tail. -/
private theorem log_le_rational_series {q x upper : ℝ} (hx : 0 ≤ x) (hx' : x < 1)
    (hq : (1 + x) / (1 - x) = q) (n : ℕ)
    (hUpper : 2 * ((∑ i ∈ Finset.range n, x ^ (2 * i + 1) / (2 * (i : ℝ) + 1)) +
      x ^ (2 * n + 1) / (1 - x ^ 2)) ≤ upper) :
    Real.log q ≤ upper := by
  have h := Real.log_div_le_sum_range_add hx hx' n
  rw [hq] at h
  linarith only [h, hUpper]

/-- Rationally checked complementary-mark constants for the three cases of (DLV-E46). -/
theorem complementaryMarkConstant_bounds :
    complementaryMarkConstant (1 / 9) ≤ 1893483 / 50000000 ∧
    complementaryMarkConstant (11 / 100) ≤ 221463 / 5000000 ∧
    complementaryMarkConstant (3 / 28) ≤ 1583933 / 25000000 := by
  have h₁ : Real.log (7 / 4 : ℝ) ≤ 139903947 / 250000000 := by
    apply log_le_rational_series (x := 3 / 11) (by norm_num) (by norm_num) (by norm_num) 10
    norm_num [Finset.sum_range_succ]
  have h₂ : Real.log (39 / 22 : ℝ) ≤ 715648991 / 1250000000 := by
    apply log_le_rational_series (x := 17 / 61) (by norm_num) (by norm_num) (by norm_num) 10
    norm_num [Finset.sum_range_succ]
  have h₃ : Real.log (11 / 6 : ℝ) ≤ 1515339509 / 2500000000 := by
    apply log_le_rational_series (x := 5 / 17) (by norm_num) (by norm_num) (by norm_num) 10
    norm_num [Finset.sum_range_succ]
  simp only [complementaryMarkConstant]
  norm_num only [show (1 / 4 + (1 / 9 : ℝ) / 2 - 1 / 9) / (1 / 9) = 7 / 4 by norm_num,
    show (1 / 4 + (11 / 100 : ℝ) / 2 - 11 / 100) / (11 / 100) = 39 / 22 by norm_num,
    show (1 / 4 + (3 / 28 : ℝ) / 2 - 3 / 28) / (3 / 28) = 11 / 6 by norm_num]
  exact ⟨(complementMarkExpression_mono (by norm_num) (Real.log_nonneg (by norm_num)) h₁).trans
      (by norm_num [complementMarkExpression]),
    (complementMarkExpression_mono (by norm_num) (Real.log_nonneg (by norm_num)) h₂).trans
      (by norm_num [complementMarkExpression]),
    (complementMarkExpression_mono (by norm_num) (Real.log_nonneg (by norm_num)) h₃).trans
      (by norm_num [complementMarkExpression])⟩
/-- Bound a one-dimensional integral by summing cellwise upper bounds on a uniform grid. -/
private theorem integral_grid_le {B : ℝ → ℝ} {step : ℝ} (hStep : 0 < step)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b) {m n : ℕ} (hmn : m ≤ n)
    (M : ℕ → ℝ)
    (hCell : ∀ j ∈ Finset.Ico m n, ∀ x ∈ Set.Ioo ((j : ℝ) * step) (((j : ℝ) + 1) * step),
      B x ≤ M j) :
    (∫ x in (m : ℝ) * step..(n : ℝ) * step, B x) ≤ step * ∑ j ∈ Finset.Ico m n, M j := by
  let edge (j : ℕ) := (j : ℝ) * step
  have hSum := intervalIntegral.sum_integral_adjacent_intervals_Ico (a := edge) hmn
    (fun k _ => hInt (edge k) (edge (k + 1)))
  change (∫ x in edge m..edge n, B x) ≤ _
  rw [← hSum, Finset.mul_sum]
  refine Finset.sum_le_sum (fun j hj => ?_)
  have hEdge : edge j ≤ edge (j + 1) := by
    dsimp only [edge]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.le_succ j) hStep.le
  calc
    (∫ x in edge j..edge (j + 1), B x) ≤ ∫ _ in edge j..edge (j + 1), M j := by
      apply intervalIntegral.integral_mono_on_of_le_Ioo hEdge (hInt _ _) intervalIntegrable_const
      intro x hx
      apply hCell j hj x
      have hEnd : edge (j + 1) = ((j : ℝ) + 1) * step := by simp [edge]
      exact ⟨hx.1, by simpa only [hEnd] using hx.2⟩
    _ = step * M j := by
      simp only [intervalIntegral.integral_const, smul_eq_mul, edge, Nat.cast_add, Nat.cast_one]
      ring
/-- The integral on an interval ending at or below zero vanishes when the integrand vanishes there. -/
private theorem integral_zero_before_start {B : ℝ → ℝ} (hZero : ∀ x ≤ 0, B x = 0)
    {a b : ℝ} (hab : a ≤ b) (hb : b ≤ 0) :
    (∫ x in a..b, B x) = 0 := by
  calc
    _ = ∫ _ in a..b, (0 : ℝ) := by
      apply intervalIntegral.integral_congr
      rw [uIcc_of_le hab]
      intro x hx
      exact hZero x (hx.2.trans hb)
    _ = _ := by simp

/-- One allowed prime interval feeds only older cells of the residual-density grid.
The lower prefix index is truncated at zero using the vanishing of the density. -/
theorem restrictedBuchstab_gridInterval_upper {B : ℝ → ℝ} {step t : ℝ} {i l u : ℕ}
    (hStep : 0 < step) (hlu : l ≤ u)
    (hNonneg : ∀ x, 0 ≤ B x) (hZero : ∀ x ≤ 0, B x = 0)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b)
    (ht : t ∈ Set.Ioo ((i : ℝ) * step) (((i : ℝ) + 1) * step)) (M : ℕ → ℝ)
    (hCell : ∀ j ∈ Finset.Ico (i - u) (i + 1 - l),
      ∀ x ∈ Set.Ioo ((j : ℝ) * step) (((j : ℝ) + 1) * step), B x ≤ M j) :
    (∫ x in (l : ℝ) * step..(u : ℝ) * step, B (t - x)) ≤
      step * ∑ j ∈ Finset.Ico (i - u) (i + 1 - l), M j := by
  rw [intervalIntegral.integral_comp_sub_left]
  have hOrd : t - (u : ℝ) * step ≤ t - (l : ℝ) * step := by
    have h := mul_le_mul_of_nonneg_right (show (l : ℝ) ≤ u by exact_mod_cast hlu) hStep.le
    linarith only [h]
  by_cases hli : l ≤ i
  · have hUpper : t - (l : ℝ) * step ≤ ((i + 1 - l : ℕ) : ℝ) * step := by
      rw [Nat.cast_sub (hli.trans (Nat.le_succ _)), Nat.cast_succ]
      nlinarith only [ht.2]
    have hIndices : i - u ≤ i + 1 - l := by omega
    refine le_trans ?_ (integral_grid_le hStep hInt hIndices M hCell)
    by_cases hui : u ≤ i
    · have hLower : ((i - u : ℕ) : ℝ) * step ≤ t - (u : ℝ) * step := by
        rw [Nat.cast_sub hui]
        nlinarith only [ht.1]
      exact intervalIntegral.integral_mono_interval hLower hOrd hUpper
        (Filter.Eventually.of_forall hNonneg) (hInt _ _)
    · have hil : ((i + 1 : ℕ) : ℝ) ≤ u := by
        exact_mod_cast (show i + 1 ≤ u by omega)
      have hLeft : t - (u : ℝ) * step ≤ 0 := by
        have h := mul_le_mul_of_nonneg_right hil hStep.le
        push_cast at h
        linarith only [h, ht.2]
      have hRight : 0 ≤ t - (l : ℝ) * step := by
        have h := mul_le_mul_of_nonneg_right (show (l : ℝ) ≤ i by exact_mod_cast hli) hStep.le
        linarith only [h, ht.1]
      have hAdd := intervalIntegral.integral_add_adjacent_intervals
        (hInt (t - (u : ℝ) * step) 0) (hInt 0 (t - (l : ℝ) * step))
      rw [integral_zero_before_start hZero hLeft le_rfl, zero_add] at hAdd
      rw [← hAdd, Nat.sub_eq_zero_of_le (le_of_not_ge hui), Nat.cast_zero, zero_mul]
      exact intervalIntegral.integral_mono_interval le_rfl hRight hUpper
        (Filter.Eventually.of_forall hNonneg) (hInt _ _)
  · have hil : ((i + 1 : ℕ) : ℝ) ≤ l := by
      exact_mod_cast (show i + 1 ≤ l by omega)
    have hRight : t - (l : ℝ) * step ≤ 0 := by
      have h := mul_le_mul_of_nonneg_right hil hStep.le
      push_cast at h
      linarith only [h, ht.2]
    have hEnds : i - u = 0 ∧ i + 1 - l = 0 := by omega
    rw [integral_zero_before_start hZero hOrd hRight, hEnds.1, hEnds.2]
    simp

/-- One step of the upper sums in (DLV-E45). Each allowed interval contributes
a difference of prefix sums over earlier cells. -/
theorem restrictedBuchstab_gridStep {ι : Type*} (intervals : Finset ι) (l u : ι → ℕ)
    {B : ℝ → ℝ} {step t single : ℝ} {i : ℕ}
    (hStep : 0 < step) (hi : 0 < i) (hIntervals : ∀ k ∈ intervals, 1 ≤ l k ∧ l k ≤ u k)
    (hNonneg : ∀ x, 0 ≤ B x) (hZero : ∀ x ≤ 0, B x = 0)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b)
    (ht : t ∈ Set.Ioo ((i : ℝ) * step) (((i : ℝ) + 1) * step))
    (hRec : t * B t ≤ single +
      ∑ k ∈ intervals, ∫ x in (l k : ℝ) * step..(u k : ℝ) * step, B (t - x))
    (M : ℕ → ℝ)
    (hOld : ∀ j < i, ∀ x ∈ Set.Ioo ((j : ℝ) * step) (((j : ℝ) + 1) * step), B x ≤ M j) :
    B t ≤ (single + step * ∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), M j) /
      ((i : ℝ) * step) := by
  apply (le_div_iff₀ (mul_pos (by exact_mod_cast hi) hStep)).mpr
  calc
    _ ≤ t * B t := by
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_right ht.1.le (hNonneg t)
    _ ≤ _ := hRec
    _ ≤ _ := by
      rw [Finset.mul_sum]
      refine add_le_add_right (Finset.sum_le_sum (fun k hk => ?_)) single
      obtain ⟨hLow, hlu⟩ := hIntervals k hk
      refine restrictedBuchstab_gridInterval_upper hStep hlu hNonneg hZero hInt ht M ?_
      intro j hj
      have hj' := (Finset.mem_Ico.mp hj).2
      exact hOld j (by omega)

/-- A table satisfying the grid recurrence bounds the continuous density on the
interiors of all cells. Endpoints do not enter the integral bounds. -/
theorem restrictedBuchstab_gridBound {ι : Type*} (intervals : Finset ι) (l u : ι → ℕ) (last : ℕ)
    {B : ℝ → ℝ} {step : ℝ}
    (hStep : 0 < step) (hIntervals : ∀ k ∈ intervals, 1 ≤ l k ∧ l k ≤ u k)
    (hNonneg : ∀ x, 0 ≤ B x) (hInitial : ∀ x < step, B x = 0)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b) (single M : ℕ → ℝ)
    (hRec : ∀ (i : ℕ), 0 < i → i < last → ∀ t ∈ Set.Ioo ((i : ℝ) * step) (((i : ℝ) + 1) * step),
      t * B t ≤ single i + ∑ k ∈ intervals, ∫ x in (l k : ℝ) * step..(u k : ℝ) * step, B (t - x))
    (hM₀ : 0 ≤ M 0)
    (hTable : ∀ (i : ℕ), 0 < i → i < last → single i +
      step * (∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), M j) ≤
        ((i : ℝ) * step) * M i) :
    ∀ i : ℕ, i < last → ∀ t ∈ Set.Ioo ((i : ℝ) * step) (((i : ℝ) + 1) * step), B t ≤ M i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hiLast t ht
    rcases Nat.eq_zero_or_pos i with h | hi
    · subst i
      rw [hInitial t (by simpa using ht.2)]
      exact hM₀
    · have h := restrictedBuchstab_gridStep intervals l u hStep hi hIntervals hNonneg
        (fun x hx => hInitial x (hx.trans_lt hStep)) hInt ht (hRec i hi hiLast t ht) M
        (fun j hj y hy => ih j hj (hj.trans hiLast) y hy)
      have hiStep : 0 < (i : ℝ) * step := mul_pos (by exact_mod_cast hi) hStep
      exact h.trans ((div_le_iff₀ hiStep).mpr (by simpa only [mul_comm (M i)] using hTable i hi hiLast))

/-- The integer version of the grid criterion. The mesh is \(w/\texttt{subdivisions}\)
and a table entry is measured in units of \(1/(\texttt{scale}\,w)\). -/
theorem restrictedBuchstab_gridBound_of_integerTable {ι : Type*} (intervals : Finset ι)
    (l u : ι → ℕ) (last : ℕ)
    {B : ℝ → ℝ} {w : ℝ} {subdivisions scale : ℕ} (hw : 0 < w)
    (hSubdivisions : 0 < subdivisions) (hScale : 0 < scale)
    (hIntervals : ∀ k ∈ intervals, 1 ≤ l k ∧ l k ≤ u k)
    (hNonneg : ∀ x, 0 ≤ B x) (hInitial : ∀ x < w / subdivisions, B x = 0)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b) (single counts : ℕ → ℕ)
    (hRec : ∀ (i : ℕ), 0 < i → i < last →
      ∀ t ∈ Set.Ioo ((i : ℝ) * (w / subdivisions)) (((i : ℝ) + 1) * (w / subdivisions)),
      t * B t ≤ (single i : ℝ) + ∑ k ∈ intervals,
        ∫ x in (l k : ℝ) * (w / subdivisions)..(u k : ℝ) * (w / subdivisions), B (t - x))
    (hTable : ∀ (i : ℕ), 0 < i → i < last → subdivisions * scale * single i +
      (∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), counts j) ≤ i * counts i) :
    ∀ i : ℕ, i < last → ∀ t ∈ Set.Ioo ((i : ℝ) * (w / subdivisions)) (((i : ℝ) + 1) * (w / subdivisions)),
      B t ≤ (counts i : ℝ) / ((scale : ℝ) * w) := by
  let step : ℝ := w / subdivisions
  let M (i : ℕ) : ℝ := (counts i : ℝ) / ((scale : ℝ) * w)
  have hsub : (0 : ℝ) < subdivisions := by exact_mod_cast hSubdivisions
  have hscale : (0 : ℝ) < scale := by exact_mod_cast hScale
  refine restrictedBuchstab_gridBound intervals l u last (div_pos hw hsub) hIntervals hNonneg hInitial
    hInt (fun i => (single i : ℝ)) M hRec (by dsimp [M]; positivity) ?_
  intro i hi hiLast
  let T : ℝ := ∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), (counts j : ℝ)
  have hT : (∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), M j) =
      T / ((scale : ℝ) * w) := by
    simp only [T, M, Finset.sum_div]
  have hCount : (subdivisions : ℝ) * (scale : ℝ) * (single i : ℝ) + T ≤ (i : ℝ) * counts i := by
    dsimp [T]
    exact_mod_cast hTable i hi hiLast
  have hNumerator : (single i : ℝ) + step * (T / ((scale : ℝ) * w)) =
      ((subdivisions : ℝ) * (scale : ℝ) * (single i : ℝ) + T) / ((subdivisions : ℝ) * scale) := by
    change _ + (w / (subdivisions : ℝ)) * (T / ((scale : ℝ) * w)) = _
    field_simp [hw.ne', hsub.ne', hscale.ne']
  have hCell : ((i : ℝ) * step) * M i = (i : ℝ) * (counts i : ℝ) / ((subdivisions : ℝ) * scale) := by
    change (i : ℝ) * (w / (subdivisions : ℝ)) * ((counts i : ℝ) / ((scale : ℝ) * w)) = _
    field_simp [hw.ne', hsub.ne', hscale.ne']
  rw [hT, hNumerator, hCell]
  exact div_le_div_of_nonneg_right hCount (mul_nonneg hsub.le hscale.le)

/-- A finite union of grid intervals covering the allowed prime set almost everywhere
gives an upper bound for the shifted convolution in (DLV-E45). -/
theorem restrictedBuchstab_integral_le_intervalCover {ι : Type*} (intervals : Finset ι)
    (l u : ι → ℕ) {B : ℝ → ℝ} {step t : ℝ} {allowed : Set ℝ}
    (hStep : 0 < step) (hNonneg : ∀ y, 0 ≤ B y)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b)
    (hIntervals : ∀ k ∈ intervals, l k ≤ u k)
    (hDisjoint : (intervals : Set ι).PairwiseDisjoint
      (fun k => Set.Ioc ((l k : ℝ) * step) ((u k : ℝ) * step)))
    (hCover : ∀ᵐ x ∂volume, x ∈ allowed → x ∈ ⋃ k ∈ intervals,
      Set.Ioc ((l k : ℝ) * step) ((u k : ℝ) * step)) :
    (∫ x in allowed, B (t - x)) ≤
      ∑ k ∈ intervals, ∫ x in (l k : ℝ) * step..(u k : ℝ) * step, B (t - x) := by
  let cell (k : ι) := Set.Ioc ((l k : ℝ) * step) ((u k : ℝ) * step)
  have hCellInt (k : ι) : IntervalIntegrable (fun x => B (t - x)) volume
      ((l k : ℝ) * step) ((u k : ℝ) * step) := by
    simpa only [sub_sub_cancel] using
      (hInt (t - (l k : ℝ) * step) (t - (u k : ℝ) * step)).comp_sub_left t
  have hIntCover : IntegrableOn (fun x => B (t - x)) (⋃ k ∈ intervals, cell k) :=
    integrableOn_finset_iUnion.mpr (fun k _ => (hCellInt k).1)
  calc
    _ ≤ ∫ x in ⋃ k ∈ intervals, cell k, B (t - x) :=
      setIntegral_mono_set hIntCover (Filter.Eventually.of_forall (fun x => hNonneg (t - x))) hCover
    _ = ∑ k ∈ intervals, ∫ x in cell k, B (t - x) :=
      integral_biUnion_finset intervals (fun _ _ => measurableSet_Ioc) hDisjoint
        (fun k _ => (hCellInt k).1)
    _ = _ := by
      refine Finset.sum_congr rfl (fun k hk => ?_)
      rw [intervalIntegral.integral_of_le
        (mul_le_mul_of_nonneg_right (by exact_mod_cast hIntervals k hk) hStep.le)]

/-- The finite prefix table for (DLV-E45). The certificate consists of the exact
cumulative sums and a rounded integer inequality for each cell. -/
theorem restrictedBuchstab_gridBound_of_prefixTable {ι : Type*} (intervals : Finset ι)
    (l u : ι → ℕ) (last : ℕ) {B : ℝ → ℝ} {w : ℝ} {allowed : Set ℝ} {subdivisions scale : ℕ}
    (hw : 0 < w) (hSubdivisions : 0 < subdivisions) (hScale : 0 < scale)
    (hIntervals : ∀ k ∈ intervals, 1 ≤ l k ∧ l k ≤ u k)
    (hNonneg : ∀ x, 0 ≤ B x) (hInitial : ∀ x < w / subdivisions, B x = 0)
    (hInt : ∀ a b : ℝ, IntervalIntegrable B volume a b)
    (hDisjoint : (intervals : Set ι).PairwiseDisjoint (fun k =>
      Set.Ioc ((l k : ℝ) * (w / subdivisions)) ((u k : ℝ) * (w / subdivisions))))
    (hCover : ∀ᵐ x ∂volume, x ∈ allowed → x ∈ ⋃ k ∈ intervals,
      Set.Ioc ((l k : ℝ) * (w / subdivisions)) ((u k : ℝ) * (w / subdivisions)))
    (single counts prefixMass : ℕ → ℕ)
    (hRec : ∀ t, t * B t = allowed.indicator (fun _ => (1 : ℝ)) t + ∫ x in allowed, B (t - x))
    (hSingle : ∀ i : ℕ, i < last →
      ∀ t ∈ Set.Ioo ((i : ℝ) * (w / subdivisions)) (((i : ℝ) + 1) * (w / subdivisions)),
        allowed.indicator (fun _ => (1 : ℝ)) t ≤ (single i : ℝ))
    (hPrefixZero : prefixMass 0 = 0) (hPrefixStep : ∀ i < last, prefixMass (i + 1) = prefixMass i + counts i)
    (hRounded : ∀ (i : ℕ), 0 < i → i < last → subdivisions * scale * single i +
      (∑ k ∈ intervals, (prefixMass (i + 1 - l k) - prefixMass (i - u k))) ≤ i * counts i) :
    ∀ i : ℕ, i < last → ∀ t ∈ Set.Ioo ((i : ℝ) * (w / subdivisions)) (((i : ℝ) + 1) * (w / subdivisions)),
      B t ≤ (counts i : ℝ) / ((scale : ℝ) * w) := by
  refine restrictedBuchstab_gridBound_of_integerTable intervals l u last hw hSubdivisions hScale
    hIntervals hNonneg hInitial hInt single counts ?_ ?_
  · intro i _ hi t ht
    rw [hRec t]
    exact add_le_add (hSingle i hi t ht)
      (restrictedBuchstab_integral_le_intervalCover intervals l u
        (div_pos hw (by exact_mod_cast hSubdivisions)) hNonneg hInt
        (fun k hk => (hIntervals k hk).2) hDisjoint hCover)
  · have hPrefixSum (i : ℕ) (hi : i ≤ last) : prefixMass i = ∑ j ∈ Finset.range i, counts j := by
      induction i with
      | zero => simpa using hPrefixZero
      | succ j ih =>
        rw [hPrefixStep j (by omega), Finset.sum_range_succ, ih (by omega)]
    intro i hi hiLast
    have hSum : (∑ k ∈ intervals, ∑ j ∈ Finset.Ico (i - u k) (i + 1 - l k), counts j) =
        ∑ k ∈ intervals, (prefixMass (i + 1 - l k) - prefixMass (i - u k)) := by
      refine Finset.sum_congr rfl (fun k hk => ?_)
      obtain ⟨hL, hOrd⟩ := hIntervals k hk
      have hMN : i - u k ≤ i + 1 - l k := by omega
      have h := Finset.sum_range_add_sum_Ico counts hMN
      rw [hPrefixSum (i + 1 - l k) (by omega), hPrefixSum (i - u k) (by omega)]
      omega
    rw [hSum]
    exact hRounded i hi hiLast
/-- Successive integral approximations defining the Buchstab function on expanding intervals. -/
private def buchstabApprox : ℕ → ℝ → ℝ
  | 0, u => 1 / max 1 u
  | n + 1, u => (1 + ∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox n t) / max 1 u
/-- Each finite Buchstab approximation is continuous. -/
private theorem continuous_buchstabApprox (n : ℕ) : Continuous (buchstabApprox n) := by
  have hDen : Continuous (fun u : ℝ => max 1 u) := continuous_const.max continuous_id
  have hDen₀ (u : ℝ) : max 1 u ≠ 0 := (zero_lt_one.trans_le (le_max_left _ _)).ne'
  induction n with
  | zero => exact continuous_const.div hDen hDen₀
  | succ n ih =>
    have hEnd : Continuous (fun u : ℝ => max 1 (u - 1)) := continuous_const.max
      (continuous_id.sub continuous_const)
    have hPrimitive : Continuous (fun b : ℝ => ∫ t in (1 : ℝ)..b, buchstabApprox n t) :=
      intervalIntegral.continuous_primitive (fun a b => ih.intervalIntegrable a b) 1
    exact (continuous_const.add (hPrimitive.comp hEnd)).div hDen hDen₀
/-- Successive Buchstab approximations agree up through u = n+2. -/
private theorem buchstabApprox_succ_eq (n : ℕ) {u : ℝ} (hu : u ≤ (n : ℝ) + 2) :
    buchstabApprox (n + 1) u = buchstabApprox n u := by
  induction n generalizing u with
  | zero =>
    have hu' : u ≤ 2 := by simpa using hu
    have hEnd : max 1 (u - 1) = 1 := max_eq_left (by linarith only [hu'])
    simp only [buchstabApprox, hEnd, intervalIntegral.integral_same, add_zero]
  | succ n ih =>
    have hIntegral : (∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox (n + 1) t) =
        ∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox n t := by
      apply intervalIntegral.integral_congr
      rw [uIcc_of_le (le_max_left _ _)]
      intro t ht
      apply ih
      refine ht.2.trans (max_le ?_ ?_)
      · have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
        linarith only [hn]
      · rw [Nat.cast_succ] at hu
        linarith only [hu]
    change (1 + ∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox (n + 1) t) / max 1 u =
      (1 + ∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox n t) / max 1 u
    rw [hIntegral]
/-- All later Buchstab approximations stabilize on the interval reached at stage n. -/
private theorem buchstabApprox_eq_of_le {n m : ℕ} (hnm : n ≤ m) {u : ℝ} (hu : u ≤ (n : ℝ) + 2) :
    buchstabApprox m u = buchstabApprox n u := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have hCast : (n : ℝ) ≤ m := by exact_mod_cast hm
    exact (buchstabApprox_succ_eq m (by linarith only [hu, hCast])).trans ih

/-- The ordinary Buchstab function, extended by zero below its roughness threshold. -/
def buchstabFunction (u : ℝ) : ℝ := if 1 ≤ u then buchstabApprox ⌈u⌉₊ u else 0
/-- The constructed Buchstab function equals each stabilized approximation on its valid interval. -/
private theorem buchstabFunction_eq_approx {n : ℕ} {u : ℝ} (hu : 1 ≤ u) (hEnd : u ≤ (n : ℝ) + 2) :
    buchstabFunction u = buchstabApprox n u := by
  rw [buchstabFunction, ite_eq_left hu]
  rcases le_total n ⌈u⌉₊ with h | h
  · exact buchstabApprox_eq_of_le h hEnd
  · exact (buchstabApprox_eq_of_le h (by linarith only [Nat.le_ceil u])).symm

/-- The ordinary Buchstab function satisfies the Volterra recurrence used in (DLV-E41). -/
theorem isBuchstabSolution_buchstabFunction : IsBuchstabSolution buchstabFunction := by
  constructor
  · intro a b ha hab
    refine (intervalIntegrable_congr_uIoo ?_).mpr ((continuous_buchstabApprox ⌈b⌉₊).intervalIntegrable a b)
    rw [uIoo_of_le hab]
    intro u hu
    exact buchstabFunction_eq_approx (ha.trans hu.1.le) (by linarith only [hu.2, Nat.le_ceil b])
  · intro u hu
    have h := buchstabFunction_eq_approx (n := 0) hu.1 (by simpa using hu.2)
    simpa only [buchstabApprox, max_eq_right hu.1] using h
  · intro u hu
    let n := ⌈u⌉₊
    have hOne : 1 ≤ u := by linarith only [hu]
    have hReal : u ≤ (n : ℝ) := Nat.le_ceil u
    have hB := buchstabFunction_eq_approx (n := n + 1) hOne (by push_cast; linarith only [hReal])
    have hEnd : 1 ≤ u - 1 := by linarith only [hu]
    have hInt : (∫ t in (1 : ℝ)..(u - 1), buchstabApprox n t) =
        ∫ t in (1 : ℝ)..(u - 1), buchstabFunction t := by
      apply intervalIntegral.integral_congr
      rw [uIcc_of_le hEnd]
      intro t ht
      exact (buchstabFunction_eq_approx ht.1 (by linarith only [ht.2, hReal])).symm
    rw [hB]
    change u * ((1 + ∫ t in (1 : ℝ)..(max 1 (u - 1)), buchstabApprox n t) / max 1 u) = _
    rw [max_eq_right hOne, max_eq_right hEnd, hInt, mul_div_cancel₀ _ (by linarith only [hu] : u ≠ 0)]

end LeanGoldbach
