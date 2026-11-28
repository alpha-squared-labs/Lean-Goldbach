/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPartition
import Mathlib.Data.Fin.Tuple.Sort

/-! Smooth selectors for the ordered short-block patterns. -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Relabeling a tuple moves the labels in its block sum by the same permutation. -/
theorem roughBlockScale_comp_perm {k : ℕ} (θ : Fin k → ℝ) (ρ : Equiv.Perm (Fin k))
    (S : Finset (Fin k)) : roughBlockScale (θ ∘ ρ) S = roughBlockScale θ (S.map ρ.toEmbedding) := by
  simp only [roughBlockScale, Finset.sum_map, Equiv.toEmbedding_apply, Function.comp_apply]
/-- The deletion product is invariant under permutations of the tuple coordinates. -/
theorem cubeRootDeletionProduct_comp_perm (p : CubeRootParameters c) {k : ℕ}
    (θ : Fin k → ℝ) (ρ : Equiv.Perm (Fin k)) : cubeRootDeletionProduct p (θ ∘ ρ) = cubeRootDeletionProduct p θ := by
  unfold cubeRootDeletionProduct
  refine Finset.prod_equiv ρ.finsetCongr (fun S => ?_) (fun S _ => ?_)
  · simp [Finset.mem_erase, Equiv.finsetCongr_apply, Finset.map_eq_empty]
  · rw [roughBlockScale_comp_perm, Equiv.finsetCongr_apply]
