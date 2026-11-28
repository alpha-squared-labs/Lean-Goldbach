/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.RoughLog

/-! The grouped deletion windows and the comparison coefficients for (DLV-E40)–(DLV-E46). -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach
/-- The three endpoint choices for the grouped logarithmic comparison. -/
inductive GroupedLogCase
  | oneNinth
  | elevenOver100
  | threeOver28

namespace GroupedLogCase
/-- The endpoint parameter attached to each grouped comparison case. -/
def endpoint : GroupedLogCase → ℝ
  | .oneNinth => 1 / 9
  | .elevenOver100 => 11 / 100
  | .threeOver28 => 3 / 28
/-- The exceptional-set exponent obtained by subtracting the chosen endpoint from one half. -/
def exponent (c : GroupedLogCase) : ℝ := 1 / 2 - c.endpoint
/-- The fraction of the main term used to define deficient centers in each case. -/
def threshold : GroupedLogCase → ℝ
  | .oneNinth => 1 / 25
  | .elevenOver100 => 3 / 8
  | .threeOver28 => 7 / 10
/-- The numerical upper bound assigned to the positive comparison density in each case. -/
def positiveDensityBound : GroupedLogCase → ℝ
  | .oneNinth => 16254578 / 100000000
  | .elevenOver100 => 10272812 / 100000000
  | .threeOver28 => 8408208 / 100000000
/-- The numerical upper bound assigned to the negative comparison density in each case. -/
def negativeDensityBound : GroupedLogCase → ℝ
  | .oneNinth => 17438038 / 100000000
  | .elevenOver100 => 15120681 / 100000000
  | .threeOver28 => 13303349 / 100000000
/-- The numerical upper bound assigned to the marked compensation density in each case. -/
def compensationDensityBound : GroupedLogCase → ℝ
  | .oneNinth => 256551595 / 100000000
  | .elevenOver100 => 189140264 / 100000000
  | .threeOver28 => 84679060 / 100000000
/-- The fraction left after charging both squared comparison densities and the compensation cross term. -/
def retainedProportion (c : GroupedLogCase) : ℝ :=
  1 - c.positiveDensityBound ^ 2 - c.negativeDensityBound ^ 2 -
    2 * c.compensationDensityBound * c.negativeDensityBound
/-- The three endpoints lie between 3/28 and 1/9. -/
theorem endpoint_bounds (c : GroupedLogCase) : 3 / 28 ≤ c.endpoint ∧ c.endpoint ≤ 1 / 9 := by
  cases c <;> norm_num [endpoint]
/-- Every grouped comparison case uses a positive deficiency threshold. -/
theorem threshold_pos (c : GroupedLogCase) : 0 < c.threshold := by
  cases c <;> norm_num [threshold]
/-- The retained proportion exceeds the deficiency threshold in each of the three cases. -/
theorem threshold_lt_retainedProportion (c : GroupedLogCase) :
    c.threshold < c.retainedProportion := by
  cases c <;> norm_num [retainedProportion, threshold, positiveDensityBound,
    negativeDensityBound, compensationDensityBound]

end GroupedLogCase
/-- A positive gap below 1/100000 for the chosen grouped comparison case. -/
structure GroupedLogParameters (c : GroupedLogCase) where
  gap : ℝ
  gap_pos : 0 < gap
  gap_lt : gap < 1 / 100000

namespace GroupedLogParameters

variable {c : GroupedLogCase}
/-- The lower endpoint of the grouped subset window on logarithmic scales. -/
def lower (_ : GroupedLogParameters c) : ℝ := 1 / 4 + c.endpoint
/-- The upper endpoint of the grouped subset window on logarithmic scales. -/
def upper (_ : GroupedLogParameters c) : ℝ := 1 / 2 - c.endpoint
/-- The lower bound for the adjusted scale in the prime-supported window. -/
def primeLower (_ : GroupedLogParameters c) : ℝ := 1 / 4 + c.endpoint / 2
/-- The length of the grouped subset window on logarithmic scales. -/
def width (p : GroupedLogParameters c) : ℝ := p.upper - p.lower
/-- The exponent defining the ordinary rough-prime cutoff, capped at 1/40 and half the window width. -/
def roughExponent (p : GroupedLogParameters c) : ℝ := min (1 / 40) (p.width / 2)
/-- The amount trimmed from a window endpoint, equal to 49/100 of its width. -/
def trim (p : GroupedLogParameters c) : ℝ := (49 / 100) * p.width
/-- The grouped subset window has width between 1/36 and 1/28. -/
theorem width_bounds (p : GroupedLogParameters c) : 1 / 36 ≤ p.width ∧ p.width ≤ 1 / 28 := by
  dsimp [width, upper, lower]
  exact ⟨by linarith [c.endpoint_bounds.2], by linarith [c.endpoint_bounds.1]⟩
/-- The ordinary rough-prime cutoff exponent is positive. -/
theorem roughExponent_pos (p : GroupedLogParameters c) : 0 < p.roughExponent :=
  lt_min (by norm_num) (by linarith [p.width_bounds.1])
/-- Sampling parameters with deficit equal to the endpoint minus the gap and slack equal to one hundredth of the gap. -/
def sampling (p : GroupedLogParameters c) : SamplingParameters where
  delta := c.endpoint - p.gap
  sigma := p.gap / 100
  delta_gt := by linarith [c.endpoint_bounds.1, p.gap_lt]
  delta_lt := by linarith [c.endpoint_bounds.2, p.gap_pos]
  sigma_pos := by linarith [p.gap_pos]
  sigma_small := by linarith [c.endpoint_bounds.1, p.gap_lt]
  sigma_gap := by linarith [c.endpoint_bounds.2, p.gap_lt]
/-- For any positive exponent allowance, choose the gap and a positive sampling loss within that allowance. -/
theorem exists_exponent_le (c : GroupedLogCase) (ε : ℝ) (hε : 0 < ε) :
    ∃ (p : GroupedLogParameters c) (η : ℝ), 0 < η ∧
      1 / 2 - p.sampling.delta + η ≤ c.exponent + ε := by
  let gap := min (ε / 4) (1 / 200000 : ℝ)
  have hgap : 0 < gap := lt_min (by positivity) (by norm_num)
  let p : GroupedLogParameters c := ⟨gap, hgap, (min_le_right _ _).trans_lt (by norm_num)⟩
  refine ⟨p, ε / 2, by positivity, ?_⟩
  have h : p.gap ≤ ε / 4 := min_le_left _ _
  dsimp only [sampling, GroupedLogCase.exponent]
  linarith only [h, hε]
/-- The enlarged subset and prime-supported windows fit strictly inside their sampling bounds. -/
theorem windows_inside_boxes (p : GroupedLogParameters c) :
    p.sampling.lowerBoxExponent 0 < p.lower - p.gap / 4 ∧
      1 / 4 + p.sampling.delta / 2 + 2 * p.sampling.sigma < p.primeLower - p.gap / 4 ∧
      p.upper + p.gap / 4 < 1 / 2 - p.sampling.delta - 2 * p.sampling.sigma := by
  dsimp [sampling, SamplingParameters.lowerBoxExponent, lower, upper, primeLower]
  exact ⟨by linarith [p.gap_pos], by linarith [p.gap_pos], by linarith [p.gap_pos]⟩

end GroupedLogParameters

