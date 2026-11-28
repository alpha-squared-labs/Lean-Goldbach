/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootModeWeights
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! The finite closed regions and marked prefixes used in the cube-root certificate. -/

noncomputable section

open Finset Set
open scoped ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase}

/-- The labelled nonempty subsets on which to record the short or long condition. -/
def cubeRootNonemptyBlocks (k : ℕ) : Finset (Finset (Fin k)) :=
  (Finset.univ : Finset (Fin k)).powerset.erase ∅
/-- The candidate blocks are exactly the nonempty subsets of the coordinate labels. -/
theorem mem_cubeRootNonemptyBlocks {k : ℕ} {S : Finset (Fin k)} :
    S ∈ cubeRootNonemptyBlocks k ↔ S.Nonempty := by
  rw [cubeRootNonemptyBlocks]
  simp [Finset.nonempty_iff_ne_empty]
/-- All patterns assigning short status to some family of nonempty coordinate blocks. -/
def cubeRootBlockPatterns (k : ℕ) : Finset (Finset (Finset (Fin k))) :=
  (cubeRootNonemptyBlocks k).powerset

/-- The closed simplex region associated with a prescribed list of short blocks. -/
def cubeRootClosedRegion (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k))) :
    Set (Fin k → ℝ) :=
  {θ | (∀ i, θ i ∈ Set.Icc p.width p.lower) ∧ Monotone θ ∧ (∑ i, θ i) = 1 ∧
    ∀ S ∈ cubeRootNonemptyBlocks k,
      if S ∈ short then roughBlockScale θ S ≤ p.lower else p.upper ≤ roughBlockScale θ S}
/-- An intersection of closed predicate loci is closed. -/
private theorem isClosed_forall {ι : Sort*} {E : Type*} [TopologicalSpace E] {P : ι → E → Prop}
    (h : ∀ i, IsClosed {x | P i x}) : IsClosed {x | ∀ i, P i x} := by
  rw [show {x | ∀ i, P i x} = ⋂ i, {x | P i x} by ext x; simp]
  exact isClosed_iInter h
/-- The region cut out by the weak block inequalities of a pattern is closed. -/
theorem isClosed_cubeRootClosedRegion (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k))) :
    IsClosed (cubeRootClosedRegion p short) := by
  have hSum (S : Finset (Fin k)) : Continuous (fun θ : Fin k → ℝ => roughBlockScale θ S) :=
    continuous_finsetSum S (fun i _ => continuous_apply i)
  unfold cubeRootClosedRegion
  simp only [Set.ofPred_and]
  refine (isClosed_forall fun i => isClosed_Icc.preimage (continuous_apply i)).inter ?_
  have hOrder : IsClosed {θ : Fin k → ℝ | Monotone θ} := by
    change IsClosed {θ : Fin k → ℝ | ∀ i j : Fin k, i ≤ j → θ i ≤ θ j}
    exact isClosed_forall fun i => isClosed_forall fun j => isClosed_forall fun _ : i ≤ j =>
      isClosed_le (continuous_apply i) (continuous_apply j)
  refine hOrder.inter ((isClosed_eq (hSum Finset.univ) continuous_const).inter ?_)
  refine isClosed_forall fun S => isClosed_forall fun _ : S ∈ cubeRootNonemptyBlocks k => ?_
  split_ifs
  · exact isClosed_le (hSum S) continuous_const
  · exact isClosed_le continuous_const (hSum S)
/-- The normalized ordered block region is compact. -/
theorem isCompact_cubeRootClosedRegion (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k))) :
    IsCompact (cubeRootClosedRegion p short) := by
  refine (isCompact_Icc (a := fun _ : Fin k => p.width) (b := fun _ : Fin k => p.lower)).of_isClosed_subset
    (isClosed_cubeRootClosedRegion p short) ?_
  intro θ hθ
  exact ⟨fun i => (hθ.1 i).1, fun i => (hθ.1 i).2⟩
/-- Every eligible exponent tuple belongs to a closed region for some block pattern. -/
theorem cubeRootClosedRegion_cover (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (hCoords : ∀ i, θ i ∈ Set.Icc p.width p.lower) (hOrder : Monotone θ) (hSum : (∑ i, θ i) = 1)
    (hSides : ∀ S : Finset (Fin k), S.Nonempty →
      roughBlockScale θ S ≤ p.lower ∨ p.upper ≤ roughBlockScale θ S) :
    ∃ short ∈ cubeRootBlockPatterns k, θ ∈ cubeRootClosedRegion p short := by
  let short := (cubeRootNonemptyBlocks k).filter fun S => roughBlockScale θ S ≤ p.lower
  refine ⟨short, Finset.mem_powerset.mpr (Finset.filter_subset _ _), hCoords, hOrder, hSum, ?_⟩
  intro S hS
  split_ifs with h
  · exact (Finset.mem_filter.mp h).2
  · exact (hSides S (mem_cubeRootNonemptyBlocks.mp hS)).resolve_left (fun hs => h (mem_filter.mpr ⟨hS, hs⟩))

/-- The integer partition coefficient of a prescribed short-block pattern. -/
def cubeRootPatternMultiplier {k : ℕ} (short : Finset (Finset (Fin k))) : ℤ :=
  ∑ π : Finpartition (Finset.univ : Finset (Fin k)),
    (-1 : ℤ) ^ (π.parts.card - 1) * ((π.parts.card - 1).factorial : ℤ) *
      ∏ S ∈ π.parts, if S ∈ short then 1 else 0
/-- A window taking the prescribed short and long values gives the integer pattern multiplier. -/
theorem roughPartitionMultiplier_eq_cubeRootPattern {k : ℕ} (θ : Fin k → ℝ) (window : ℝ → ℝ)
    (short : Finset (Finset (Fin k)))
    (hWindow : ∀ S : Finset (Fin k), S.Nonempty →
      window (roughBlockScale θ S) = if S ∈ short then 1 else 0) :
    roughPartitionMultiplier θ window = (cubeRootPatternMultiplier short : ℝ) := by
  rw [roughPartitionMultiplier, cubeRootPatternMultiplier, Int.cast_sum]
  refine sum_congr rfl fun π _ => ?_
  push_cast
  congr 1
  refine prod_congr rfl fun S hS => ?_
  rw [hWindow S (π.nonempty_of_mem_parts hS)]

/-- Smooth selectors for the finite short-block patterns on the true tuple weights. -/
def cubeRootPatternWindow (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k)))
    (θ : Fin k → ℝ) : ℝ :=
  (∏ S ∈ short, cubeRootBlockWindow p (roughBlockScale θ S)) *
    ∏ S ∈ cubeRootNonemptyBlocks k \ short, (1 - cubeRootBlockWindow p (roughBlockScale θ S))