/-- Permutation of set partitions induced by relabeling their underlying coordinate set. -/
private def finpartitionPerm {k : ℕ} (ρ : Equiv.Perm (Fin k)) :
    Equiv.Perm (Finpartition (Finset.univ : Finset (Fin k))) := by
  let e : Finset (Fin k) ≃o Finset (Fin k) :=
    { toEquiv := ρ.finsetCongr
      map_rel_iff' := Finset.map_subset_map }
  have h : e Finset.univ = Finset.univ := Finset.map_univ_equiv ρ
  have h' : e.symm Finset.univ = Finset.univ := e.symm_apply_eq.mpr h.symm
  refine ⟨fun P => (P.map e).copy h, fun P => (P.map e.symm).copy h', ?_, ?_⟩
  · intro P
    apply Finpartition.ext
    simp only [Finpartition.copy_parts, Finpartition.parts_map, Finset.map_map]
    ext S
    simp
  · intro P
    apply Finpartition.ext
    simp only [Finpartition.copy_parts, Finpartition.parts_map, Finset.map_map]
    ext S
    simp
/-- The signed partition multiplier is invariant under permutations of the coordinates. -/
theorem roughPartitionMultiplier_comp_perm {k : ℕ} (θ : Fin k → ℝ) (ρ : Equiv.Perm (Fin k))
    (window : ℝ → ℝ) : roughPartitionMultiplier (θ ∘ ρ) window = roughPartitionMultiplier θ window := by
  classical
  unfold roughPartitionMultiplier
  refine Fintype.sum_equiv (finpartitionPerm ρ) _ _ (fun P => ?_)
  have hParts : ((finpartitionPerm ρ) P).parts = P.parts.map ρ.finsetCongr.toEmbedding := rfl
  rw [hParts, Finset.card_map, Finset.prod_map]
  simp only [Equiv.toEmbedding_apply, Equiv.finsetCongr_apply, roughBlockScale_comp_perm]
/-- Smooth factor selecting approximately nondecreasing coordinate order with the indicated tolerance. -/
private def cubeRootOrderWindow (tolerance : ℝ) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∏ i, ∏ j ∈ Finset.Ioi i, Real.smoothTransition (1 + (θ j - θ i) / tolerance)
/-- The smooth ordering window is nonnegative. -/
private theorem cubeRootOrderWindow_nonneg (tolerance : ℝ) {k : ℕ} (θ : Fin k → ℝ) :
    0 ≤ cubeRootOrderWindow tolerance θ :=
  Finset.prod_nonneg fun _ _ => Finset.prod_nonneg fun _ _ => Real.smoothTransition.nonneg _
/-- The ordering window is one on a nondecreasing tuple. -/
private theorem cubeRootOrderWindow_eq_one {tolerance : ℝ} (hTol : 0 ≤ tolerance) {k : ℕ}
    {θ : Fin k → ℝ} (hOrder : Monotone θ) : cubeRootOrderWindow tolerance θ = 1 := by
  apply Finset.prod_eq_one
  intro i _
  refine Finset.prod_eq_one fun j hj => Real.smoothTransition.one_of_one_le ?_
  exact le_add_of_nonneg_right (div_nonneg (sub_nonneg.mpr (hOrder (Finset.mem_Ioi.mp hj).le)) hTol)
/-- A nonzero ordering window allows an inversion of at most the prescribed tolerance. -/
private theorem cubeRootOrderWindow_slack {tolerance : ℝ} (hTol : 0 < tolerance) {k : ℕ}
    {θ : Fin k → ℝ} (h : cubeRootOrderWindow tolerance θ ≠ 0) {i j : Fin k} (hij : i ≤ j) :
    θ i ≤ θ j + tolerance := by
  rcases hij.eq_or_lt with rfl | hij
  · exact le_add_of_nonneg_right hTol.le
  have hFactor := (Finset.prod_ne_zero_iff.mp ((Finset.prod_ne_zero_iff.mp h) i (Finset.mem_univ _)))
    j (Finset.mem_Ioi.mpr hij)
  by_contra! hInv
  apply hFactor
  apply Real.smoothTransition.zero_of_nonpos
  have hQuotient : (θ j - θ i) / tolerance ≤ -1 := (div_le_iff₀ hTol).mpr (by linarith only [hInv])
  linarith only [hQuotient]
/-- A permutation preserving approximate order can move a coordinate value by at most the tolerance under the stated hypotheses. -/
private theorem abs_sub_le_of_nearMonotone {k : ℕ} {b : Fin k → ℝ} (hSort : Monotone b)
    (e : Equiv.Perm (Fin k)) {tolerance : ℝ}
    (hSlack : ∀ ⦃i j⦄, i ≤ j → b (e i) ≤ b (e j) + tolerance) (i : Fin k) :
    |b (e i) - b i| ≤ tolerance := by
  apply abs_le.mpr
  constructor
  · by_contra! hBelow
    have hMap : Set.MapsTo e ↑(Finset.Iic i) ↑(Finset.Iio i) := by
      intro j hj
      simp only [Finset.mem_coe, Finset.mem_Iic] at hj
      simp only [Finset.mem_coe, Finset.mem_Iio]
      by_contra! hij
      linarith only [hSort hij, hSlack hj, hBelow]
    have hCard : (Finset.Iio i).card < (Finset.Iic i).card := by
      rw [← Finset.Iio_insert, Finset.card_insert_of_notMem Finset.notMem_Iio_self]
      omega
    exact (not_le_of_gt hCard) (Finset.card_le_card_of_injOn e hMap e.injective.injOn)
  · by_contra! hAbove
    have hMap : Set.MapsTo e ↑(Finset.Ici i) ↑(Finset.Ioi i) := by
      intro j hj
      simp only [Finset.mem_coe, Finset.mem_Ici] at hj
      simp only [Finset.mem_coe, Finset.mem_Ioi]
      by_contra! hij
      linarith only [hSort hij, hSlack hj, hAbove]
    have hCard : (Finset.Ioi i).card < (Finset.Ici i).card := by
      rw [← Finset.Ioi_insert, Finset.card_insert_of_notMem Finset.notMem_Ioi_self]
      omega
    exact (not_le_of_gt hCard) (Finset.card_le_card_of_injOn e hMap e.injective.injOn)
/-- Ordering tolerance obtained by dividing the comparison gap by eight times the maximal arity. -/
private def cubeRootOrderTolerance (p : CubeRootParameters c) : ℝ := p.gap / (8 * groupedMaxAtoms)
/-- The ordering tolerance is strictly positive. -/
private theorem cubeRootOrderTolerance_pos (p : CubeRootParameters c) : 0 < cubeRootOrderTolerance p :=
  div_pos p.gap_pos (by norm_num [groupedMaxAtoms])

/-- A smooth average over approximately ordered labellings. On a surviving
tuple all contributing labellings give the same short-block pattern. -/
def cubeRootOrderedPatternWindow (p : CubeRootParameters c) {k : ℕ} (short : Finset (Finset (Fin k)))
    (θ : Fin k → ℝ) : ℝ :=
  (∑ ρ : Equiv.Perm (Fin k), cubeRootOrderWindow (cubeRootOrderTolerance p) (θ ∘ ρ) *
    cubeRootPatternWindow p short (θ ∘ ρ)) /
  ∑ ρ : Equiv.Perm (Fin k), cubeRootOrderWindow (cubeRootOrderTolerance p) (θ ∘ ρ)
/-- At least one coordinate ordering has positive weight, so the normalizing sum is positive. -/
private theorem cubeRootOrderWindow_sum_pos (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    0 < ∑ ρ : Equiv.Perm (Fin k), cubeRootOrderWindow (cubeRootOrderTolerance p) (θ ∘ ρ) := by
  classical
  calc
    (0 : ℝ) < 1 := zero_lt_one
    _ = cubeRootOrderWindow (cubeRootOrderTolerance p) (θ ∘ Tuple.sort θ) :=
      (cubeRootOrderWindow_eq_one (cubeRootOrderTolerance_pos p).le (Tuple.monotone_sort θ)).symm
    _ ≤ _ := Finset.single_le_sum (f := fun ρ : Equiv.Perm (Fin k) =>
      cubeRootOrderWindow (cubeRootOrderTolerance p) (θ ∘ ρ))
      (fun _ _ => cubeRootOrderWindow_nonneg _ _) (Finset.mem_univ _)
/-- The normalized ordered pattern window is nonnegative. -/
theorem cubeRootOrderedPatternWindow_nonneg (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin k))) (θ : Fin k → ℝ) : 0 ≤ cubeRootOrderedPatternWindow p short θ :=
  div_nonneg (Finset.sum_nonneg fun ρ _ =>
    mul_nonneg (cubeRootOrderWindow_nonneg _ _) (cubeRootPatternWindow_nonneg p short (θ ∘ ρ)))
    (cubeRootOrderWindow_sum_pos p θ).le
