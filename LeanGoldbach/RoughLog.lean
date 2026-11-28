/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic

/-! The signed rough-number comparison and the three cutoffs of the two-fifths proof. -/

noncomputable section

open Finset
open scoped BigOperators

namespace LeanGoldbach
/-- The three endpoint choices for the rough logarithmic comparison. -/
inductive RoughLogCase
  | oneTenth
  | twoOver21
  | fortySevenOver500

namespace RoughLogCase
/-- The endpoint parameter defining each rough comparison window. -/
def endpoint : RoughLogCase → ℝ
  | .oneTenth => 1 / 10
  | .twoOver21 => 2 / 21
  | .fortySevenOver500 => 47 / 500
/-- The exceptional-set exponent obtained by subtracting the endpoint from one half. -/
def exponent (c : RoughLogCase) : ℝ := 1 / 2 - c.endpoint
/-- The fraction of the main term used to define a deficient center in each rough comparison case. -/
def threshold : RoughLogCase → ℝ
  | .oneTenth => 4 / 25
  | .twoOver21 => 4 / 5
  | .fortySevenOver500 => 87 / 100
/-- The numerical upper bound assigned to the positive rough comparison density in each case. -/
def positiveDensityBound : RoughLogCase → ℝ
  | .oneTenth => 17147 / 1000000
  | .twoOver21 => 4049 / 1000000
  | .fortySevenOver500 => 2733 / 1000000
/-- The numerical upper bound assigned to the negative rough comparison density in each case. -/
def negativeDensityBound : RoughLogCase → ℝ
  | .oneTenth => 189591 / 1000000
  | .twoOver21 => 105715 / 1000000
  | .fortySevenOver500 => 98516 / 1000000
/-- The numerical upper bound for the sieve loss in each rough comparison case. -/
def sieveBound : RoughLogCase → ℝ
  | .oneTenth => 765517 / 1000000
  | .twoOver21 => 172405 / 1000000
  | .fortySevenOver500 => 113764 / 1000000
/-- The retained fraction of the main term after the positive-density charge, negative-density square, and sieve loss. -/
def retainedProportion (c : RoughLogCase) : ℝ :=
  1 - 2 * c.positiveDensityBound - c.negativeDensityBound ^ 2 - c.sieveBound
/-- All three endpoint parameters lie between 47/500 and 1/10. -/
theorem endpoint_bounds (c : RoughLogCase) : 47 / 500 ≤ c.endpoint ∧ c.endpoint ≤ 1 / 10 := by
  cases c <;> norm_num [endpoint]
/-- The exceptional-set exponent is positive for every rough comparison case. -/
theorem exponent_pos (c : RoughLogCase) : 0 < c.exponent := by
  dsimp [exponent]
  linarith [c.endpoint_bounds.2]
/-- The deficiency threshold is positive for every rough comparison case. -/
theorem threshold_pos (c : RoughLogCase) : 0 < c.threshold := by
  cases c <;> norm_num [threshold]
/-- The retained proportion strictly exceeds the deficiency threshold in each rough comparison case. -/
theorem threshold_lt_retainedProportion (c : RoughLogCase) :
    c.threshold < c.retainedProportion := by
  cases c <;> norm_num [retainedProportion, threshold, positiveDensityBound, negativeDensityBound, sieveBound]

end RoughLogCase
/-- A positive gap below 1/100000 for a fixed rough comparison endpoint. -/
structure RoughLogParameters (c : RoughLogCase) where
  gap : ℝ
  gap_pos : 0 < gap
  gap_lt : gap < 1 / 100000

namespace RoughLogParameters

variable {c : RoughLogCase}
/-- The lower endpoint of the rough subset window on logarithmic scales. -/
def lower (_ : RoughLogParameters c) : ℝ := 1 / 4 + c.endpoint
/-- The upper endpoint of the rough subset window, equal to the exceptional-set exponent. -/
def upper (_ : RoughLogParameters c) : ℝ := c.exponent
/-- The lower bound for the adjusted logarithmic scale in a prime-supported window. -/
def primeLower (_ : RoughLogParameters c) : ℝ := 1 / 4 + c.endpoint / 2
/-- Sampling parameters with deficit equal to the case endpoint minus the gap and slack equal to one hundredth of the gap. -/
def sampling (p : RoughLogParameters c) : SamplingParameters where
  delta := c.endpoint - p.gap
  sigma := p.gap / 100
  delta_gt := by linarith [c.endpoint_bounds.1, p.gap_lt]
  delta_lt := by linarith [c.endpoint_bounds.2, p.gap_pos]
  sigma_pos := by linarith [p.gap_pos]
  sigma_small := by linarith [c.endpoint_bounds.1, p.gap_lt]
  sigma_gap := by linarith [c.endpoint_bounds.2, p.gap_lt]