/-- The smooth window selecting a block pattern is nonnegative. -/
theorem cubeRootPatternWindow_nonneg (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k)))
    (θ : Fin k → ℝ) : 0 ≤ cubeRootPatternWindow p short θ :=
  mul_nonneg (prod_nonneg (fun _ _ => Real.smoothTransition.nonneg _))
    (prod_nonneg (fun _ _ => sub_nonneg.mpr (Real.smoothTransition.le_one _)))
/-- Summing the pattern windows over all short-block assignments gives one. -/
theorem cubeRootPatternWindow_sum_eq_one (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    (∑ short ∈ cubeRootBlockPatterns k, cubeRootPatternWindow p short θ) = 1 := by
  unfold cubeRootBlockPatterns cubeRootPatternWindow
  rw [← Finset.prod_add]
  simp

/-- The smooth selectors give an exact decomposition of either sign coefficient into patterns. -/
theorem cubeRootWindowCoefficient_pattern_sum (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (n : ℕ) :
    (∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
      ∑ short ∈ cubeRootBlockPatterns k,
        (cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) *
          ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)) *
        cubeRootPatternWindow p short (fun i => roughAtomScale x (a i ^ j i : ℕ))) =
      cubeRootPartCoefficient x p part n := by
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  refine sum_congr rfl (fun k _ => sum_congr rfl (fun j _ => sum_congr rfl (fun a _ => ?_)))
  rw [← Finset.mul_sum, cubeRootPatternWindow_sum_eq_one]