/-- Summing the normalized ordered windows over all patterns gives one. -/
theorem cubeRootOrderedPatternWindow_sum_eq_one (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    ∑ short ∈ cubeRootBlockPatterns k, cubeRootOrderedPatternWindow p short θ = 1 := by
  unfold cubeRootOrderedPatternWindow
  rw [← Finset.sum_div, Finset.sum_comm]
  simp_rw [← Finset.mul_sum, cubeRootPatternWindow_sum_eq_one, mul_one]
  exact div_self (cubeRootOrderWindow_sum_pos p θ).ne'
/-- Each normalized ordered pattern window is at most one. -/
theorem cubeRootOrderedPatternWindow_le_one (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} (hShort : short ∈ cubeRootBlockPatterns k) (θ : Fin k → ℝ) :
    cubeRootOrderedPatternWindow p short θ ≤ 1 := by
  rw [← cubeRootOrderedPatternWindow_sum_eq_one p θ]
  exact Finset.single_le_sum (f := fun S => cubeRootOrderedPatternWindow p S θ)
    (fun S _ => cubeRootOrderedPatternWindow_nonneg p S θ) hShort
/-- On surviving tuples the normalized window agrees with the pattern weight at a sorted representative. -/
private theorem cubeRootOrderedPatternWindow_eq_of_surviving (p : CubeRootParameters c) {k : ℕ}
    (hk : k ≤ groupedMaxAtoms) {θ : Fin k → ℝ} (hSurvive : cubeRootDeletionProduct p θ ≠ 0)
    (ρ₀ : Equiv.Perm (Fin k)) (hOrder : Monotone (θ ∘ ρ₀)) (short : Finset (Finset (Fin k))) :
    cubeRootOrderedPatternWindow p short θ = cubeRootPatternWindow p short (θ ∘ ρ₀) := by
  classical
  unfold cubeRootOrderedPatternWindow
  apply (div_eq_iff (cubeRootOrderWindow_sum_pos p θ).ne').mpr
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun ρ _ => ?_)
  let tol := cubeRootOrderTolerance p
  by_cases hActive : cubeRootOrderWindow tol (θ ∘ ρ) = 0
  · rw [hActive, mul_zero, zero_mul]
  have hTol := cubeRootOrderTolerance_pos p
  let e := ρ.trans ρ₀.symm
  have hSlack (i j : Fin k) (hij : i ≤ j) : (θ ∘ ρ₀) (e i) ≤ (θ ∘ ρ₀) (e j) + tol := by
    simpa [e, Function.comp_def] using cubeRootOrderWindow_slack hTol hActive hij
  have hClose (i : Fin k) : |(θ ∘ ρ) i - (θ ∘ ρ₀) i| ≤ tol := by
    simpa [e, Function.comp_def] using abs_sub_le_of_nearMonotone hOrder e (fun _ _ => hSlack _ _) i
  have hBlock (S : Finset (Fin k)) :
      cubeRootBlockWindow p (roughBlockScale (θ ∘ ρ) S) = cubeRootBlockWindow p (roughBlockScale (θ ∘ ρ₀) S) := by
    by_cases hS : S.Nonempty
    swap
    · rw [Finset.not_nonempty_iff_eq_empty.mp hS]
      simp [roughBlockScale]
    have hBound : |roughBlockScale (θ ∘ ρ) S - roughBlockScale (θ ∘ ρ₀) S| ≤ p.gap / 8 := by
      calc
        _ = |∑ i ∈ S, ((θ ∘ ρ) i - (θ ∘ ρ₀) i)| := by simp [roughBlockScale, Finset.sum_sub_distrib]
        _ ≤ ∑ i ∈ S, |(θ ∘ ρ) i - (θ ∘ ρ₀) i| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _ ∈ S, tol := Finset.sum_le_sum (fun i _ => hClose i)
        _ = (S.card : ℝ) * tol := by rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ (groupedMaxAtoms : ℝ) * tol := by
          exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((Finset.card_le_univ S).trans (by simpa using hk))) hTol.le
        _ = _ := by dsimp [tol, cubeRootOrderTolerance]; norm_num [groupedMaxAtoms]; ring
    have hP : cubeRootDeletionProduct p (θ ∘ ρ) ≠ 0 := by rwa [cubeRootDeletionProduct_comp_perm]
    have hP₀ : cubeRootDeletionProduct p (θ ∘ ρ₀) ≠ 0 := by rwa [cubeRootDeletionProduct_comp_perm]
    have hZero : |roughBlockScale (θ ∘ ρ₀) S - roughBlockScale (θ ∘ ρ₀) S| ≤ p.gap / 8 := by
      rw [sub_self, abs_zero]
      exact div_nonneg p.gap_pos.le (by norm_num)
    rw [(cubeRootSurvivingBlock_normalized_side p hP hS hBound).2,
      (cubeRootSurvivingBlock_normalized_side p hP₀ hS hZero).2]
  have hPattern : cubeRootPatternWindow p short (θ ∘ ρ) = cubeRootPatternWindow p short (θ ∘ ρ₀) := by
    unfold cubeRootPatternWindow
    simp_rw [hBlock]
  rw [hPattern, mul_comm]