/-- The sampling exponent exceeds the case exponent by exactly the chosen gap. -/
theorem sampling_exponent (p : RoughLogParameters c) :
    1 / 2 - p.sampling.delta = c.exponent + p.gap := by
  dsimp [sampling, RoughLogCase.exponent]
  ring
/-- Any positive exponent allowance accommodates both the adjustable gap and a positive sampling loss. -/
theorem exists_exponent_le (c : RoughLogCase) (ε : ℝ) (hε : 0 < ε) :
    ∃ (p : RoughLogParameters c) (η : ℝ), 0 < η ∧ 1 / 2 - p.sampling.delta + η ≤ c.exponent + ε := by
  let h := min (ε / 4) (1 / 200000 : ℝ)
  have hh : 0 < h := lt_min (by positivity) (by norm_num)
  let p : RoughLogParameters c := ⟨h, hh, (min_le_right _ _).trans_lt (by norm_num)⟩
  refine ⟨p, ε / 2, by positivity, ?_⟩
  rw [p.sampling_exponent]
  have hsmall : p.gap ≤ ε / 4 := min_le_left _ _
  linarith

/-- The full support of the subset cutoff lies inside the bilinear interval at deficit zero. -/
theorem window_inside_box (p : RoughLogParameters c) :
    p.sampling.lowerBoxExponent 0 < p.lower - p.gap / 4 ∧
      p.upper + p.gap / 4 < p.sampling.upperBoxExponent := by
  dsimp [sampling, SamplingParameters.lowerBoxExponent, SamplingParameters.upperBoxExponent,
    lower, upper, RoughLogCase.exponent]
  exact ⟨by linarith [p.gap_pos], by linarith [p.gap_pos]⟩
/-- The prefix threshold and the interval extending 1/25 above it lie strictly within the bilinear sampling box. -/
theorem prefix_inside_box (p : RoughLogParameters c) :
    p.sampling.lowerBoxExponent 0 < p.lower - p.gap / 2 ∧
      p.lower - p.gap / 2 + 1 / 25 < p.sampling.upperBoxExponent := by
  dsimp [sampling, SamplingParameters.lowerBoxExponent, SamplingParameters.upperBoxExponent, lower]
  exact ⟨by linarith [p.gap_pos], by linarith [c.endpoint_bounds.2, p.gap_pos]⟩
/-- The prefix threshold lies above the Type I bound and below 9/25. -/
theorem typeI_below_prefix (p : RoughLogParameters c) :
    1 / 4 + p.sampling.delta / 2 + p.sampling.sigma < p.lower - p.gap / 2 ∧
      p.lower - p.gap / 2 < 9 / 25 := by
  dsimp [sampling, lower]
  exact ⟨by linarith [c.endpoint_bounds.1, p.gap_lt], by linarith [c.endpoint_bounds.2, p.gap_pos]⟩
/-- The enlarged prime window lies within the sampling bounds, and the small-multiplier cutoff lies below the trimmed endpoint. -/
theorem primeWindow_inside_box (p : RoughLogParameters c) :
    1 / 4 + p.sampling.delta / 2 + 2 * p.sampling.sigma < p.primeLower - p.gap / 4 ∧
      p.upper + p.gap / 4 < 1 / 2 - p.sampling.delta - 2 * p.sampling.sigma ∧
      p.sampling.delta + p.sampling.sigma < c.endpoint - p.gap / 4 := by
  dsimp [sampling, primeLower, upper, RoughLogCase.exponent]
  exact ⟨by linarith [p.gap_pos], by linarith [p.gap_pos], by linarith [p.gap_pos]⟩

end RoughLogParameters
/-- A decreasing block weight equal to one through 9/25 and zero from 39/100 onwards. -/
def roughBlockWindow (t : ℝ) : ℝ :=
  Real.smoothTransition ((39 / 100 - t) / (39 / 100 - 9 / 25))