/-- A nonzero pattern window forces the block cutoff to equal the prescribed short-block indicator under the survival hypotheses. -/
theorem cubeRootBlockWindow_eq_of_patternWindow_ne_zero (p : CubeRootParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {short : Finset (Finset (Fin k))} (hSurvive : cubeRootDeletionProduct p θ ≠ 0)
    (hSelect : cubeRootPatternWindow p short θ ≠ 0) {S : Finset (Fin k)} (hS : S.Nonempty) :
    cubeRootBlockWindow p (roughBlockScale θ S) = if S ∈ short then 1 else 0 := by
  have hBit : cubeRootBlockWindow p (roughBlockScale θ S) = 0 ∨
      cubeRootBlockWindow p (roughBlockScale θ S) = 1 := by
    have hWidth : 0 < p.width := by linarith only [p.width_bounds.1]
    have hWidth' : p.width = p.upper - p.lower := rfl
    by_cases hLow : roughBlockScale θ S < p.lower - p.gap / 8
    · right
      unfold cubeRootBlockWindow
      exact Real.smoothTransition.one_of_one_le ((le_div_iff₀ (by positivity)).mpr
        (by linarith only [hLow, p.gap_pos, hWidth]))
    · left
      have hHigh : p.upper + p.gap / 8 < roughBlockScale θ S := lt_of_not_ge (fun h =>
        hSurvive (cubeRootDeletionProduct_eq_zero p θ S hS (le_of_not_gt hLow) h))
      unfold cubeRootBlockWindow
      exact Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
        (by linarith only [hHigh, hWidth, hWidth', p.gap_pos]) (by positivity))
  unfold cubeRootPatternWindow at hSelect
  by_cases hShort : S ∈ short
  · rw [ite_eq_left hShort]
    exact hBit.resolve_left (fun h => (mul_ne_zero_iff.mp hSelect).1 (prod_eq_zero hShort h))
  · rw [ite_eq_right hShort]
    have hLong : S ∈ cubeRootNonemptyBlocks k \ short := mem_sdiff.mpr ⟨mem_cubeRootNonemptyBlocks.mpr hS, hShort⟩
    exact hBit.resolve_right (fun h => (mul_ne_zero_iff.mp hSelect).2
      (prod_eq_zero hLong (sub_eq_zero.mpr h.symm)))
/-- On a surviving tuple selected by a pattern window the multiplier equals its integer pattern value. -/
theorem roughPartitionMultiplier_eq_of_patternWindow_ne_zero (p : CubeRootParameters c) {k : ℕ}
    {θ : Fin k → ℝ} {short : Finset (Finset (Fin k))} (hSurvive : cubeRootDeletionProduct p θ ≠ 0)
    (hSelect : cubeRootPatternWindow p short θ ≠ 0) :
    roughPartitionMultiplier θ (cubeRootBlockWindow p) = (cubeRootPatternMultiplier short : ℝ) :=
  roughPartitionMultiplier_eq_cubeRootPattern _ _ _ (fun _ =>
    cubeRootBlockWindow_eq_of_patternWindow_ne_zero p hSurvive hSelect)

/-- Uniform closeness to the normalized exponents identifies the discrete sign on a closed region. -/
theorem cubeRootClosedRegion_cover_of_surviving (p : CubeRootParameters c) {k : ℕ}
    (absolute normalized : Fin k → ℝ) (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hCoords : ∀ i, normalized i ∈ Set.Icc p.width p.lower) (hOrder : Monotone normalized)
    (hSum : (∑ i, normalized i) = 1) :
    ∃ short ∈ cubeRootBlockPatterns k, normalized ∈ cubeRootClosedRegion p short ∧
      roughPartitionMultiplier absolute (cubeRootBlockWindow p) = (cubeRootPatternMultiplier short : ℝ) := by
  have hWidth : 0 < p.width := by linarith only [p.width_bounds.1]
  have hWidth' : p.width = p.upper - p.lower := rfl
  have hSide (S : Finset (Fin k)) (hS : S.Nonempty) :
      roughBlockScale absolute S < p.lower - p.gap / 8 ∨ p.upper + p.gap / 8 < roughBlockScale absolute S := by
    by_contra! h
    exact hSurvive (cubeRootDeletionProduct_eq_zero p absolute S hS h.1 h.2)
  obtain ⟨short, hs, hRegion⟩ := cubeRootClosedRegion_cover p normalized hCoords hOrder hSum (fun S hS => by
    obtain ⟨hLo, hHi⟩ := abs_le.mp (hClose S hS)
    rcases hSide S hS with h | h
    · exact Or.inl (by linarith only [h, hLo])
    · exact Or.inr (by linarith only [h, hHi]))
  refine ⟨short, hs, hRegion, roughPartitionMultiplier_eq_cubeRootPattern _ _ _ ?_⟩
  intro S hS
  have hTag := hRegion.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  obtain ⟨hLo, hHi⟩ := abs_le.mp (hClose S hS)
  unfold cubeRootBlockWindow
  split_ifs at hTag ⊢ with h
  · have hShort := (hSide S hS).resolve_right (by linarith only [hTag, hHi, hWidth, hWidth'])
    exact Real.smoothTransition.one_of_one_le ((le_div_iff₀ (by linarith only [hWidth])).mpr
      (by linarith only [hShort, hWidth, p.gap_pos]))
  · have hLong := (hSide S hS).resolve_left (by linarith only [hTag, hLo, hWidth, hWidth'])
    exact Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
      (by linarith only [hLong, hWidth, hWidth', p.gap_pos]) (by linarith only [hWidth]))

/-- Every nonempty region in the 31/200 certificate has between four and 28 atoms. -/
theorem cubeRootClosedRegion31_card (p : CubeRootParameters .saving31Over200) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (h : θ ∈ cubeRootClosedRegion p short) :
    4 ≤ k ∧ k ≤ 28 := by
  have hLower : (k : ℝ) * p.width ≤ 1 := by
    calc
      _ = ∑ _ : Fin k, p.width := by simp [nsmul_eq_mul]
      _ ≤ _ := (sum_le_sum (fun i _ => (h.1 i).1)).trans_eq h.2.2.1
  have hUpper : 1 ≤ (k : ℝ) * p.lower := by
    calc
      _ = ∑ i, θ i := h.2.2.1.symm
      _ ≤ ∑ _ : Fin k, p.lower := sum_le_sum (fun i _ => (h.1 i).2)
      _ = _ := by simp [nsmul_eq_mul]
  norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
    at hLower hUpper
  have h4 : (3 : ℝ) < k := by linarith only [hUpper]
  have h28 : (k : ℝ) < 29 := by linarith only [hLower]
  exact ⟨by exact_mod_cast h4, Nat.le_of_lt_succ (by exact_mod_cast h28)⟩
/-- Number of initial coordinates marked by the 69-percent prefix rule. -/
def cubeRootPrefixMarkCount (k : ℕ) : ℕ := 69 * k / 100
/-- The prefix marking length never exceeds the number of coordinates. -/
private theorem cubeRootPrefixMarkCount_le (k : ℕ) : cubeRootPrefixMarkCount k ≤ k := by
  unfold cubeRootPrefixMarkCount
  omega

/-- The smallest `floor(69 k/100)` labels in an ordered 31/200 region. -/
def cubeRootPrefixMarks (k : ℕ) : Finset (Fin k) :=
  (Finset.univ : Finset (Fin (cubeRootPrefixMarkCount k))).map (Fin.castLEEmb (cubeRootPrefixMarkCount_le k))
/-- The initial marked set has the prescribed prefix cardinality. -/
theorem card_cubeRootPrefixMarks (k : ℕ) : (cubeRootPrefixMarks k).card = cubeRootPrefixMarkCount k := by
  simp [cubeRootPrefixMarks]
/-- A coordinate is marked by the prefix rule precisely below the integer marking length. -/
theorem mem_cubeRootPrefixMarks {k : ℕ} {i : Fin k} : i ∈ cubeRootPrefixMarks k ↔ (i : ℕ) < cubeRootPrefixMarkCount k := by
  rw [cubeRootPrefixMarks]
  constructor
  · rintro hi
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hi
    exact j.isLt
  · intro hi
    exact Finset.mem_map.mpr ⟨⟨i, hi⟩, mem_univ _, Fin.ext rfl⟩
/-- In the specified arity range the rounded prefix length is strictly less than 69 percent of the arity. -/
private theorem cubeRootPrefixMarkCount_strict {k : ℕ} (hk : 0 < k) (hk' : k < 100) :
    100 * cubeRootPrefixMarkCount k < 69 * k := by
  have hLe : 100 * cubeRootPrefixMarkCount k ≤ 69 * k := by
    unfold cubeRootPrefixMarkCount
    omega
  by_contra! h
  have hEq := hLe.antisymm h
  have hDiv : 100 ∣ 69 * k := ⟨cubeRootPrefixMarkCount k, hEq.symm⟩
  have hK := (by decide : Nat.Coprime 100 69).dvd_of_dvd_mul_left hDiv
  exact (not_le_of_gt hk') (Nat.le_of_dvd hk hK)
/-- On a normalized ordered tuple the marked prefix has total exponent below 69/100. -/
theorem cubeRootPrefixMarks_scale_lt {k : ℕ} (hk : 0 < k) (hk' : k < 100) {θ : Fin k → ℝ}
    (hOrder : Monotone θ) (hSum : (∑ i, θ i) = 1) : roughBlockScale θ (cubeRootPrefixMarks k) < 69 / 100 := by
  let marks := cubeRootPrefixMarks k
  let residual := (Finset.univ : Finset (Fin k)) \ marks
  have hBalance : (residual.card : ℝ) * (∑ i ∈ marks, θ i) ≤ (marks.card : ℝ) * ∑ i ∈ residual, θ i := by
    calc
      _ = ∑ i ∈ marks, ∑ _ ∈ residual, θ i := by simp only [Finset.sum_const, nsmul_eq_mul, Finset.mul_sum]
      _ ≤ ∑ _ ∈ marks, ∑ j ∈ residual, θ j := by
        refine sum_le_sum fun i hi => sum_le_sum fun j hj => hOrder ?_
        have hi' := mem_cubeRootPrefixMarks.mp hi
        have hj' : cubeRootPrefixMarkCount k ≤ (j : ℕ) := le_of_not_gt
          (fun h => (mem_sdiff.mp hj).2 (mem_cubeRootPrefixMarks.mpr h))
        exact Fin.le_iff_val_le_val.mpr (hi'.le.trans hj')
      _ = _ := by simp [nsmul_eq_mul]
  have hTotal : (∑ i ∈ residual, θ i) + (∑ i ∈ marks, θ i) = 1 :=
    (Finset.sum_sdiff (Finset.subset_univ marks)).trans hSum
  have hCardNat : residual.card + marks.card = k := by
    simpa using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ marks)
  have hCard : (residual.card : ℝ) + (marks.card : ℝ) = k := by exact_mod_cast hCardNat
  have hScale : (k : ℝ) * (∑ i ∈ marks, θ i) ≤ marks.card := by
    linarith only [hBalance, congrArg (fun s => s * (∑ i ∈ marks, θ i)) hCard,
      congrArg (fun s => (marks.card : ℝ) * s) hTotal]
  have hStrict : (100 : ℝ) * (marks.card : ℝ) < 69 * (k : ℝ) := by
    have hNat : 100 * marks.card < 69 * k := by
      show 100 * (cubeRootPrefixMarks k).card < 69 * k
      rw [card_cubeRootPrefixMarks]
      exact cubeRootPrefixMarkCount_strict hk hk'
    exact_mod_cast hNat
  exact (mul_lt_mul_iff_of_pos_left (Nat.cast_pos.mpr hk)).mp
    (hScale.trans_lt (by linarith only [hStrict]))

/-- The marked prefix has sum below 1-A. Its complementary cofactor is on the long side even
on the boundary of the closed region. -/
theorem cubeRootClosedRegion31_prefixMark (p : CubeRootParameters .saving31Over200) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (h : θ ∈ cubeRootClosedRegion p short) :
    (cubeRootPrefixMarks k).Nonempty ∧ roughBlockScale θ (cubeRootPrefixMarks k) < 1 - p.lower ∧
    p.upper ≤ roughBlockScale θ ((Finset.univ : Finset (Fin k)) \ cubeRootPrefixMarks k) := by
  obtain ⟨h4, h28⟩ := cubeRootClosedRegion31_card p h
  have hMark : roughBlockScale θ (cubeRootPrefixMarks k) < 1 - p.lower := by
    simpa [CubeRootParameters.lower, CubeRootCase.endpoint, show (1 - 2 * (31 / 200 : ℝ)) = 69 / 100 by norm_num] using
      cubeRootPrefixMarks_scale_lt (by omega) (by omega) h.2.1 h.2.2.1
  have hMarks : (cubeRootPrefixMarks k).Nonempty := by
    rw [← Finset.card_pos, card_cubeRootPrefixMarks, cubeRootPrefixMarkCount]
    omega
  refine ⟨hMarks, hMark, ?_⟩
  let residual := (Finset.univ : Finset (Fin k)) \ cubeRootPrefixMarks k
  have hSum : roughBlockScale θ residual + roughBlockScale θ (cubeRootPrefixMarks k) = 1 :=
    (Finset.sum_sdiff (Finset.subset_univ (cubeRootPrefixMarks k))).trans h.2.2.1
  have hAbove : p.lower < roughBlockScale θ residual := by linarith only [hSum, hMark]
  have hResidual : residual.Nonempty := by
    by_contra! hEmpty
    rw [hEmpty, roughBlockScale, sum_empty] at hAbove
    have hLower : 0 ≤ p.lower := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
    exact (not_lt_of_ge hLower) hAbove
  have hSide := h.2.2.2 residual (mem_cubeRootNonemptyBlocks.mpr hResidual)
  split_ifs at hSide with hShort
  · exact False.elim ((not_le_of_gt hAbove) hSide)
  · exact hSide

/-- Projection onto the marked labels before taking a smooth neighborhood of the region. -/
def cubeRootPrefixProjection {k : ℕ} (θ : Fin k → ℝ) : Fin (cubeRootPrefixMarkCount k) → ℝ :=
  θ ∘ Fin.castLE (cubeRootPrefixMarkCount_le k)
/-- The sum of projected prefix coordinates equals the scale of the marked prefix block. -/
theorem cubeRootPrefixProjection_sum {k : ℕ} (θ : Fin k → ℝ) :
    (∑ i, cubeRootPrefixProjection θ i) = roughBlockScale θ (cubeRootPrefixMarks k) := by
  unfold roughBlockScale cubeRootPrefixMarks cubeRootPrefixProjection
  simp only [Finset.sum_map, Fin.castLEEmb_apply, Function.comp_apply]
/-- Constructs a smooth cutoff equal to one on all sufficiently small dilates of a compact set inside an open set. -/
private theorem exists_scaledTuplePlateau {k : ℕ} {K U : Set (Fin k → ℝ)}
    (hK : IsCompact K) (hU : IsOpen U) (hSub : K ⊆ U) :
    ∃ η > (0 : ℝ), ∃ weight : (Fin k → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ a ∈ K, ∀ s : ℝ, |s - 1| ≤ η → weight (s • a) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U) := by
  let scale (v : ℝ × (Fin k → ℝ)) : Fin k → ℝ := v.1 • v.2
  have hScale : Continuous scale := continuous_fst.smul continuous_snd
  have hOne : ({1} : Set ℝ) ×ˢ K ⊆ scale ⁻¹' U := by
    rintro ⟨s, a⟩ ⟨hs, ha⟩
    have hs' : s = 1 := hs
    simpa [scale, hs'] using hSub ha
  obtain ⟨V, W, hV, _, h₁, hW, hVW⟩ := generalized_tube_lemma isCompact_singleton hK (hU.preimage hScale) hOne
  obtain ⟨ε, hε, hBall⟩ := Metric.isOpen_iff.mp hV 1 (h₁ (Set.mem_singleton 1))
  let η := ε / 2
  have hη : 0 < η := half_pos hε
  let scaled := scale '' (Set.Icc (1 - η) (1 + η) ×ˢ K)
  have hCompact : IsCompact scaled := (isCompact_Icc.prod hK).image hScale
  have hInside : scaled ⊆ U := by
    rintro _ ⟨⟨s, a⟩, ⟨hs, ha⟩, rfl⟩
    apply hVW
    refine ⟨hBall (Metric.mem_ball.mpr ?_), hW ha⟩
    have hlo : 1 - η ≤ s := hs.1
    have hhi : s ≤ 1 + η := hs.2
    dsimp only [η] at hlo hhi
    rw [Real.dist_eq]
    exact (abs_le.mpr ⟨by linarith only [hlo], by linarith only [hhi]⟩).trans_lt (half_lt_self hε)
  obtain ⟨w, hSmooth, hRange, hSupport, hPlateau⟩ :=
    exists_contDiff_support_eq_eq_one_iff hU hCompact.isClosed hInside
  refine ⟨η, hη, w, hSmooth, fun a => hRange ⟨a, rfl⟩, ?_, ?_⟩
  · intro a ha s hs
    obtain ⟨hLo, hHi⟩ := abs_le.mp hs
    exact (hPlateau _).mp ⟨⟨s, a⟩, ⟨⟨by linarith only [hLo], by linarith only [hHi]⟩, ha⟩, rfl⟩
  · intro a ha
    have h : a ∈ Function.support w := ha
    rwa [hSupport] at h
/-- Constructs a smooth projected cutoff covering small dilates while keeping the projected sum below the complement threshold. -/
private theorem exists_cubeRootScaledProjectionPlateau (p : CubeRootParameters c) {k r : ℕ}
    {K : Set (Fin k → ℝ)} (hK : IsCompact K) {projection : (Fin k → ℝ) → Fin r → ℝ}
    (hProjection : Continuous projection) (hShort : ∀ θ ∈ K, (∑ i, projection θ i) < 1 - p.lower)
    {U : Set (Fin r → ℝ)} (hOpen : IsOpen U) (hInside : ∀ θ ∈ K, projection θ ∈ U) :
    ∃ η > (0 : ℝ), ∃ weight : (Fin r → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ K, ∀ s : ℝ, |s - 1| ≤ η → weight (s • projection θ) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) := by
  let shortSums : Set (Fin r → ℝ) := {a | (∑ i, a i) < 1 - p.lower}
  have hShortOpen : IsOpen shortSums :=
    isOpen_lt (continuous_finsetSum _ (fun i _ => continuous_apply i)) continuous_const
  have hSub : projection '' K ⊆ U ∩ shortSums := by
    rintro _ ⟨θ, hθ, rfl⟩
    exact ⟨hInside θ hθ, hShort θ hθ⟩
  obtain ⟨η, hη, w, hSmooth, hRange, hOne, hSupport⟩ :=
    exists_scaledTuplePlateau (hK.image hProjection) (hOpen.inter hShortOpen) hSub
  exact ⟨η, hη, w, hSmooth, hRange, fun θ hθ => hOne _ ⟨θ, hθ, rfl⟩, hSupport⟩

/-- A smooth plateau covers the marked prefix after a small change of logarithmic scale. -/
theorem exists_cubeRootScaledPrefixPlateau (p : CubeRootParameters .saving31Over200) {k : ℕ}
    (short : Finset (Finset (Fin k))) (U : Set (Fin (cubeRootPrefixMarkCount k) → ℝ)) (hOpen : IsOpen U)
    (hInside : ∀ θ ∈ cubeRootClosedRegion p short, cubeRootPrefixProjection θ ∈ U) :
    ∃ η > (0 : ℝ), ∃ weight : (Fin (cubeRootPrefixMarkCount k) → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p short, ∀ s : ℝ, |s - 1| ≤ η → weight (s • cubeRootPrefixProjection θ) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) := by
  have hProj : Continuous (cubeRootPrefixProjection (k := k)) :=
    continuous_pi fun i => continuous_apply (Fin.castLE (cubeRootPrefixMarkCount_le k) i)
  refine exists_cubeRootScaledProjectionPlateau p (isCompact_cubeRootClosedRegion p short) hProj ?_ hOpen hInside
  intro θ hθ
  rw [cubeRootPrefixProjection_sum]
  exact (cubeRootClosedRegion31_prefixMark p hθ).2.1

/-- A plateau can also be evaluated directly on the normalized marked projection. -/
theorem exists_cubeRootPrefixPlateau (p : CubeRootParameters .saving31Over200) {k : ℕ}
    (short : Finset (Finset (Fin k))) (U : Set (Fin (cubeRootPrefixMarkCount k) → ℝ)) (hOpen : IsOpen U)
    (hInside : ∀ θ ∈ cubeRootClosedRegion p short, cubeRootPrefixProjection θ ∈ U) :
    ∃ weight : (Fin (cubeRootPrefixMarkCount k) → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ cubeRootClosedRegion p short, weight (cubeRootPrefixProjection θ) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) := by
  obtain ⟨η, hη, w, hSmooth, hRange, hOne, hSupport⟩ := exists_cubeRootScaledPrefixPlateau p short U hOpen hInside
  exact ⟨w, hSmooth, hRange, fun θ hθ => by simpa using hOne θ hθ 1 (by simpa using hη.le), hSupport⟩

/-- Project onto a fixed set of marks in the order of their labels. -/
def cubeRootMarkProjection {k : ℕ} (I : Finset (Fin k)) (θ : Fin k → ℝ) : Fin I.card → ℝ :=
  θ ∘ I.orderEmbOfFin rfl
/-- The sum of the marked projection coordinates is exactly the marked block scale. -/
theorem cubeRootMarkProjection_sum {k : ℕ} (I : Finset (Fin k)) (θ : Fin k → ℝ) :
    (∑ i, cubeRootMarkProjection I θ i) = roughBlockScale θ I := by
  calc
    _ = ∑ i ∈ Finset.univ.map (I.orderEmbOfFin rfl).toEmbedding, θ i := by rw [Finset.sum_map]; rfl
    _ = _ := by rw [Finset.map_orderEmbOfFin_univ]; rfl

/-- The projected plateau for any fixed marked set with a long complementary product. -/
theorem exists_cubeRootScaledMarkPlateau (p : CubeRootParameters c) {k : ℕ} (I : Finset (Fin k))
    {K : Set (Fin k → ℝ)} (hK : IsCompact K) (hSum : ∀ θ ∈ K, (∑ i, θ i) = 1)
    (hLong : ∀ θ ∈ K, p.upper ≤ roughBlockScale θ (Finset.univ \ I))
    (U : Set (Fin I.card → ℝ)) (hOpen : IsOpen U) (hInside : ∀ θ ∈ K, cubeRootMarkProjection I θ ∈ U) :
    ∃ η > (0 : ℝ), ∃ weight : (Fin I.card → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 1) ∧
      (∀ θ ∈ K, ∀ s : ℝ, |s - 1| ≤ η → weight (s • cubeRootMarkProjection I θ) = 1) ∧
      (∀ a, weight a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) := by
  have hProj : Continuous (cubeRootMarkProjection I) := continuous_pi fun i => continuous_apply (I.orderEmbOfFin rfl i)
  refine exists_cubeRootScaledProjectionPlateau p hK hProj ?_ hOpen hInside
  intro θ hθ
  have hSplit : roughBlockScale θ (Finset.univ \ I) + roughBlockScale θ I = 1 :=
    (sum_sdiff (subset_univ I)).trans (hSum θ hθ)
  rw [cubeRootMarkProjection_sum]
  linarith only [hSplit, hLong θ hθ, p.width_bounds.1, show p.width = p.upper - p.lower from rfl]

/-- Evaluate a plateau at every ordering of the marked labels. The marked cardinality
stays fixed when the unmarked cofactor is expanded into other numbers of atoms. -/
def cubeRootProjectedMarkWeight {r : ℕ} (weight : (Fin r → ℝ) → ℝ)
    (k : ℕ) (I : Finset (Fin k)) (θ : Fin k → ℝ) : ℝ :=
  ∑ e : Fin r ≃ ↥I, weight (fun i => θ (e i))
/-- Projection of a nonnegative marking weight is nonnegative. -/
theorem cubeRootProjectedMarkWeight_nonneg {r : ℕ} {weight : (Fin r → ℝ) → ℝ}
    (hWeight : ∀ a, 0 ≤ weight a) (k : ℕ) (I : Finset (Fin k)) (θ : Fin k → ℝ) :
    0 ≤ cubeRootProjectedMarkWeight weight k I θ :=
  Finset.sum_nonneg (fun _ _ => hWeight _)
/-- The projected marking weight vanishes if the mark has the wrong cardinality. -/
theorem cubeRootProjectedMarkWeight_eq_zero_of_card_ne {r k : ℕ} (weight : (Fin r → ℝ) → ℝ)
    {I : Finset (Fin k)} (hCard : I.card ≠ r) (θ : Fin k → ℝ) :
    cubeRootProjectedMarkWeight weight k I θ = 0 := by
  apply Finset.sum_eq_zero
  intro e _
  exact (hCard (by simpa using (Fintype.card_congr e).symm)).elim
/-- A smooth marking weight remains smooth when evaluated on the marked coordinates. -/
theorem contDiff_cubeRootProjectedMarkWeight {r : ℕ} {weight : (Fin r → ℝ) → ℝ}
    (hWeight : ContDiff ℝ ∞ weight) (k : ℕ) (I : Finset (Fin k)) :
    ContDiff ℝ ∞ (cubeRootProjectedMarkWeight weight k I) := by
  unfold cubeRootProjectedMarkWeight
  exact ContDiff.sum (fun e _ => hWeight.comp
    (contDiff_pi.mpr fun i => contDiff_apply ℝ (fun _ : Fin k => ℝ) (e i : Fin k)))
/-- Agreement on all marked coordinates suffices for equality of the projected weights. -/
theorem cubeRootProjectedMarkWeight_eq_of_eqOn {r k : ℕ} (weight : (Fin r → ℝ) → ℝ)
    (I : Finset (Fin k)) {θ θ' : Fin k → ℝ} (h : Set.EqOn θ θ' ↑I) :
    cubeRootProjectedMarkWeight weight k I θ = cubeRootProjectedMarkWeight weight k I θ' :=
  Finset.sum_congr rfl (fun e _ => congrArg weight (funext fun i => h (e i).property))
/-- Relabeling coordinates and their marked subset preserves the projected weight under the symmetry hypothesis. -/
theorem cubeRootProjectedMarkWeight_reindex {r k : ℕ} (weight : (Fin r → ℝ) → ℝ)
    (ρ : Equiv.Perm (Fin k)) (I : Finset (Fin k)) (θ : Fin k → ℝ) :
    cubeRootProjectedMarkWeight weight k (I.map ρ.toEmbedding) (θ ∘ ρ.symm) =
      cubeRootProjectedMarkWeight weight k I θ := by
  unfold cubeRootProjectedMarkWeight
  let e := Equiv.equivCongr (Equiv.refl (Fin r)) (I.equivMap ρ.toEmbedding)
  refine (Fintype.sum_equiv e _ _ (fun f => ?_)).symm
  congr 1
  funext i
  change θ (f i) = θ (ρ.symm (↑((I.equivMap ρ.toEmbedding) (f i))))
  simp
/-- Identifies the consecutive prefix labels with the finite set of marked coordinates. -/
private def cubeRootPrefixMarksEquiv (k : ℕ) : Fin (cubeRootPrefixMarkCount k) ≃ ↥(cubeRootPrefixMarks k) :=
  Equiv.ofBijective (fun i => ⟨Fin.castLE (cubeRootPrefixMarkCount_le k) i, mem_cubeRootPrefixMarks.mpr i.isLt⟩)
    ⟨fun _ _ h => Fin.ext (congrArg (fun a => (a.val : ℕ)) h), fun ⟨j, hj⟩ =>
      ⟨⟨j, mem_cubeRootPrefixMarks.mp hj⟩, Subtype.ext (Fin.ext rfl)⟩⟩

/-- A projected weight contributes in full at the permuted label set when its complementary product is long. -/
theorem cubeRootProjectedMark_le_of_long (p : CubeRootParameters c) {k r : ℕ}
    {J : Finset (Fin k)} (hJ : J.Nonempty) (hJProper : J ≠ Finset.univ) (e₀ : Fin r ≃ ↥J)
    {absolute normalized : Fin k → ℝ} (ρ : Equiv.Perm (Fin k))
    (hLong : p.upper ≤ roughBlockScale (normalized ∘ ρ) (Finset.univ \ J))
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    {weight : (Fin r → ℝ) → ℝ} (hWeight : ∀ a, 0 ≤ weight a) :
    weight (fun i => absolute (ρ (e₀ i))) ≤
      ∑ I ∈ (groupedMarkSets k .compensation).filter
        (fun I => p.upper - p.gap / 8 ≤ roughBlockScale absolute (Finset.univ \ I)),
          cubeRootProjectedMarkWeight weight k I absolute := by
  let I := J.map ρ.toEmbedding
  have hIProper : I ≠ Finset.univ := by
    intro hEq
    apply hJProper
    apply Finset.map_injective ρ.toEmbedding
    rw [Finset.map_univ_equiv]
    exact hEq
  have hI : I ∈ groupedMarkSets k .compensation :=
    mem_erase.mpr ⟨hIProper, mem_erase.mpr ⟨hJ.map.ne_empty, mem_powerset.mpr (subset_univ _)⟩⟩
  have hRest : ((Finset.univ : Finset (Fin k)) \ I).Nonempty := by
    by_contra! hEmpty
    exact hIProper ((Finset.sdiff_eq_empty_iff_subset.mp hEmpty).antisymm (Finset.subset_univ _)).symm
  have hLong' : p.upper ≤ roughBlockScale normalized (Finset.univ \ I) := by
    change p.upper ≤ roughBlockScale normalized (Finset.univ \ J.map ρ.toEmbedding)
    rw [← Finset.map_univ_equiv ρ, ← Finset.map_sdiff, roughBlockScale, sum_map]
    exact hLong
  have hFilter : I ∈ (groupedMarkSets k .compensation).filter
      (fun I => p.upper - p.gap / 8 ≤ roughBlockScale absolute (Finset.univ \ I)) :=
    mem_filter.mpr ⟨hI, by linarith only [hLong', (abs_le.mp (hClose _ hRest)).1]⟩
  let e : Fin r ≃ ↥I := e₀.trans (J.equivMap ρ.toEmbedding)
  calc
    _ = weight (fun i => absolute (e i)) := rfl
    _ ≤ cubeRootProjectedMarkWeight weight k I absolute := by
      unfold cubeRootProjectedMarkWeight
      exact single_le_sum (f := fun f : Fin r ≃ ↥I => weight (fun i => absolute (f i)))
        (fun _ _ => hWeight _) (mem_univ e)
    _ ≤ _ := single_le_sum (f := fun J => cubeRootProjectedMarkWeight weight k J absolute)
      (fun J _ => cubeRootProjectedMarkWeight_nonneg hWeight k J absolute) hFilter
/-- Covers a reordered prefix weight by the sum of admissible projected compensation marks. -/
theorem cubeRootClosedRegion31_projectedMark (p : CubeRootParameters .saving31Over200) {k : ℕ}
    {short : Finset (Finset (Fin k))} {absolute normalized : Fin k → ℝ} (ρ : Equiv.Perm (Fin k))
    (hRegion : normalized ∘ ρ ∈ cubeRootClosedRegion p short)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    {weight : (Fin (cubeRootPrefixMarkCount k) → ℝ) → ℝ} (hWeight : ∀ a, 0 ≤ weight a) :
    weight (cubeRootPrefixProjection (absolute ∘ ρ)) ≤
      ∑ I ∈ (groupedMarkSets k .compensation).filter
        (fun I => p.upper - p.gap / 8 ≤ roughBlockScale absolute (Finset.univ \ I)),
          cubeRootProjectedMarkWeight weight k I absolute := by
  obtain ⟨hJ, _, hLong⟩ := cubeRootClosedRegion31_prefixMark p hRegion
  have hProper : cubeRootPrefixMarks k ≠ Finset.univ := by
    intro hEq
    rw [hEq, Finset.sdiff_self, roughBlockScale, sum_empty] at hLong
    have hUpper : 0 < p.upper := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
    exact (not_le_of_gt hUpper) hLong
  exact cubeRootProjectedMark_le_of_long p hJ hProper (cubeRootPrefixMarksEquiv k) ρ hLong hClose hWeight

/-- The exact four-factor lower coefficient before any smoothing loss at d=31/200. -/
def cubeRootQuarticLower31 : ℚ := 4 ^ (4 : ℕ) * (4 * (31 / 100 : ℚ) - 1) ^ (3 : ℕ) / 24
/-- Evaluates the four-factor lower-bound constant as the rational 2304/15625. -/
theorem cubeRootQuarticLower31_eq : cubeRootQuarticLower31 = 2304 / 15625 := by
  norm_num [cubeRootQuarticLower31]

/-- Rational bounds obtained after summing the individual regional density certificates. -/
structure CubeRoot31RationalBudget where
  positiveUpper : ℚ
  negativeUpper : ℚ
  crossUpper : ℚ
  negativeLower : ℚ
  negativeLower_nonneg : 0 ≤ negativeLower
  negativeLower_le_quartic : negativeLower ≤ cubeRootQuarticLower31
  check : (493034 / 1000000 : ℚ) ≤ 1 - max (positiveUpper - negativeLower) negativeUpper ^ 2 - 2 * crossUpper

/-- Upward-rounded rational totals of the 31/200 computation in
`goldbach_exceptional_set_rank_one_window.py`. -/
def cubeRoot31RationalBudget : CubeRoot31RationalBudget where
  positiveUpper := 27593972 / 100000000
  negativeUpper := 17053853 / 100000000
  crossUpper := 23894097 / 100000000
  negativeLower := cubeRootQuarticLower31
  negativeLower_nonneg := by norm_num [cubeRootQuarticLower31_eq]
  negativeLower_le_quartic := le_rfl
  check := by norm_num [cubeRootQuarticLower31_eq]

/-- The additional bound on the four-factor compensation recorded by the same computation. -/
def cubeRootFourCompensationUpper31 : ℚ := 64992165 / 100000000

/-- The exact rational check transfers once the three analytic budget bounds and
the negative lower bound have been supplied. -/
theorem CubeRoot31RationalBudget.retention_le {ι κ : Type*} (budget : CubeRoot31RationalBudget)
    (positiveModes : Finset ι) (negativeModes : Finset κ)
    (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) {negativeLower : ℝ}
    (hPos : (∑ i ∈ positiveModes, bPos i) ≤ (budget.positiveUpper : ℝ))
    (hNegNonneg : 0 ≤ ∑ j ∈ negativeModes, bNeg j)
    (hNeg : (∑ j ∈ negativeModes, bNeg j) ≤ (budget.negativeUpper : ℝ))
    (hCross : cubeRootPairCost positiveModes negativeModes bPos dPos bNeg dNeg ≤ (budget.crossUpper : ℝ))
    (hLower : (budget.negativeLower : ℝ) ≤ negativeLower) :
    CubeRootCase.certifiedRetention .saving31Over200 ≤
      cubeRootRetention positiveModes negativeModes bPos dPos bNeg dNeg negativeLower := by
  have hMax : max ((∑ i ∈ positiveModes, bPos i) - negativeLower) (∑ j ∈ negativeModes, bNeg j) ≤
      max ((budget.positiveUpper : ℝ) - budget.negativeLower) (budget.negativeUpper : ℝ) :=
    max_le_max (sub_le_sub hPos hLower) hNeg
  have hSquare := pow_le_pow_left₀ (hNegNonneg.trans (le_max_right _ _)) hMax 2
  have hRat : ((493034 / 1000000 : ℚ) : ℝ) ≤
      ((1 - max (budget.positiveUpper - budget.negativeLower) budget.negativeUpper ^ 2 - 2 * budget.crossUpper : ℚ) : ℝ) :=
    (Rat.cast_le (K := ℝ)).mpr budget.check
  push_cast [Rat.cast_max] at hRat
  unfold CubeRootCase.certifiedRetention cubeRootRetention
  linarith only [hRat, hSquare, hCross]

/-- The (31/200) budget leaves room for smoothing the direct and projected
regions, the negative four-factor lower bound, and the boundary convolution. -/
theorem cubeRoot31_retention_le_of_approx {ι κ : Type*} (positiveModes : Finset ι)
    (negativeModes : Finset κ) (bPos dPos : ι → ℝ) (bNeg dNeg : κ → ℝ) {negativeLower loss : ℝ}
    (hPos : (∑ i ∈ positiveModes, bPos i) ≤ (cubeRoot31RationalBudget.positiveUpper : ℝ) + 1 / 10000)
    (hNeg₀ : 0 ≤ ∑ j ∈ negativeModes, bNeg j)
    (hNeg : (∑ j ∈ negativeModes, bNeg j) ≤ (cubeRoot31RationalBudget.negativeUpper : ℝ) + 1 / 10000)
    (hCross : cubeRootPairCost positiveModes negativeModes bPos dPos bNeg dNeg ≤
      (cubeRoot31RationalBudget.crossUpper : ℝ) + 1 / 10000)
    (hLower : (cubeRoot31RationalBudget.negativeLower : ℝ) - 1 / 10000 ≤ negativeLower)
    (hLoss : loss ≤ 1 / 1000) :
    CubeRootCase.retention .saving31Over200 ≤
      cubeRootRetention positiveModes negativeModes bPos dPos bNeg dNeg negativeLower - loss := by
  have hMax : max ((∑ i ∈ positiveModes, bPos i) - negativeLower) (∑ j ∈ negativeModes, bNeg j) ≤
      (17063853 : ℝ) / 100000000 := by
    apply max_le
    · have h := sub_le_sub hPos hLower
      norm_num [cubeRoot31RationalBudget, cubeRootQuarticLower31_eq] at h
      linarith only [h]
    · norm_num [cubeRoot31RationalBudget] at hNeg
      linarith only [hNeg]
  have hSquare := pow_le_pow_left₀ (hNeg₀.trans (le_max_right _ _)) hMax 2
  norm_num [cubeRoot31RationalBudget] at hCross
  norm_num [CubeRootCase.retention, CubeRootCase.threshold, CubeRootCase.certifiedRetention, cubeRootRetention]
  linarith only [hSquare, hCross, hLoss]

end LeanGoldbach