variable {c : GroupedLogCase}
/-- A smooth lower cutoff that rises from zero to one over an interval of length gap/8. -/
def groupedLowerCut (gap cutoff t : ℝ) : ℝ :=
  Real.smoothTransition ((t - (cutoff - gap / 4)) / (gap / 8))
/-- A nonzero lower cutoff forces the argument above the cutoff point minus gap/4. -/
theorem groupedLowerCut_lt_of_ne_zero {gap cutoff t : ℝ} (hgap : 0 < gap)
    (h : groupedLowerCut gap cutoff t ≠ 0) : cutoff - gap / 4 < t := by
  apply lt_of_not_ge
  intro ht
  exact h (Real.smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (by positivity)))
/-- The lower cutoff is one from the cutoff point minus gap/8 onwards. -/
theorem groupedLowerCut_eq_one {gap cutoff t : ℝ} (hgap : 0 < gap)
    (h : cutoff - gap / 8 ≤ t) : groupedLowerCut gap cutoff t = 1 :=
  Real.smoothTransition.one_of_one_le ((le_div_iff₀ (by positivity)).mpr (by linarith))
/-- A smooth interval weight obtained by imposing a lower cutoff at each end. -/
def groupedInterval (gap lower upper t : ℝ) : ℝ :=
  groupedLowerCut gap lower t * groupedLowerCut gap (-upper) (-t)
/-- The smooth interval weight takes values between zero and one. -/
theorem groupedInterval_mem_Icc (gap lower upper t : ℝ) :
    groupedInterval gap lower upper t ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg (Real.smoothTransition.nonneg _) (Real.smoothTransition.nonneg _),
    (mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _) (Real.smoothTransition.nonneg _)).trans
      (by simpa using Real.smoothTransition.le_one _)⟩