/-- A smooth lower cutoff with transition from one quarter to one eighth of the gap below the nominal lower bound. -/
def roughLowerCut {c : RoughLogCase} (p : RoughLogParameters c) (l t : ℝ) : ℝ :=
  Real.smoothTransition ((t - (l - p.gap / 4)) / (p.gap / 8))
/-- The lower cutoff is one at and above the nominal bound minus one eighth of the gap. -/
theorem roughLowerCut_eq_one {c : RoughLogCase} (p : RoughLogParameters c)
    {l t : ℝ} (h : l - p.gap / 8 ≤ t) : roughLowerCut p l t = 1 :=
  Real.smoothTransition.one_of_one_le
    ((le_div_iff₀ (by linarith [p.gap_pos] : 0 < p.gap / 8)).2 (by linarith))
/-- A nonzero lower cutoff places its argument strictly above the nominal bound minus one quarter of the gap. -/
theorem roughLowerCut_lt_of_ne_zero {c : RoughLogCase} (p : RoughLogParameters c) {l t : ℝ}
    (h : roughLowerCut p l t ≠ 0) : l - p.gap / 4 < t := by
  apply lt_of_not_ge
  intro ht
  exact h (Real.smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (by linarith [p.gap_pos])))
/-- A smooth weight imposing both ends of the rough subset window. -/
def roughSubsetWindow {c : RoughLogCase} (p : RoughLogParameters c) (t : ℝ) : ℝ :=
  roughLowerCut p p.lower t * roughLowerCut p (-p.upper) (-t)
/-- The subset weight is one between the lower endpoint minus gap/8 and the upper endpoint plus gap/8. -/
theorem roughSubsetWindow_eq_one {c : RoughLogCase} (p : RoughLogParameters c) {t : ℝ}
    (hlo : p.lower - p.gap / 8 ≤ t) (hhi : t ≤ p.upper + p.gap / 8) :
    roughSubsetWindow p t = 1 := by
  rw [roughSubsetWindow, roughLowerCut_eq_one p hlo,
    roughLowerCut_eq_one p (by linarith : -p.upper - p.gap / 8 ≤ -t), mul_one]
/-- The rough subset window has weight at most one. -/
theorem roughSubsetWindow_le_one {c : RoughLogCase} (p : RoughLogParameters c) (t : ℝ) :
    roughSubsetWindow p t ≤ 1 := by
  unfold roughSubsetWindow roughLowerCut
  exact (mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _)
    (Real.smoothTransition.nonneg _)).trans (by rw [one_mul]; exact Real.smoothTransition.le_one _)
/-- The logarithmic scale of a block, obtained by adding its labelled atom scales. -/
def roughBlockScale {k : ℕ} (θ : Fin k → ℝ) (S : Finset (Fin k)) : ℝ := ∑ i ∈ S, θ i
/-- The product of the complementary window weights over every nonempty subset of atoms. -/
def roughSubsetProduct {c : RoughLogCase} (p : RoughLogParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∏ S ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
    (1 - roughSubsetWindow p (roughBlockScale θ S))
/-- The product of all complementary rough subset weights is nonnegative. -/
theorem roughSubsetProduct_nonneg {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) : 0 ≤ roughSubsetProduct p θ :=
  prod_nonneg (fun _ _ => sub_nonneg.mpr (roughSubsetWindow_le_one _ _))
/-- A single nonempty subset in the region of unit window weight makes the entire complementary product vanish. -/
theorem roughSubsetProduct_eq_zero {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) (S : Finset (Fin k)) (hS : S.Nonempty)
    (hlo : p.lower - p.gap / 8 ≤ roughBlockScale θ S)
    (hhi : roughBlockScale θ S ≤ p.upper + p.gap / 8) :
    roughSubsetProduct p θ = 0 := by
  unfold roughSubsetProduct
  apply Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hS.ne_empty, by simp⟩)
  rw [roughSubsetWindow_eq_one p hlo hhi, sub_self]
/-- The prime-supported subset weight imposing both a total-scale window and a lower cutoff on every selected atom. -/
def roughPrimeSubsetWindow {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) (S : Finset (Fin k)) : ℝ :=
  roughLowerCut p p.primeLower (roughBlockScale θ S) *
    roughLowerCut p (-p.upper) (-roughBlockScale θ S) *
      ∏ i ∈ S, roughLowerCut p c.endpoint (θ i)