/-- The normalized ordered window for a fixed pattern is smooth. -/
theorem contDiff_cubeRootOrderedPatternWindow (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin k))) : ContDiff ℝ ∞ (cubeRootOrderedPatternWindow p short) := by
  have hEval (i : Fin k) : ContDiff ℝ ∞ (fun θ : Fin k → ℝ => θ i) := contDiff_apply ℝ _ i
  have hOrder : ContDiff ℝ ∞ (cubeRootOrderWindow (cubeRootOrderTolerance p) (k := k)) := by
    unfold cubeRootOrderWindow
    refine contDiff_prod (fun i _ => contDiff_prod (fun j _ => Real.smoothTransition.contDiff.comp ?_))
    exact contDiff_const.add (((hEval j).sub (hEval i)).div_const _)
  have hBlock (S : Finset (Fin k)) : ContDiff ℝ ∞ (fun θ : Fin k → ℝ => cubeRootBlockWindow p (roughBlockScale θ S)) := by
    unfold cubeRootBlockWindow roughBlockScale
    exact Real.smoothTransition.contDiff.comp ((contDiff_const.sub (ContDiff.sum fun i _ => hEval i)).div_const _)
  have hPattern : ContDiff ℝ ∞ (cubeRootPatternWindow p short) := by
    unfold cubeRootPatternWindow
    exact (contDiff_prod (fun S _ => hBlock S)).mul
      (contDiff_prod (fun S _ => contDiff_const.sub (hBlock S)))
  have hPerm (ρ : Equiv.Perm (Fin k)) : ContDiff ℝ ∞ (fun θ : Fin k → ℝ => θ ∘ ρ) :=
    contDiff_pi.mpr (fun i => hEval (ρ i))
  unfold cubeRootOrderedPatternWindow
  exact (ContDiff.sum (fun ρ _ => (hOrder.comp (hPerm ρ)).mul (hPattern.comp (hPerm ρ)))).div
    (ContDiff.sum (fun ρ _ => hOrder.comp (hPerm ρ))) (fun θ => (cubeRootOrderWindow_sum_pos p θ).ne')

/-- An active ordered selector identifies its closed region and the original multiplier. -/
theorem cubeRootOrderedPatternWindow_region (p : CubeRootParameters c) {k : ℕ} (hk : k ≤ groupedMaxAtoms)
    {absolute normalized : Fin k → ℝ} {scale : ℝ} (hScale : 0 < scale) (hAbsolute : absolute = scale • normalized)
    (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin k), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hCoords : ∀ i, normalized i ∈ Set.Icc p.width p.lower) (hSum : ∑ i, normalized i = 1)
    {short : Finset (Finset (Fin k))} (hSelector : 0 < cubeRootOrderedPatternWindow p short absolute) :
    ∃ ρ : Equiv.Perm (Fin k), (normalized ∘ ρ) ∈ cubeRootClosedRegion p short ∧
      roughPartitionMultiplier absolute (cubeRootBlockWindow p) = (cubeRootPatternMultiplier short : ℝ) := by
  let ρ := Tuple.sort normalized
  have hOrder : Monotone (normalized ∘ ρ) := Tuple.monotone_sort normalized
  have hOrder' : Monotone (absolute ∘ ρ) := by
    rw [hAbsolute]
    exact fun _ _ hij => mul_le_mul_of_nonneg_left (hOrder hij) hScale.le
  have hPattern : cubeRootPatternWindow p short (absolute ∘ ρ) ≠ 0 := by
    rw [← cubeRootOrderedPatternWindow_eq_of_surviving p hk hSurvive ρ hOrder']
    exact hSelector.ne'
  have hP : cubeRootDeletionProduct p (absolute ∘ ρ) ≠ 0 := by
    rw [cubeRootDeletionProduct_comp_perm]
    exact hSurvive
  refine ⟨ρ, ⟨fun i => hCoords (ρ i), hOrder, (Equiv.sum_comp ρ normalized).trans hSum, ?_⟩, ?_⟩
  · intro S hS
    have hS' := mem_cubeRootNonemptyBlocks.mp hS
    have hClose' : |roughBlockScale (absolute ∘ ρ) S - roughBlockScale (normalized ∘ ρ) S| ≤ p.gap / 8 := by
      simp only [roughBlockScale_comp_perm]
      exact hClose _ hS'.map
    obtain ⟨hSide, hWin⟩ := cubeRootSurvivingBlock_normalized_side p hP hS' hClose'
    rw [cubeRootBlockWindow_eq_of_patternWindow_ne_zero p hP hPattern hS'] at hWin
    rcases hSide with hlo | hhi
    · have hTag : S ∈ short := by simpa [hlo] using hWin
      simpa [hTag] using hlo.le
    · have hTag : S ∉ short := by
        have hGap : p.lower ≤ p.upper := by linarith only [p.width_bounds.1, show p.width = p.upper - p.lower from rfl]
        simpa [not_lt.mpr (hGap.trans hhi.le)] using hWin
      simpa [hTag] using hhi.le
  · rw [← roughPartitionMultiplier_comp_perm absolute ρ]
    exact roughPartitionMultiplier_eq_of_patternWindow_ne_zero p hP hPattern

/-- The ordered mode of one atom count, extended by zero to other counts. -/
def cubeRootOrderedRegionWindow (p : CubeRootParameters c) {m : ℕ}
    (short : Finset (Finset (Fin m))) (k : ℕ) (_ : Fin k → ℕ) (θ : Fin k → ℝ) : ℝ :=
  if h : k = m then cubeRootOrderedPatternWindow p short (θ ∘ Fin.cast h.symm) else 0
/-- At the designated arity and exponents the region window recovers the ordered pattern window. -/
@[simp]
theorem cubeRootOrderedRegionWindow_same (p : CubeRootParameters c) {k : ℕ}
    (short : Finset (Finset (Fin k))) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    cubeRootOrderedRegionWindow p short k j θ = cubeRootOrderedPatternWindow p short θ := by
  simp [cubeRootOrderedRegionWindow]
/-- The ordered region window is nonnegative. -/
theorem cubeRootOrderedRegionWindow_nonneg (p : CubeRootParameters c) {m : ℕ}
    (short : Finset (Finset (Fin m))) (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    0 ≤ cubeRootOrderedRegionWindow p short k j θ := by
  unfold cubeRootOrderedRegionWindow
  split_ifs
  · exact cubeRootOrderedPatternWindow_nonneg _ _ _
  · exact le_rfl
/-- The ordered region window is smooth in the logarithmic coordinates. -/
theorem contDiff_cubeRootOrderedRegionWindow (p : CubeRootParameters c) {m : ℕ}
    (short : Finset (Finset (Fin m))) (k : ℕ) (j : Fin k → ℕ) :
    ContDiff ℝ ∞ (cubeRootOrderedRegionWindow p short k j) := by
  by_cases h : k = m
  · subst k
    change ContDiff ℝ ∞ (fun θ => cubeRootOrderedRegionWindow p short m j θ)
    simp only [cubeRootOrderedRegionWindow_same]
    exact contDiff_cubeRootOrderedPatternWindow p short
  · change ContDiff ℝ ∞ (fun θ => cubeRootOrderedRegionWindow p short k j θ)
    simp only [cubeRootOrderedRegionWindow, dite_eq_right h]
    exact contDiff_const
/-- An arity paired with a short-block pattern on that many labels. -/
abbrev CubeRootOrderedRegionIndex := Σ k : ℕ, Finset (Finset (Fin k))
/-- Finite list of admissible arities and all their short-block patterns. -/
def cubeRootOrderedRegionIndices : Finset CubeRootOrderedRegionIndex :=
  (Finset.Icc 1 groupedMaxAtoms).sigma cubeRootBlockPatterns
/-- Characterizes the ordered region indices by the arity range and pattern membership. -/
theorem mem_cubeRootOrderedRegionIndices {i : CubeRootOrderedRegionIndex} :
    i ∈ cubeRootOrderedRegionIndices ↔ i.1 ∈ Finset.Icc 1 groupedMaxAtoms ∧ i.2 ∈ cubeRootBlockPatterns i.1 :=
  Finset.mem_sigma
/-- Boundary window selecting arities outside the range accounted for by the ordered regions. -/
def cubeRootOrderedRegionBoundaryWindow (k : ℕ) (_ : Fin k → ℕ) (_ : Fin k → ℝ) : ℝ :=
  if k ∈ Finset.Icc 1 groupedMaxAtoms then 0 else 1

/-- The atom-count and short-block selectors partition the genuine tuple sum. -/
theorem cubeRootOrderedRegionWindows_sum_boundary_eq (p : CubeRootParameters c)
    (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    (∑ i ∈ cubeRootOrderedRegionIndices, cubeRootOrderedRegionWindow p i.2 k j θ) +
      cubeRootOrderedRegionBoundaryWindow k j θ = 1 := by
  classical
  have hZero (l : ℕ) (hl : l ≠ k) :
      (∑ short ∈ cubeRootBlockPatterns l, cubeRootOrderedRegionWindow p short k j θ) = 0 := by
    refine Finset.sum_eq_zero (fun _ _ => ?_)
    simp [cubeRootOrderedRegionWindow, Ne.symm hl]
  rw [cubeRootOrderedRegionIndices, Finset.sum_sigma]
  by_cases hk : k ∈ Finset.Icc 1 groupedMaxAtoms
  · simp only [cubeRootOrderedRegionBoundaryWindow, ite_eq_left hk, add_zero]
    rw [Finset.sum_eq_single k (fun l _ hl => hZero l hl) (fun h => (h hk).elim)]
    simpa only [cubeRootOrderedRegionWindow_same] using cubeRootOrderedPatternWindow_sum_eq_one p θ
  · simp only [cubeRootOrderedRegionBoundaryWindow, ite_eq_right hk, add_eq_right]
    exact Finset.sum_eq_zero (fun l hl => hZero l (fun h => hk (h ▸ hl)))
/-- The boundary window contributes zero to the arithmetic coefficient. -/
theorem cubeRootOrderedRegionBoundaryCoefficient_eq_zero (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (n : ℕ) : cubeRootWindowCoefficient x p part cubeRootOrderedRegionBoundaryWindow n = 0 := by
  unfold cubeRootWindowCoefficient
  refine Finset.sum_eq_zero (fun k hk => ?_)
  simp [cubeRootOrderedRegionBoundaryWindow, hk]

end LeanGoldbach