/-- The product of the complementary interval weights over all nonempty subsets of atoms. -/
def groupedSubsetAvoidance (p : GroupedLogParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∏ S ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
    (1 - groupedInterval p.gap p.lower p.upper (roughBlockScale θ S))
/-- The decreasing block cutoff with transition between one third and two thirds of the grouped window width above its lower endpoint. -/
def groupedBlockWindow (p : GroupedLogParameters c) (t : ℝ) : ℝ :=
  Real.smoothTransition ((p.lower + 2 * p.width / 3 - t) / (p.width / 3))

/-- At most four groups are required because every endpoint has d / w ≤ 4. -/
def groupedSmallAssignments {k : ℕ} (small : Finset (Fin k)) : Finset (Fin k → ℕ) :=
  Fintype.piFinset (fun i => if i ∈ small then Icc 1 4 else {0})
/-- The subsets of small atoms whose total lower group bound is strictly below the endpoint. -/
def groupedPossibleMultipliers (p : GroupedLogParameters c) {k : ℕ}
    (small : Finset (Fin k)) (group : Fin k → ℕ) : Finset (Finset (Fin k)) := by
  classical
  exact small.powerset.filter (fun B => p.width * (∑ i ∈ B, (group i : ℝ)) < c.endpoint)

/-- All feasible multiplier subsets are tested in the same deletion window. -/
def groupedPrimeSupportWindow (p : GroupedLogParameters c) {k : ℕ}
    (θ : Fin k → ℝ) (S large : Finset (Fin k)) (group : Fin k → ℕ) : ℝ :=
  let small := S \ large
  let coordGap := p.gap / (k + 1 : ℝ)
  let t := roughBlockScale θ S
  groupedLowerCut p.gap (-p.upper) (-t) *
    (∏ i ∈ large, groupedLowerCut coordGap c.endpoint (θ i)) *
    (∏ i ∈ small, groupedInterval coordGap ((group i : ℝ) * p.width)
      (min (((group i : ℝ) + 1) * p.width) c.endpoint) (θ i)) *
    ∏ B ∈ groupedPossibleMultipliers p small group,
      groupedLowerCut p.gap p.primeLower (t - roughBlockScale θ B / 2)
/-- The prime-supported window for a subset with one designated small coordinate and all others above the endpoint cutoff. -/
def groupedSinglePrimeWindow (p : GroupedLogParameters c) {k : ℕ}
    (θ : Fin k → ℝ) (S : Finset (Fin k)) (i : Fin k) : ℝ :=
  let t := roughBlockScale θ S
  groupedLowerCut p.gap (-p.upper) (-t) *
    groupedLowerCut p.gap p.primeLower (t - θ i / 2) *
    groupedLowerCut p.gap (-c.endpoint) (-θ i) *
      ∏ j ∈ S.erase i, groupedLowerCut p.gap c.endpoint (θ j)
/-- The complementary weight over all grouped prime-support windows and all single-prime windows. -/
def groupedPrimeAvoidance (p : GroupedLogParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∏ S ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅,
    ((∏ large ∈ S.powerset, ∏ group ∈ groupedSmallAssignments (S \ large),
      (1 - groupedPrimeSupportWindow p θ S large group)) *
      ∏ i ∈ S, (1 - groupedSinglePrimeWindow p θ S i))
/-- A finite product of numbers in the closed unit interval stays in that interval. -/
theorem product_mem_unitInterval {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (h : ∀ i ∈ s, f i ∈ Set.Icc 0 1) : (∏ i ∈ s, f i) ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨prod_nonneg (fun i hi => (h i hi).1), by
    simpa only [prod_const_one] using prod_le_prod₀ (fun i hi => (h i hi).1) (fun i hi => (h i hi).2)⟩
/-- Multiplication preserves the closed unit interval. -/
private theorem mul_mem_unitInterval {a b : ℝ} (ha : a ∈ Set.Icc 0 1) (hb : b ∈ Set.Icc 0 1) :
    a * b ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg ha.1 hb.1, (mul_le_mul_of_nonneg_right ha.2 hb.1).trans (by simpa using hb.2)⟩
/-- Subtracting a number in the closed unit interval from one preserves that interval. -/
private theorem one_sub_mem_unitInterval {a : ℝ} (ha : a ∈ Set.Icc 0 1) :
    1 - a ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨sub_nonneg.mpr ha.2, sub_le_self _ ha.1⟩
/-- The smooth lower cutoff takes values between zero and one. -/
private theorem groupedLowerCut_mem_unitInterval (gap cutoff t : ℝ) :
    groupedLowerCut gap cutoff t ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
/-- The complementary weight for subset windows lies between zero and one. -/
theorem groupedSubsetAvoidance_mem_unitInterval (p : GroupedLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) : groupedSubsetAvoidance p θ ∈ Set.Icc (0 : ℝ) 1 :=
  product_mem_unitInterval _ _ fun _ _ => one_sub_mem_unitInterval (groupedInterval_mem_Icc _ _ _ _)
/-- The complementary weight for all prime-supported windows lies between zero and one. -/
theorem groupedPrimeAvoidance_mem_unitInterval (p : GroupedLogParameters c)
    {k : ℕ} (θ : Fin k → ℝ) : groupedPrimeAvoidance p θ ∈ Set.Icc (0 : ℝ) 1 := by
  apply product_mem_unitInterval
  intro S _
  apply mul_mem_unitInterval
  · apply product_mem_unitInterval
    intro large _
    apply product_mem_unitInterval
    intro group _
    apply one_sub_mem_unitInterval
    unfold groupedPrimeSupportWindow
    apply mul_mem_unitInterval (mul_mem_unitInterval
      (mul_mem_unitInterval (groupedLowerCut_mem_unitInterval _ _ _) (product_mem_unitInterval _ _ ?_))
      (product_mem_unitInterval _ _ ?_)) (product_mem_unitInterval _ _ ?_)
    · exact fun _ _ => groupedLowerCut_mem_unitInterval _ _ _
    · exact fun _ _ => groupedInterval_mem_Icc _ _ _ _
    · exact fun _ _ => groupedLowerCut_mem_unitInterval _ _ _
  · apply product_mem_unitInterval
    intro i _
    apply one_sub_mem_unitInterval
    unfold groupedSinglePrimeWindow
    exact mul_mem_unitInterval (mul_mem_unitInterval
      (mul_mem_unitInterval (groupedLowerCut_mem_unitInterval _ _ _) (groupedLowerCut_mem_unitInterval _ _ _))
      (groupedLowerCut_mem_unitInterval _ _ _))
      (product_mem_unitInterval _ _ fun _ _ => groupedLowerCut_mem_unitInterval _ _ _)

/-- Survival of the universal deletion window excludes every divisor in the padded interval. -/
theorem groupedSubsetAvoidance_block_notMem (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} (hP : groupedSubsetAvoidance p θ ≠ 0) (S : Finset (Fin k)) :
    roughBlockScale θ S ∉ Set.Icc (p.lower - p.gap / 8) (p.upper + p.gap / 8) := by
  intro h
  by_cases hS : S = ∅
  · subst S
    have hLower : 0 < p.lower - p.gap / 8 := by
      unfold GroupedLogParameters.lower
      linarith only [c.endpoint_bounds.1, p.gap_lt]
    have hZero := h.1
    rw [roughBlockScale, sum_empty] at hZero
    exact (not_le_of_gt hLower) hZero
  · apply hP
    unfold groupedSubsetAvoidance
    refine prod_eq_zero (mem_erase.mpr ⟨hS, mem_powerset.mpr (subset_univ _)⟩) ?_
    unfold groupedInterval
    rw [groupedLowerCut_eq_one p.gap_pos h.1,
      groupedLowerCut_eq_one p.gap_pos (by linarith only [h.2] : -p.upper - p.gap / 8 ≤ -roughBlockScale θ S)]
    norm_num

/-- Replacing one selected coordinate by another from the same group preserves the short side. -/
theorem groupedBlockSwap_short_iff (p : GroupedLogParameters c) {k : ℕ} {θ : Fin k → ℝ}
    {S : Finset (Fin k)} {i j : Fin k} (hP : groupedSubsetAvoidance p θ ≠ 0)
    (hi : i ∈ S) (hj : j ∉ S) (hWidth : |θ j - θ i| ≤ p.width) :
    roughBlockScale θ (insert j (S.erase i)) < p.lower - p.gap / 8 ↔
      roughBlockScale θ S < p.lower - p.gap / 8 := by
  let T := insert j (S.erase i)
  have hDiff : roughBlockScale θ T - roughBlockScale θ S = θ j - θ i := by
    unfold roughBlockScale
    have hErase : j ∉ S.erase i := fun h => hj (mem_of_mem_erase h)
    rw [show T = insert j (S.erase i) by rfl, sum_insert hErase]
    linarith only [sum_erase_add _ θ hi]
  have hS := groupedSubsetAvoidance_block_notMem p hP S
  have hT := groupedSubsetAvoidance_block_notMem p hP T
  have hWidth' : p.width = p.upper - p.lower := rfl
  obtain ⟨hLower, hUpper⟩ := abs_le.mp hWidth
  change roughBlockScale θ T < _ ↔ _
  constructor
  · intro hShort
    by_contra! hNotShort
    apply hS
    exact ⟨hNotShort, by linarith only [hShort, hDiff, hLower, hWidth', p.gap_pos]⟩
  · intro hShort
    by_contra! hNotShort
    apply hT
    exact ⟨hNotShort, by linarith only [hShort, hDiff, hUpper, hWidth', p.gap_pos]⟩

/-- The large-prime window removes a block whose sum lies in its platform. -/
theorem groupedPrimeAvoidance_largeBlock_above (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {S : Finset (Fin k)} (hP : groupedPrimeAvoidance p θ ≠ 0) (hS : S.Nonempty)
    (hLarge : ∀ i ∈ S, c.endpoint ≤ θ i)
    (hEffective : p.primeLower - p.gap / 8 ≤ roughBlockScale θ S) :
    p.upper + p.gap / 8 < roughBlockScale θ S := by
  by_contra! hSum
  let group : Fin k → ℕ := fun _ => 0
  let coordGap : ℝ := p.gap / (k + 1 : ℝ)
  have hCoord : 0 < coordGap := div_pos p.gap_pos (by positivity)
  have hGroup : group ∈ groupedSmallAssignments (S \ S) := by
    simp [groupedSmallAssignments, group]
  have hLargeProd : (∏ i ∈ S, groupedLowerCut coordGap c.endpoint (θ i)) = 1 :=
    prod_eq_one fun i hi => groupedLowerCut_eq_one hCoord (by linarith only [hLarge i hi, hCoord])
  have hMult : (∏ B ∈ groupedPossibleMultipliers p (∅ : Finset (Fin k)) group,
      groupedLowerCut p.gap p.primeLower (roughBlockScale θ S - roughBlockScale θ B / 2)) = 1 := by
    refine prod_eq_one fun B hB => ?_
    have hEmpty : B = ∅ := Finset.subset_empty.mp (mem_powerset.mp (mem_filter.mp hB).1)
    subst B
    exact groupedLowerCut_eq_one p.gap_pos (by simpa [roughBlockScale] using hEffective)
  have hWindow : groupedPrimeSupportWindow p θ S S group = 1 := by
    unfold groupedPrimeSupportWindow
    dsimp only
    rw [Finset.sdiff_self, prod_empty, hLargeProd, hMult, groupedLowerCut_eq_one p.gap_pos
      (by linarith only [hSum] : -p.upper - p.gap / 8 ≤ -roughBlockScale θ S)]
    norm_num
  apply hP
  unfold groupedPrimeAvoidance
  refine prod_eq_zero (mem_erase.mpr ⟨hS.ne_empty, mem_powerset.mpr (subset_univ _)⟩) ?_
  have hProd : (∏ large ∈ S.powerset, ∏ g ∈ groupedSmallAssignments (S \ large),
      (1 - groupedPrimeSupportWindow p θ S large g)) = 0 :=
    prod_eq_zero (mem_powerset.mpr (Subset.rfl)) (prod_eq_zero hGroup (by rw [hWindow, sub_self]))
  rw [hProd, zero_mul]

/-- The independent window with one small prime applies below the grouped intervals. -/
theorem groupedPrimeAvoidance_singleBlock_above (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {S : Finset (Fin k)} {i : Fin k}
    (hP : groupedPrimeAvoidance p θ ≠ 0) (hi : i ∈ S) (hSmall : θ i ≤ c.endpoint)
    (hLarge : ∀ j ∈ S.erase i, c.endpoint ≤ θ j)
    (hEffective : p.primeLower - p.gap / 8 ≤ roughBlockScale θ S - θ i / 2) :
    p.upper + p.gap / 8 < roughBlockScale θ S := by
  by_contra! hSum
  have hLargeProd : (∏ j ∈ S.erase i, groupedLowerCut p.gap c.endpoint (θ j)) = 1 :=
    prod_eq_one fun j hj => groupedLowerCut_eq_one p.gap_pos (by linarith only [hLarge j hj, p.gap_pos])
  have hWindow : groupedSinglePrimeWindow p θ S i = 1 := by
    unfold groupedSinglePrimeWindow
    dsimp only
    rw [hLargeProd, groupedLowerCut_eq_one p.gap_pos hEffective, groupedLowerCut_eq_one p.gap_pos
      (by linarith only [hSum] : -p.upper - p.gap / 8 ≤ -roughBlockScale θ S),
      groupedLowerCut_eq_one p.gap_pos (by linarith only [hSmall, p.gap_pos] :
        -c.endpoint - p.gap / 8 ≤ -θ i)]
    norm_num
  apply hP
  unfold groupedPrimeAvoidance
  have hS : S.Nonempty := ⟨i, hi⟩
  refine prod_eq_zero (mem_erase.mpr ⟨hS.ne_empty, mem_powerset.mpr (subset_univ _)⟩) ?_
  have hProd : (∏ j ∈ S, (1 - groupedSinglePrimeWindow p θ S j)) = 0 :=
    prod_eq_zero hi (by rw [hWindow, sub_self])
  rw [hProd, mul_zero]

/-- A residual prime in a low A-family complementary mark must exceed b-c in exponent. -/
theorem groupedComplementaryMark_residualPrime_lower (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {G : Finset (Fin k)} {i : Fin k} (hP : groupedPrimeAvoidance p θ ≠ 0)
    (hi : i ∉ G) (hLarge : ∀ j ∈ G, c.endpoint ≤ θ j)
    (hGroup : p.primeLower - p.trim ≤ roughBlockScale θ G)
    (hGroupUpper : roughBlockScale θ G ≤ p.primeLower) (hx : 2 * p.trim < θ i) :
    p.upper - p.primeLower < θ i := by
  let S := insert i G
  have hS : i ∈ S := mem_insert_self _ _
  have hScale : roughBlockScale θ S = θ i + roughBlockScale θ G := by
    unfold roughBlockScale
    exact sum_insert hi
  have hHalf : p.primeLower - p.gap / 8 ≤ roughBlockScale θ S - θ i / 2 := by
    linarith only [hScale, hGroup, hx, p.gap_pos]
  have hTrim : 0 < p.trim := by
    unfold GroupedLogParameters.trim
    linarith only [p.width_bounds.1]
  have hAbove : p.upper + p.gap / 8 < roughBlockScale θ S := by
    by_cases h : c.endpoint ≤ θ i
    · refine groupedPrimeAvoidance_largeBlock_above p hP ⟨i, hS⟩ ?_ ?_
      · intro j hj
        rcases mem_insert.mp hj with rfl | hj
        · exact h
        · exact hLarge j hj
      · linarith only [hHalf, hx, hTrim]
    · refine groupedPrimeAvoidance_singleBlock_above p hP hS (le_of_not_ge h) ?_ hHalf
      intro j hj
      apply hLarge j
      have hErase : S.erase i = G := Finset.erase_insert hi
      simpa only [hErase] using hj
  linarith only [hAbove, hScale, hGroupUpper, p.gap_pos]

/-- A surviving cofactor prime obeys both exclusions used by the residual Buchstab table. -/
theorem groupedResidualPrime_mem_allowed (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {R : Finset (Fin k)} {i : Fin k} {least lo hi : ℝ}
    (hSubset : groupedSubsetAvoidance p θ ≠ 0) (hPrime : groupedPrimeAvoidance p θ ≠ 0)
    (hiR : i ∈ R) (hTotal : roughBlockScale θ R ∈ Set.Icc lo hi)
    (hiRange : θ i ∈ Set.Icc least hi) :
    θ i ∈ Set.Icc least hi \ (Set.Icc p.primeLower p.upper ∪ Set.Icc (hi - p.upper) (lo - p.lower)) := by
  refine ⟨hiRange, ?_⟩
  rintro (hDirect | hComplement)
  · have hLarge : c.endpoint ≤ θ i := by
      have hLower := hDirect.1
      unfold GroupedLogParameters.primeLower at hLower
      linarith only [hLower, c.endpoint_bounds.2]
    have hAbove := groupedPrimeAvoidance_largeBlock_above p hPrime (singleton_nonempty i)
      (fun j hj => by simpa only [mem_singleton.mp hj] using hLarge)
      (by simpa only [roughBlockScale, sum_singleton] using
        (show p.primeLower - p.gap / 8 ≤ θ i by linarith only [hDirect.1, p.gap_pos]))
    rw [roughBlockScale, sum_singleton] at hAbove
    linarith only [hAbove, hDirect.2, p.gap_pos]
  · apply groupedSubsetAvoidance_block_notMem p hSubset (R.erase i)
    have hScale : roughBlockScale θ (R.erase i) = roughBlockScale θ R - θ i := by
      unfold roughBlockScale
      linarith only [sum_erase_add _ θ hiR]
    rw [hScale]
    exact ⟨by linarith only [hComplement.2, hTotal.1, p.gap_pos],
      by linarith only [hComplement.1, hTotal.2, p.gap_pos]⟩
/-- On a nonzero grouped prime-support window, the subset meets the upper sampling bound and each feasible multiplier meets the adjusted lower bound. -/
theorem groupedPrimeSupportWindow_scale (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {S large : Finset (Fin k)} {group : Fin k → ℕ}
    (h : groupedPrimeSupportWindow p θ S large group ≠ 0) :
    roughBlockScale θ S < 1 / 2 - p.sampling.delta - 2 * p.sampling.sigma ∧
      ∀ B ∈ groupedPossibleMultipliers p (S \ large) group,
        1 / 4 + p.sampling.delta / 2 + 2 * p.sampling.sigma <
          roughBlockScale θ S - roughBlockScale θ B / 2 := by
  unfold groupedPrimeSupportWindow at h
  obtain ⟨h, hsmall⟩ := mul_ne_zero_iff.mp h
  have hupper := groupedLowerCut_lt_of_ne_zero p.gap_pos
    (mul_ne_zero_iff.mp (mul_ne_zero_iff.mp h).1).1
  have hwindow := p.windows_inside_boxes
  refine ⟨by linarith only [hwindow.2.2, hupper], fun B hB => ?_⟩
  have hB' : groupedLowerCut p.gap p.primeLower (roughBlockScale θ S - roughBlockScale θ B / 2) ≠ 0 :=
    fun hz => hsmall (Finset.prod_eq_zero hB hz)
  exact hwindow.2.1.trans (groupedLowerCut_lt_of_ne_zero p.gap_pos hB')
/-- The convolution-logarithm partition multiplier evaluated with the grouped block window. -/
def groupedPartitionMultiplier (p : GroupedLogParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  roughPartitionMultiplier θ (groupedBlockWindow p)
/-- Every divisor of a product of labelled primes is the product over a subset of the same labels, allowing repeated primes. -/
private theorem labelledPrimeProduct_dvd (k : ℕ) (a : Fin k → ℕ) (S : Finset (Fin k))
    (hprime : ∀ i ∈ S, (a i).Prime) (r : ℕ) (hr : r ∣ ∏ i ∈ S, a i) :
    ∃ B ⊆ S, r = ∏ i ∈ B, a i := by
  classical
  induction S using Finset.induction_on generalizing r with
  | empty =>
    exact ⟨∅, fun _ h => h, (Nat.dvd_one.mp (by simpa using hr)).trans (Finset.prod_empty).symm⟩
  | @insert i S hi ih =>
    have hp := hprime i (Finset.mem_insert_self _ _)
    have hp' : ∀ j ∈ S, (a j).Prime := fun j hj => hprime j (Finset.mem_insert_of_mem hj)
    rw [Finset.prod_insert hi] at hr
    by_cases hdiv : a i ∣ r
    · obtain ⟨r', rfl⟩ := hdiv
      obtain ⟨B, hB, heq⟩ := ih hp' r' (Nat.dvd_of_mul_dvd_mul_left hp.pos hr)
      have hiB : i ∉ B := fun h => hi (hB h)
      exact ⟨insert i B, Finset.insert_subset_insert i hB, by rw [Finset.prod_insert hiB, heq]⟩
    · have hco := (hp.coprime_iff_not_dvd.mpr hdiv).symm
      obtain ⟨B, hB, heq⟩ := ih hp' r (hco.dvd_of_dvd_mul_left hr)
      exact ⟨B, hB.trans (Finset.subset_insert _ _), heq⟩

set_option maxHeartbeats 430000 in
/-- On a nonzero grouped prime-support window with nonnegative coordinates, each subset below the sampling deficit plus slack is a feasible multiplier. -/ private theorem groupedPrimeSupportWindow_smallSubset (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {S large B : Finset (Fin k)} {group : Fin k → ℕ}
    (hθ : ∀ i ∈ S, 0 ≤ θ i) (hB : B ⊆ S)
    (hWindow : groupedPrimeSupportWindow p θ S large group ≠ 0)
    (hSmall : roughBlockScale θ B < p.sampling.delta + p.sampling.sigma) :
    B ∈ groupedPossibleMultipliers p (S \ large) group := by
  classical
  let e := p.gap / (k + 1 : ℝ)
  have hK : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have he : 0 < e := div_pos p.gap_pos hK
  have he' : e ≤ p.gap := div_le_self p.gap_pos.le (le_add_of_nonneg_left (Nat.cast_nonneg _))
  have hGap : p.sampling.delta + p.sampling.sigma < c.endpoint - p.gap / 4 := by
    dsimp [GroupedLogParameters.sampling]
    linarith [p.gap_pos]
  unfold groupedPrimeSupportWindow at hWindow
  obtain ⟨h, _⟩ := mul_ne_zero_iff.mp hWindow
  obtain ⟨h, hGroup⟩ := mul_ne_zero_iff.mp h
  have hLarge := (mul_ne_zero_iff.mp h).2
  have hSmallLabels : B ⊆ S \ large := by
    intro i hi
    refine Finset.mem_sdiff.mpr ⟨hB hi, ?_⟩
    intro hiL
    have hLi : groupedLowerCut e c.endpoint (θ i) ≠ 0 :=
      fun hz => hLarge (Finset.prod_eq_zero hiL hz)
    have hLow := groupedLowerCut_lt_of_ne_zero he hLi
    have hOne : θ i ≤ roughBlockScale θ B := Finset.single_le_sum (fun j hj => hθ j (hB hj)) hi
    linarith only [hSmall, hGap, he', hLow, hOne]
  have hEach (i : Fin k) (hi : i ∈ B) : (group i : ℝ) * p.width - e / 4 ≤ θ i := by
    have hGi : groupedInterval e ((group i : ℝ) * p.width)
        (min (((group i : ℝ) + 1) * p.width) c.endpoint) (θ i) ≠ 0 :=
      fun hz => hGroup (Finset.prod_eq_zero (hSmallLabels hi) hz)
    exact (groupedLowerCut_lt_of_ne_zero he ((mul_ne_zero_iff.mp hGi).1)).le
  have hCardN : B.card ≤ k := by
    simpa using Finset.card_le_card (Finset.subset_univ B)
  have hCard : (B.card : ℝ) ≤ (k : ℝ) + 1 := by
    have hh : (B.card : ℝ) ≤ (k : ℝ) := Nat.cast_le.mpr hCardN
    linarith
  have hPrice : (B.card : ℝ) * (e / 4) ≤ p.gap / 4 := by
    calc
      _ ≤ ((k : ℝ) + 1) * (e / 4) := mul_le_mul_of_nonneg_right hCard (by positivity)
      _ = _ := by dsimp [e]; field_simp [hK.ne']
  have hSum : (∑ i ∈ B, ((group i : ℝ) * p.width - e / 4)) ≤ roughBlockScale θ B :=
    Finset.sum_le_sum hEach
  have ht : p.width * (∑ i ∈ B, (group i : ℝ)) - (B.card : ℝ) * (e / 4) ≤ roughBlockScale θ B := by
    simpa only [Finset.sum_sub_distrib, ← Finset.sum_mul, Finset.sum_const, nsmul_eq_mul,
      mul_comm p.width] using hSum
  exact Finset.mem_filter.mpr
    ⟨Finset.mem_powerset.mpr hSmallLabels, by linarith only [hPrice, ht, hSmall, hGap]⟩

/-- A small divisor is represented by one of the multiplier subsets tested in (DLV-E40). -/
theorem groupedPrimeSupportWindow_divisor (p : GroupedLogParameters c) (x : Scale) {k : ℕ}
    (a : Fin k → ℕ) {S large : Finset (Fin k)} {group : Fin k → ℕ}
    (hprime : ∀ i ∈ S, (a i).Prime)
    (hWindow : groupedPrimeSupportWindow p (fun i => roughAtomScale x (a i)) S large group ≠ 0)
    {r : ℕ} (hr : 0 < r) (hdiv : r ∣ ∏ i ∈ S, a i)
    (hSmall : (r : ℝ) < x.X ^ (p.sampling.delta + p.sampling.sigma)) :
    ∃ B ∈ groupedPossibleMultipliers p (S \ large) group, r = ∏ i ∈ B, a i := by
  obtain ⟨B, hB, hrB⟩ := labelledPrimeProduct_dvd k a S hprime r hdiv
  let θ (i : Fin k) := roughAtomScale x (a i)
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hlog := Real.log_pos hX₁
  have hθ (i : Fin k) (hi : i ∈ S) : 0 ≤ θ i :=
    div_nonneg (Real.log_natCast_nonneg _) hlog.le
  have hθB : roughBlockScale θ B = roughAtomScale x (r : ℝ) := by
    unfold roughBlockScale
    simp only [θ, roughAtomScale, ← Finset.sum_div]
    rw [← Real.log_prod (fun i hi => Nat.cast_ne_zero.mpr (hprime i (hB hi)).ne_zero),
      ← Nat.cast_prod, ← hrB]
  have hLt := Real.log_lt_log (Nat.cast_pos.mpr hr) hSmall
  rw [Real.log_rpow hX] at hLt
  have hSmallB : roughBlockScale θ B < p.sampling.delta + p.sampling.sigma := by
    rw [hθB]
    exact (div_lt_iff₀ hlog).mpr (by simpa only [mul_comm] using hLt)
  exact ⟨B, groupedPrimeSupportWindow_smallSubset p hθ hB hWindow hSmallB, hrB⟩
/-- The grouped partition multiplier is integer-valued wherever the subset avoidance weight is nonzero. -/
theorem groupedPartitionMultiplier_integer (p : GroupedLogParameters c) {k : ℕ}
    {θ : Fin k → ℝ} (hP : groupedSubsetAvoidance p θ ≠ 0) :
    ∃ z : ℤ, groupedPartitionMultiplier p θ = z := by
  classical
  apply roughPartitionMultiplier_integer_of_indicator θ (groupedBlockWindow p) (p.lower - p.gap / 8)
  intro S _
  have hw : 0 < p.width := by linarith [p.width_bounds.1]
  split_ifs with h
  · apply Real.smoothTransition.one_of_one_le
    apply (le_div_iff₀ (by positivity : 0 < p.width / 3)).mpr
    linarith [p.gap_pos]
  · have hlong : p.upper + p.gap / 8 < roughBlockScale θ S := by
      by_contra! hb
      exact groupedSubsetAvoidance_block_notMem p hP S ⟨le_of_not_gt h, hb⟩
    apply Real.smoothTransition.zero_of_nonpos
    apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
    have hWidth : p.width = p.upper - p.lower := rfl
    linarith only [hWidth, hlong, hw, p.gap_pos]
/-- The positive, negative, and marked compensation pieces of the grouped logarithmic comparison. -/
inductive GroupedLogPiece
  | positive
  | negative
  | compensation
  deriving DecidableEq

/-- Mark weights depend on the marked coordinates, with the remaining coordinates providing
the explicitly rough, long cofactor. The marked-divisor construction supplies this data. -/
structure GroupedLogMarking {c : GroupedLogCase} (p : GroupedLogParameters c) where
  roughExponent : ℝ
  roughExponent_gt : 2 * p.trim < roughExponent
  roughExponent_lt : roughExponent < p.width
  weight : ∀ {k : ℕ}, Finset (Fin k) → (Fin k → ℝ) → ℝ
  weight_nonneg : ∀ {k : ℕ} (I : Finset (Fin k)) (θ : Fin k → ℝ), 0 ≤ weight I θ
  weight_smooth : ∀ {k : ℕ} (I : Finset (Fin k)), ContDiff ℝ ∞ (weight I)
  weight_eq_of_eqOn : ∀ {k : ℕ} (I : Finset (Fin k)) {θ θ' : Fin k → ℝ},
    Set.EqOn θ θ' ↑I → weight I θ = weight I θ'
  weight_reindex : ∀ {k : ℕ} (e : Equiv.Perm (Fin k)) (I : Finset (Fin k)) (θ : Fin k → ℝ),
    weight (I.map e.toEmbedding) (θ ∘ e.symm) = weight I θ
/-- The compensation piece uses all nonempty proper mark sets. The two signed pieces use the empty mark set. -/
def groupedMarkSets (k : ℕ) : GroupedLogPiece → Finset (Finset (Fin k))
  | .compensation => ((Finset.univ : Finset (Fin k)).powerset.erase ∅).erase Finset.univ
  | _ => {∅}
/-- The prime cutoff at one coordinate, using the marking exponent on the unmarked compensation cofactor and the ordinary exponent elsewhere. -/
def groupedPrimeCutoff (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    {k : ℕ} (piece : GroupedLogPiece) (I : Finset (Fin k)) (i : Fin k) : ℝ :=
  x.X ^ (if piece = .compensation ∧ i ∉ I then m.roughExponent else p.roughExponent)
/-- Every coordinate cutoff in the grouped comparison is strictly larger than one. -/
theorem groupedPrimeCutoff_one_lt (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    {k : ℕ} (piece : GroupedLogPiece) (I : Finset (Fin k)) (i : Fin k) :
    1 < groupedPrimeCutoff x m piece I i := by
  apply Real.one_lt_rpow (by linarith [x.two_le])
  split_ifs
  · have h := m.roughExponent_gt
    unfold GroupedLogParameters.trim at h
    linarith [p.width_bounds.1]
  · exact p.roughExponent_pos
/-- A smooth prime window increasing from zero at the cutoff to one at twice the cutoff for positive cutoff. -/
def groupedPrimeWindow (cutoff t : ℝ) : ℝ :=
  Real.smoothTransition (t / cutoff - 1)
/-- The weight of a prime power uses the smooth prime window for exponent one and a sharp cutoff for higher powers, with factor 1/j. -/
def groupedPrimePowerWeight (cutoff : ℝ) (a j : ℕ) : ℝ :=
  (if j = 1 then groupedPrimeWindow cutoff a else if cutoff < (a : ℝ) then 1 else 0) / (j : ℝ)
/-- The grouped weight of each prime power is nonnegative. -/
theorem groupedPrimePowerWeight_nonneg (cutoff : ℝ) (a j : ℕ) :
    0 ≤ groupedPrimePowerWeight cutoff a j := by
  unfold groupedPrimePowerWeight
  apply div_nonneg _ (Nat.cast_nonneg _)
  split_ifs <;> first | exact Real.smoothTransition.nonneg _ | norm_num
/-- The multiplier selecting the signed partition contribution or the marked compensation contribution for a given tuple. -/
def groupedTupleMultiplier {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    GroupedLogPiece → ℝ
  | .positive => RoughLogPart.positive.multiplier (groupedPartitionMultiplier p θ)
  | .negative => RoughLogPart.negative.multiplier (groupedPartitionMultiplier p θ)
  | .compensation =>
      if ∀ i ∈ I, j i = 1 then
        m.weight I θ * groupedLowerCut p.gap p.lower (roughBlockScale θ (Finset.univ \ I))
      else 0
/-- The damped logarithmic weight of an ordered tuple, including its avoidance factors, piece multiplier, and factorial normalization. -/
def groupedLogTupleWeight (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    {k : ℕ} (piece : GroupedLogPiece) (I : Finset (Fin k)) (j : Fin k → ℕ)
    (t : Fin k → ℝ) : ℝ :=
  let n := ∏ i, t i
  let θ := fun i => roughAtomScale x (t i)
  (Real.log n * x.damping n * roughProductWindow x n) *
    (groupedSubsetAvoidance p θ * (if ∀ i, j i = 1 then groupedPrimeAvoidance p θ else 1) *
      groupedTupleMultiplier m I j θ piece) / (k.factorial : ℝ)
/-- The grouped tuple weight is nonnegative when the coordinate product is at least one. -/
theorem groupedLogTupleWeight_nonneg (x : Scale) {p : GroupedLogParameters c}
    (m : GroupedLogMarking p) {k : ℕ} (piece : GroupedLogPiece) (I : Finset (Fin k))
    (j : Fin k → ℕ) (t : Fin k → ℝ) (hn : 1 ≤ ∏ i, t i) :
    0 ≤ groupedLogTupleWeight x m piece I j t := by
  unfold groupedLogTupleWeight
  dsimp only
  refine div_nonneg (mul_nonneg
    (mul_nonneg (mul_nonneg (Real.log_nonneg hn) (Real.exp_nonneg _)) (Real.smoothTransition.nonneg _))
    (mul_nonneg (mul_nonneg (groupedSubsetAvoidance_mem_unitInterval _ _).1 ?_) ?_)) (Nat.cast_nonneg _)
  · split_ifs
    · exact (groupedPrimeAvoidance_mem_unitInterval _ _).1
    · norm_num
  · cases piece
    · exact RoughLogPart.positive.multiplier_nonneg _
    · exact RoughLogPart.negative.multiplier_nonneg _
    · unfold groupedTupleMultiplier
      split_ifs
      · exact mul_nonneg (m.weight_nonneg _ _) (Real.smoothTransition.nonneg _)
      · exact le_rfl
/-- The bound of 100 on the total number of prime atoms counted with multiplicity. -/
def groupedMaxAtoms : ℕ := 100
/-- The coefficient at an integer obtained by summing over its labelled prime-power tuples, exponents, and admissible mark sets. -/
def groupedLogCoefficient (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    ∑ I ∈ groupedMarkSets k piece, ∑ a ∈ roughAtomTuples x j n,
      groupedLogTupleWeight x m piece I j (fun i => ((a i ^ j i : ℕ) : ℝ)) *
        ∏ i, groupedPrimePowerWeight (groupedPrimeCutoff x m piece I i) (a i) (j i)
/-- Each of the three grouped logarithmic coefficients is nonnegative. -/
theorem groupedLogCoefficient_nonneg (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) (n : ℕ) : 0 ≤ groupedLogCoefficient x m piece n := by
  unfold groupedLogCoefficient
  apply sum_nonneg
  intro k _
  apply sum_nonneg
  intro j _
  apply sum_nonneg
  intro I _
  apply sum_nonneg
  intro a ha
  have hp (i : Fin k) : (a i).Prime := by
    have hi := Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i
    exact (mem_filter.mp hi).2
  have hn : 1 ≤ ∏ i, (((a i ^ j i : ℕ) : ℝ)) := by
    apply Finset.one_le_prod₀
    intro i _
    rw [Nat.cast_pow]
    exact one_le_pow₀ (by exact_mod_cast (hp i).one_lt.le)
  exact mul_nonneg (groupedLogTupleWeight_nonneg x m piece I j _ hn)
    (prod_nonneg (fun _ _ => groupedPrimePowerWeight_nonneg _ _ _))
/-- Every coordinate of an admissible rough atom tuple is prime. -/
private theorem roughAtomTuples_prime {x : Scale} {k n : ℕ} {j a : Fin k → ℕ}
    (ha : a ∈ roughAtomTuples x j n) (i : Fin k) : (a i).Prime :=
  (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
/-- Every prime divisor of the represented integer occurs as a coordinate of its atom tuple. -/
theorem roughAtomTuples_primeDivisor {x : Scale} {k n q : ℕ} {j a : Fin k → ℕ}
    (ha : a ∈ roughAtomTuples x j n) (hq : q.Prime) (hd : q ∣ n) : ∃ i, a i = q := by
  rw [← (mem_filter.mp ha).2] at hd
  obtain ⟨i, _, hi⟩ := ((Nat.prime_iff.mp hq).dvd_finsetProd_iff (fun i => a i ^ j i)).mp hd
  exact ⟨i, ((Nat.prime_dvd_prime_iff_eq hq (roughAtomTuples_prime ha i)).mp
    (hq.dvd_of_dvd_pow hi)).symm⟩
/-- For fixed positive exponents, there are at most k to the k admissible prime-base tuples of length k for any integer. -/
theorem roughAtomTuples_card_le (x : Scale) {k n : ℕ} {j : Fin k → ℕ}
    (hExp : ∀ i, 0 < j i) : (roughAtomTuples x j n).card ≤ k ^ k := by
  classical
  by_cases h : (roughAtomTuples x j n).Nonempty
  · obtain ⟨a, ha⟩ := h
    let primes := (Finset.univ : Finset (Fin k)).image a
    have hn : primes.card ≤ k := by simpa [primes] using Finset.card_image_le (s := Finset.univ) (f := a)
    calc
      _ ≤ (Fintype.piFinset (fun _ : Fin k => primes)).card := by
        apply Finset.card_le_card
        intro b hb
        apply Fintype.mem_piFinset.mpr
        intro i
        have hDvd : b i ∣ n := (dvd_pow_self _ (hExp i).ne').trans
          (by rw [← (mem_filter.mp hb).2]; exact Finset.dvd_prod_of_mem _ (Finset.mem_univ i))
        obtain ⟨t, ht⟩ := roughAtomTuples_primeDivisor ha (roughAtomTuples_prime hb i) hDvd
        exact Finset.mem_image.mpr ⟨t, Finset.mem_univ _, ht⟩
      _ = primes.card ^ k := by simp
      _ ≤ _ := Nat.pow_le_pow_left hn _
  · simp [Finset.not_nonempty_iff_eq_empty.mp h]
/-- The sum of the absolute combinatorial coefficients of the partition multiplier on k labels. -/
def groupedPartitionBudget (k : ℕ) : ℝ :=
  ∑ π : Finpartition (Finset.univ : Finset (Fin k)), ((π.parts.card - 1).factorial : ℝ)
/-- The sum bounding the absolute partition coefficients is nonnegative. -/
theorem groupedPartitionBudget_nonneg (k : ℕ) : 0 ≤ groupedPartitionBudget k :=
  Finset.sum_nonneg (fun _ _ => Nat.cast_nonneg _)

/-- A block window in the unit interval gives the same partition bound for every exponent vector. -/
theorem roughPartitionMultiplier_abs_le_of_unitInterval {k : ℕ} (θ : Fin k → ℝ) {window : ℝ → ℝ}
    (hWindow : ∀ t, window t ∈ Set.Icc 0 1) :
    |roughPartitionMultiplier θ window| ≤ groupedPartitionBudget k := by
  unfold roughPartitionMultiplier groupedPartitionBudget
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun π _ => ?_)
  have h := product_mem_unitInterval π.parts (fun S => window (roughBlockScale θ S))
    (fun S _ => hWindow (roughBlockScale θ S))
  simpa only [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg (Nat.cast_nonneg (α := ℝ) _), abs_of_nonneg h.1]
    using mul_le_of_le_one_right (Nat.cast_nonneg (α := ℝ) (π.parts.card - 1).factorial) h.2
/-- The absolute grouped partition multiplier is bounded by the sum of the absolute partition coefficients. -/
private theorem groupedPartitionMultiplier_abs_le (p : GroupedLogParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    |groupedPartitionMultiplier p θ| ≤ groupedPartitionBudget k :=
  roughPartitionMultiplier_abs_le_of_unitInterval θ
    (fun _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
/-- For a positive or negative tuple of product n, its grouped logarithmic weight is at most log n times the partition budget. -/
private theorem groupedLogTupleWeight_le_log (x : Scale) {p : GroupedLogParameters c}
    (m : GroupedLogMarking p) {k n : ℕ} {piece : GroupedLogPiece} (hpiece : piece ≠ .compensation)
    (I : Finset (Fin k)) (j : Fin k → ℕ) (t : Fin k → ℝ) (hn : (∏ i, t i) = n) :
    groupedLogTupleWeight x m piece I j t ≤ Real.log n * groupedPartitionBudget k := by
  let θ (i : Fin k) := roughAtomScale x (t i)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hDamping : x.damping n * roughProductWindow x n ∈ Set.Icc (0 : ℝ) 1 :=
    mul_mem_unitInterval ⟨Real.exp_nonneg _, Real.exp_le_one_iff.mpr
      (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg _)) hX.le)⟩
      ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  have hAvoid : groupedSubsetAvoidance p θ * (if ∀ i, j i = 1 then groupedPrimeAvoidance p θ else 1)
      ∈ Set.Icc (0 : ℝ) 1 := by
    apply mul_mem_unitInterval (groupedSubsetAvoidance_mem_unitInterval _ _)
    split_ifs
    · exact groupedPrimeAvoidance_mem_unitInterval _ _
    · exact ⟨zero_le_one, le_rfl⟩
  have hMultiplier : 0 ≤ groupedTupleMultiplier m I j θ piece ∧
      groupedTupleMultiplier m I j θ piece ≤ groupedPartitionBudget k := by
    have hAbs := groupedPartitionMultiplier_abs_le p θ
    cases piece with
    | positive => exact ⟨le_max_right _ _, max_le ((le_abs_self _).trans hAbs) (groupedPartitionBudget_nonneg _)⟩
    | negative => exact ⟨le_max_right _ _, max_le ((neg_le_abs _).trans hAbs) (groupedPartitionBudget_nonneg _)⟩
    | compensation => exact (hpiece rfl).elim
  unfold groupedLogTupleWeight
  simp only [hn]
  change (Real.log n * x.damping n * roughProductWindow x n) *
    ((groupedSubsetAvoidance p θ * (if ∀ i, j i = 1 then groupedPrimeAvoidance p θ else 1)) *
      groupedTupleMultiplier m I j θ piece) / (k.factorial : ℝ) ≤ _
  rw [mul_assoc (Real.log n)]
  refine (div_le_self ?_ (by exact_mod_cast Nat.factorial_pos k)).trans ?_
  · exact mul_nonneg (mul_nonneg (Real.log_natCast_nonneg _) hDamping.1) (mul_nonneg hAvoid.1 hMultiplier.1)
  · have hA := mul_le_of_le_one_left hMultiplier.1 hAvoid.2
    have hD := mul_le_of_le_one_right (Real.log_natCast_nonneg (n := n)) hDamping.2
    exact mul_le_mul hD (hA.trans hMultiplier.2) (mul_nonneg hAvoid.1 hMultiplier.1) (Real.log_natCast_nonneg _)
/-- For positive exponents, the grouped weight of a prime power is at most one. -/
theorem groupedPrimePowerWeight_le_one (cutoff : ℝ) (a : ℕ) {j : ℕ} (hj : 0 < j) :
    groupedPrimePowerWeight cutoff a j ≤ 1 := by
  unfold groupedPrimePowerWeight
  apply (div_le_one (Nat.cast_pos.mpr hj)).mpr
  refine le_trans ?_ (Nat.one_le_cast.mpr hj)
  split_ifs
  · exact Real.smoothTransition.le_one _
  · exact le_rfl
  · exact zero_le_one

/-- Fixed atom counts give a uniform bound for both nonnegative parts of the comparison. -/
theorem groupedLogCoefficient_le_log :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
      (piece : GroupedLogPiece), piece ≠ .compensation → ∀ n : ℕ,
        groupedLogCoefficient x m piece n ≤ C * Real.log n := by
  let budget (k : ℕ) : ℝ := ((roughExponents k groupedMaxAtoms).card : ℝ) * ((k ^ k : ℕ) : ℝ) *
    groupedPartitionBudget k
  let sizes := Icc 1 groupedMaxAtoms
  refine ⟨1 + ∑ k ∈ sizes, budget k, ?_, ?_⟩
  · have h : 0 ≤ ∑ k ∈ sizes, budget k :=
      Finset.sum_nonneg fun k _ => mul_nonneg (by positivity) (groupedPartitionBudget_nonneg k)
    linarith
  intro x p m piece hPiece n
  have hMarks (k : ℕ) : groupedMarkSets k piece = {∅} := by
    cases piece <;> simp [groupedMarkSets] at hPiece ⊢
  have hLog := Real.log_natCast_nonneg n
  unfold groupedLogCoefficient
  simp only [hMarks, sum_singleton]
  calc
    _ ≤ ∑ k ∈ sizes, budget k * Real.log n := by
      apply Finset.sum_le_sum
      intro k _
      have hTerm (j : Fin k → ℕ) (hj : j ∈ roughExponents k groupedMaxAtoms) :
          (∑ a ∈ roughAtomTuples x j n,
            groupedLogTupleWeight x m piece ∅ j (fun i => ((a i ^ j i : ℕ) : ℝ)) *
              ∏ i, groupedPrimePowerWeight (groupedPrimeCutoff x m piece ∅ i) (a i) (j i)) ≤
          ((k ^ k : ℕ) : ℝ) * (Real.log n * groupedPartitionBudget k) := by
        have hExp (i : Fin k) : 0 < j i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp hj).1 i)).1
        have hB : 0 ≤ Real.log n * groupedPartitionBudget k := mul_nonneg hLog (groupedPartitionBudget_nonneg k)
        refine (Finset.sum_le_sum (g := fun _ => Real.log n * groupedPartitionBudget k) fun a ha => ?_).trans ?_
        · have hN : (∏ i, ((a i ^ j i : ℕ) : ℝ)) = (n : ℝ) := by exact_mod_cast (mem_filter.mp ha).2
          have hProd := product_mem_unitInterval Finset.univ
            (fun i => groupedPrimePowerWeight (groupedPrimeCutoff x m piece ∅ i) (a i) (j i)) (fun i _ =>
              ⟨groupedPrimePowerWeight_nonneg _ _ _, groupedPrimePowerWeight_le_one _ _ (hExp i)⟩)
          have hWeight := groupedLogTupleWeight_le_log x m hPiece ∅ j _ hN
          exact (mul_le_mul_of_nonneg_right hWeight hProd.1).trans (mul_le_of_le_one_right hB hProd.2)
        · rw [Finset.sum_const, nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (roughAtomTuples_card_le x hExp)) hB
      simpa only [Finset.sum_const, nsmul_eq_mul, budget, mul_assoc, mul_comm (Real.log n)] using
        (Finset.sum_le_sum hTerm)
    _ ≤ _ := by rw [← Finset.sum_mul]; exact mul_le_mul_of_nonneg_right (by linarith) hLog

/-- The positive comparison can use only primes above its roughness threshold. -/
theorem groupedPositive_primeDivisor_gt (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    {n q : ℕ} (hCoeff : 0 < groupedLogCoefficient x m .positive n) (hq : q.Prime) (hd : q ∣ n) :
    x.X ^ p.roughExponent < (q : ℝ) := by
  by_contra! hSmall
  apply hCoeff.ne'
  unfold groupedLogCoefficient
  refine Finset.sum_eq_zero (fun k _ => Finset.sum_eq_zero (fun j _ =>
    Finset.sum_eq_zero fun I _ => Finset.sum_eq_zero fun a ha => ?_))
  obtain ⟨i, hi⟩ := roughAtomTuples_primeDivisor ha hq hd
  have hWeight : groupedPrimePowerWeight (groupedPrimeCutoff x m .positive I i) (a i) (j i) = 0 := by
    have hc : 0 < x.X ^ p.roughExponent := Real.rpow_pos_of_pos (by linarith [x.two_le]) _
    have hCut : (q : ℝ) / x.X ^ p.roughExponent ≤ 1 := (div_le_one hc).mpr hSmall
    simp [groupedPrimePowerWeight, groupedPrimeCutoff, hi, hSmall.not_gt, groupedPrimeWindow,
      Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hCut)]
  rw [Finset.prod_eq_zero (Finset.mem_univ i) hWeight, mul_zero]
/-- The finite Fourier sum on the circle with the chosen grouped comparison coefficients. -/
def groupedLogSum (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (groupedLogCoefficient x m piece n : ℂ) * frequency n α
/-- The finite Fourier sum of any grouped comparison piece is continuous on the circle. -/
theorem continuous_groupedLogSum (x : Scale) {p : GroupedLogParameters c} (m : GroupedLogMarking p)
    (piece : GroupedLogPiece) : Continuous (groupedLogSum x m piece) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier (n : ℤ)).continuous)

end LeanGoldbach