/-- The second factor of the short product is the designated large prime. -/
def roughPrimePairWindow {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) (i j : Fin k) : ℝ :=
  roughLowerCut p c.endpoint (θ j) *
    roughLowerCut p (-p.upper) (-(θ j + θ i)) *
      roughLowerCut p p.primeLower (θ j + θ i / 2)
/-- The product of complementary prime-subset and ordered distinct-pair windows. -/
def roughPrimeAvoidanceProduct {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  (∏ S ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅, (1 - roughPrimeSubsetWindow p θ S)) *
    ∏ ij ∈ ((Finset.univ : Finset (Fin k)) ×ˢ Finset.univ).filter (fun ij => ij.1 ≠ ij.2),
      (1 - roughPrimePairWindow p θ ij.1 ij.2)
/-- The combined avoidance weight for prime-supported subsets and ordered pairs is nonnegative. -/
theorem roughPrimeAvoidanceProduct_nonneg {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) : 0 ≤ roughPrimeAvoidanceProduct p θ := by
  have h₀ (l t : ℝ) : 0 ≤ roughLowerCut p l t := Real.smoothTransition.nonneg _
  have h₁ (l t : ℝ) : roughLowerCut p l t ≤ 1 := Real.smoothTransition.le_one _
  have hmul {a b : ℝ} (ha : a ≤ 1) (hb : 0 ≤ b) (h : b ≤ 1) : a * b ≤ 1 := by
    simpa only [one_mul] using (mul_le_mul_of_nonneg_right ha hb).trans (by simpa using h : 1 * b ≤ 1)
  apply mul_nonneg
  · apply prod_nonneg
    intro S _
    apply sub_nonneg.mpr
    unfold roughPrimeSubsetWindow
    have hprod₀ := prod_nonneg (s := S) (fun i _ => h₀ c.endpoint (θ i))
    have hprod₁ : (∏ i ∈ S, roughLowerCut p c.endpoint (θ i)) ≤ 1 := by
      simpa only [prod_const_one] using Finset.prod_le_prod₀ (s := S)
        (fun i _ => h₀ c.endpoint (θ i)) (fun i _ => h₁ c.endpoint (θ i))
    exact hmul (hmul (h₁ _ _) (h₀ _ _) (h₁ _ _)) hprod₀ hprod₁
  · apply prod_nonneg
    intro ij _
    apply sub_nonneg.mpr
    unfold roughPrimePairWindow
    exact hmul (hmul (h₁ _ _) (h₀ _ _) (h₁ _ _)) (h₀ _ _) (h₁ _ _)

/-- The supported all-large-prime subsets meet both inequalities of equation (3). -/
theorem roughPrimeSubsetWindow_scale {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} {θ : Fin k → ℝ} {S : Finset (Fin k)} (h : roughPrimeSubsetWindow p θ S ≠ 0) :
    1 / 4 + p.sampling.delta / 2 + 2 * p.sampling.sigma < roughBlockScale θ S ∧
      roughBlockScale θ S < 1 / 2 - p.sampling.delta - 2 * p.sampling.sigma ∧
      ∀ i ∈ S, p.sampling.delta + p.sampling.sigma < θ i := by
  unfold roughPrimeSubsetWindow at h
  obtain ⟨ha, hb⟩ := mul_ne_zero_iff.mp h
  obtain ⟨ha₁, ha₂⟩ := mul_ne_zero_iff.mp ha
  have hLo := roughLowerCut_lt_of_ne_zero p ha₁
  have hHi := roughLowerCut_lt_of_ne_zero p ha₂
  obtain ⟨h₁, h₂, h₃⟩ := p.primeWindow_inside_box
  refine ⟨h₁.trans hLo, by linarith only [h₂, hHi], fun i hi => ?_⟩
  have hi' : roughLowerCut p c.endpoint (θ i) ≠ 0 := fun hz => hb (Finset.prod_eq_zero hi hz)
  exact h₃.trans (roughLowerCut_lt_of_ne_zero p hi')

/-- For a designated pair, the smaller prime's scale is charged with weight one half. -/
theorem roughPrimePairWindow_scale {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} {θ : Fin k → ℝ} {i j : Fin k} (h : roughPrimePairWindow p θ i j ≠ 0) :
    1 / 4 + p.sampling.delta / 2 + 2 * p.sampling.sigma < θ j + θ i / 2 ∧
      θ j + θ i < 1 / 2 - p.sampling.delta - 2 * p.sampling.sigma ∧
      p.sampling.delta + p.sampling.sigma < θ j := by
  unfold roughPrimePairWindow at h
  obtain ⟨ha, hb⟩ := mul_ne_zero_iff.mp h
  obtain ⟨ha₁, ha₂⟩ := mul_ne_zero_iff.mp ha
  have hHi := roughLowerCut_lt_of_ne_zero p ha₂
  obtain ⟨h₁, h₂, h₃⟩ := p.primeWindow_inside_box
  exact ⟨h₁.trans (roughLowerCut_lt_of_ne_zero p hb), by linarith only [h₂, hHi],
    h₃.trans (roughLowerCut_lt_of_ne_zero p ha₁)⟩

/-- The convolution logarithm on labelled atoms, with the smooth block weights. -/
def roughPartitionMultiplier {k : ℕ} (θ : Fin k → ℝ) (blockWindow : ℝ → ℝ := roughBlockWindow) : ℝ :=
  ∑ π : Finpartition (Finset.univ : Finset (Fin k)),
    (-1 : ℝ) ^ (π.parts.card - 1) * ((π.parts.card - 1).factorial : ℝ) *
      ∏ S ∈ π.parts, blockWindow (roughBlockScale θ S)
/-- Wherever the complementary subset product survives, each nonempty block window equals the indicator of the scale cutoff. -/
private theorem roughBlockWindow_eq_indicator {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} {θ : Fin k → ℝ} (hP : roughSubsetProduct p θ ≠ 0)
    {S : Finset (Fin k)} (hS : S.Nonempty) :
    roughBlockWindow (roughBlockScale θ S) =
      if roughBlockScale θ S < p.lower - p.gap / 8 then 1 else 0 := by
  have hLo : p.lower - p.gap / 8 < 9 / 25 := by
    dsimp [RoughLogParameters.lower]
    linarith [c.endpoint_bounds.2, p.gap_pos]
  have hHi : 39 / 100 < p.upper + p.gap / 8 := by
    dsimp [RoughLogParameters.upper, RoughLogCase.exponent]
    linarith [c.endpoint_bounds.2, p.gap_pos]
  split_ifs with h
  · apply Real.smoothTransition.one_of_one_le
    apply (le_div_iff₀ (by norm_num : 0 < (39 / 100 - 9 / 25 : ℝ))).2
    linarith
  · apply Real.smoothTransition.zero_of_nonpos
    have hgt : p.upper + p.gap / 8 < roughBlockScale θ S :=
      lt_of_not_ge (fun hb => hP (roughSubsetProduct_eq_zero p θ S hS (le_of_not_gt h) hb))
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by norm_num)
/-- A block window that agrees with a sharp cutoff on every nonempty subset gives an integer-valued partition multiplier. -/
theorem roughPartitionMultiplier_integer_of_indicator {k : ℕ} (θ : Fin k → ℝ)
    (blockWindow : ℝ → ℝ) (cutoff : ℝ)
    (hwindow : ∀ S : Finset (Fin k), S.Nonempty →
      blockWindow (roughBlockScale θ S) = if roughBlockScale θ S < cutoff then 1 else 0) :
    ∃ z : ℤ, roughPartitionMultiplier θ blockWindow = z := by
  let z (π : Finpartition (Finset.univ : Finset (Fin k))) : ℤ :=
    (-1 : ℤ) ^ (π.parts.card - 1) * ((π.parts.card - 1).factorial : ℤ) *
      ∏ S ∈ π.parts, if roughBlockScale θ S < cutoff then 1 else 0
  refine ⟨∑ π, z π, ?_⟩
  rw [roughPartitionMultiplier, Int.cast_sum]
  apply sum_congr rfl
  intro π _
  dsimp [z]
  push_cast
  congr 1
  apply prod_congr rfl
  intro S hS
  rw [hwindow S (π.nonempty_of_mem_parts hS)]
/-- The rough partition multiplier is integer-valued wherever the complementary subset product is nonzero. -/
theorem roughPartitionMultiplier_integer {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} {θ : Fin k → ℝ} (hP : roughSubsetProduct p θ ≠ 0) :
    ∃ z : ℤ, roughPartitionMultiplier θ = z :=
  roughPartitionMultiplier_integer_of_indicator θ roughBlockWindow (p.lower - p.gap / 8)
    (fun _ hS => roughBlockWindow_eq_indicator p hP hS)
/-- The positive and negative parts of the rough partition multiplier. -/
inductive RoughLogPart
  | positive
  | negative
/-- The nonnegative magnitude of the chosen signed part of a real partition coefficient. -/
def RoughLogPart.multiplier (part : RoughLogPart) (C : ℝ) : ℝ :=
  match part with
  | .positive => max C 0
  | .negative => max (-C) 0
/-- Each signed-part magnitude is nonnegative. -/
theorem RoughLogPart.multiplier_nonneg (part : RoughLogPart) (C : ℝ) :
    0 ≤ part.multiplier C := by
  cases part <;> exact le_max_right _ _
/-- The positive magnitude minus the negative magnitude recovers the original real coefficient. -/
theorem roughPartitionMultiplier_signed (C : ℝ) :
    RoughLogPart.positive.multiplier C - RoughLogPart.negative.multiplier C = C := by
  unfold RoughLogPart.multiplier
  rcases le_total 0 C with hC | hC
  · rw [max_eq_left hC, max_eq_right (neg_nonpos.mpr hC), sub_zero]
  · rw [max_eq_right hC, max_eq_left (neg_nonneg.mpr hC), zero_sub, neg_neg]
/-- A smooth version of the chosen signed-part magnitude that agrees with it on integer coefficients. -/
def RoughLogPart.smoothMultiplier (part : RoughLogPart) (C : ℝ) : ℝ :=
  let r := match part with | .positive => C | .negative => -C
  r * Real.smoothTransition (2 * (r - 1 / 4))

/-- The positive and negative weights have a smooth implementation on the surviving support. -/
theorem roughPartition_weight_eq_smooth {c : RoughLogCase} (p : RoughLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) (part : RoughLogPart) :
    roughSubsetProduct p θ * part.multiplier (roughPartitionMultiplier θ) =
      roughSubsetProduct p θ * part.smoothMultiplier (roughPartitionMultiplier θ) := by
  by_cases hP : roughSubsetProduct p θ = 0
  · simp [hP]
  obtain ⟨z, hz⟩ := roughPartitionMultiplier_integer p hP
  have h (j : ℤ) : max (j : ℝ) 0 =
      (j : ℝ) * Real.smoothTransition (2 * ((j : ℝ) - 1 / 4)) := by
    by_cases hj : j ≤ 0
    · have hj' : (j : ℝ) ≤ 0 := by exact_mod_cast hj
      rw [max_eq_right hj', Real.smoothTransition.zero_of_nonpos (by linarith : 2 * ((j : ℝ) - 1 / 4) ≤ 0),
        mul_zero]
    · have hj' : 1 ≤ (j : ℝ) := by exact_mod_cast (by omega : (1 : ℤ) ≤ j)
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ j),
        Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 2 * ((j : ℝ) - 1 / 4)), mul_one]
  rw [hz]
  congr 1
  cases part
  · exact h z
  · simpa only [Int.cast_neg, RoughLogPart.multiplier, RoughLogPart.smoothMultiplier] using h (-z)
/-- The prime roughness cutoff X to the power 1/25. -/
def roughPrimeCutoff (x : Scale) : ℝ := x.X ^ (1 / 25 : ℝ)
/-- A smooth prime weight rising from zero at the roughness cutoff to one at twice that cutoff. -/
def roughPrimeWindow (x : Scale) (t : ℝ) : ℝ :=
  Real.smoothTransition (t / roughPrimeCutoff x - 1)
/-- The weight of a prime power of exponent j uses a smooth prime cutoff for exponent one and a sharp cutoff for higher powers, with factor 1/j. -/
def roughPrimePowerWeight (x : Scale) (a j : ℕ) : ℝ :=
  (if j = 1 then roughPrimeWindow x a else if roughPrimeCutoff x < (a : ℝ) then 1 else 0) / (j : ℝ)
/-- Every rough prime-power weight is nonnegative. -/
theorem roughPrimePowerWeight_nonneg (x : Scale) (a j : ℕ) :
    0 ≤ roughPrimePowerWeight x a j := by
  unfold roughPrimePowerWeight
  apply div_nonneg _ (Nat.cast_nonneg _)
  split_ifs <;> first | exact Real.smoothTransition.nonneg _ | norm_num
/-- A smooth cutoff for the total product, equal to one through half the truncation scale and zero from the full truncation scale onwards. -/
def roughProductWindow (x : Scale) (n : ℝ) : ℝ :=
  Real.smoothTransition (2 - 2 * n / (x.X * x.log ^ 2))
/-- The logarithm of an atom divided by the logarithm of the ambient scale X. -/
def roughAtomScale (x : Scale) (t : ℝ) : ℝ := Real.log t / Real.log x.X
/-- The damped logarithmic weight of a labelled tuple for one signed part, imposing prime-supported avoidance on ordinary tuples. -/
def roughLogTupleWeight {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) (ordinary : Bool) {k : ℕ} (t : Fin k → ℝ) : ℝ :=
  let n := ∏ i, t i
  let θ := fun i => roughAtomScale x (t i)
  (Real.log n * x.damping n * roughProductWindow x n) *
    (roughSubsetProduct p θ * (if ordinary then roughPrimeAvoidanceProduct p θ else 1) *
      part.multiplier (roughPartitionMultiplier θ)) / (k.factorial : ℝ)
/-- The positive exponent vectors with total exponent at most the chosen atom bound, which defaults to 25. -/
def roughExponents (k : ℕ) (maxAtoms : ℕ := 25) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset (fun _ : Fin k => Icc 1 maxAtoms)).filter (fun j => ∑ i, j i ≤ maxAtoms)
/-- The finite set of primes between two and the sampling height. -/
def roughPrimeIndices (x : Scale) : Finset ℕ :=
  (Icc 2 x.H0).filter Nat.Prime
/-- The labelled prime-base tuples with prescribed exponents whose power product equals the given integer. -/
def roughAtomTuples (x : Scale) {k : ℕ} (j : Fin k → ℕ) (n : ℕ) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset (fun _ : Fin k => roughPrimeIndices x)).filter (fun p => ∏ i, p i ^ j i = n)

/-- The positive or negative comparison coefficient, including damping and the degree cutoff. -/
def roughLogCoefficient {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 25, ∑ j ∈ roughExponents k, ∑ a ∈ roughAtomTuples x j n,
    roughLogTupleWeight x p part (decide (∀ i, j i = 1)) (fun i => ((a i ^ j i : ℕ) : ℝ)) *
      ∏ i, roughPrimePowerWeight x (a i) (j i)
/-- The rough logarithmic coefficient of either signed part is nonnegative at every integer. -/
theorem roughLogCoefficient_nonneg {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) (n : ℕ) : 0 ≤ roughLogCoefficient x p part n := by
  unfold roughLogCoefficient
  apply sum_nonneg
  intro k _
  apply sum_nonneg
  intro j _
  apply sum_nonneg
  intro a ha
  have hn : (∏ i, (((a i ^ j i : ℕ) : ℝ))) = (n : ℝ) := by
    exact_mod_cast (mem_filter.mp ha).2
  have hweight : 0 ≤ roughLogTupleWeight x p part (decide (∀ i, j i = 1))
      (fun i => ((a i ^ j i : ℕ) : ℝ)) := by
    simp only [roughLogTupleWeight, hn]
    refine div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (Real.log_natCast_nonneg _) (Real.exp_nonneg _))
      (Real.smoothTransition.nonneg _))
      (mul_nonneg (mul_nonneg (roughSubsetProduct_nonneg _ _) ?_) (part.multiplier_nonneg _))) (Nat.cast_nonneg _)
    split_ifs
    · exact roughPrimeAvoidanceProduct_nonneg _ _
    · norm_num
  exact mul_nonneg hweight (prod_nonneg (fun _ _ => roughPrimePowerWeight_nonneg _ _ _))
/-- The finite Fourier sum on the circle with the selected signed-part coefficients. -/
def roughLogSum {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (roughLogCoefficient x p part n : ℂ) * frequency n α
/-- The Fourier sum for either signed part of the rough comparison is continuous on the circle. -/
theorem continuous_roughLogSum {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c)
    (part : RoughLogPart) : Continuous (roughLogSum x p part) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier (n : ℤ)).continuous)
/-- The signed rough Fourier comparison obtained by subtracting the negative-part sum from the positive-part sum. -/
def roughLogComparison {c : RoughLogCase} (x : Scale) (p : RoughLogParameters c) (α : Circle) : ℂ :=
  roughLogSum x p .positive α - roughLogSum x p .negative α

end LeanGoldbach
