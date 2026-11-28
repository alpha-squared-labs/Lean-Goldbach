/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowComparison
import LeanGoldbach.CubeRootDirectDensity
import LeanGoldbach.CubeRootSixRegions
import LeanGoldbach.CubeRootLargeRegions

/-! Vanishing of the row boundary window on surviving tuples in a table core. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η} {part : RoughLogPart}

/-- A table plateau annihilates the remaining product in the boundary window. -/
theorem CubeRoot31RowMarks.side_boundary_eq_zero_iff (W : CubeRoot31RowMarks p hη part)
    (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) :
    W.side.boundary k j θ = 0 ↔ ∃ i : Fin (cubeRoot31SignedRows part).length,
      let a := (cubeRoot31SignedRows part).get i
      a.2.directWindow a.1 p hη k j θ = 1 := by
  let rows := cubeRoot31SignedRows part
  let q (i : Fin rows.length) :=
    let a := rows.get i
    a.2.directWindow a.1 p hη k j θ
  have hProduct : W.side.boundary k j θ = ∏ i : Fin rows.length, (1 - q i) := by
    rw [Finset.prod_fin_eq_prod_range]
    change (∏ i ∈ range rows.length, (1 - if h : i < rows.length then q ⟨i,h⟩ else 0)) = _
    refine prod_congr rfl (fun i hi => ?_)
    simp only [dite_eq_left (mem_range.mp hi)]
  change W.side.boundary k j θ = 0 ↔ ∃ i : Fin rows.length, q i = 1
  rw [hProduct, prod_eq_zero_iff]
  simp only [mem_univ, true_and, sub_eq_zero]
  exact exists_congr (fun _ => eq_comm)
/-- A point in two closed regions determines the same short-subset pattern in both. -/
private theorem closedRegion_pattern_eq {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {S T : Finset (Finset (Fin k))} (hS : S ∈ cubeRootBlockPatterns k) (hT : T ∈ cubeRootBlockPatterns k)
    {θ : Fin k → ℝ} (hθS : θ ∈ cubeRootClosedRegion p S) (hθT : θ ∈ cubeRootClosedRegion p T) :
    S = T := by
  have hGap : p.lower < p.upper := by
    linarith only [p.width_bounds.1, show p.width = p.upper - p.lower from rfl]
  ext A
  by_cases hA : A ∈ cubeRootNonemptyBlocks k
  · have hs := hθS.2.2.2 A hA
    have ht := hθT.2.2.2 A hA
    split_ifs at hs ht <;> simp_all only [iff_true, iff_false] <;> linarith only [hGap, hs, ht]
  · exact iff_of_false (fun h => hA ((mem_powerset.mp hS) h)) (fun h => hA ((mem_powerset.mp hT) h))

/-- On a surviving central dilate, the normalized ordered tuple determines
the only positive selector in the partition of unity. -/
theorem cubeRootOrderedPatternWindow_eq_one_of_closedRegion {c : CubeRootCase} (p : CubeRootParameters c)
    {k : ℕ} (hk : k ≤ groupedMaxAtoms) {short : Finset (Finset (Fin k))} (hShort : short ∈ cubeRootBlockPatterns k)
    {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (ρ : Equiv.Perm (Fin k))
    {s : ℝ} (hs : |s - 1| ≤ p.gap / 8) (hSurvive : cubeRootDeletionProduct p ((s • θ) ∘ ρ) ≠ 0) :
    cubeRootOrderedPatternWindow p short ((s • θ) ∘ ρ) = 1 := by
  let normalized := θ ∘ ρ
  let absolute := (s • θ) ∘ ρ
  have hAbsolute : absolute = s • normalized := rfl
  have hCoords (i : Fin k) : normalized i ∈ Set.Icc p.width p.lower := hθ.1 (ρ i)
  have hNonneg (i : Fin k) : 0 ≤ normalized i := by
    linarith only [(hCoords i).1, p.width_bounds.1]
  have hSum : ∑ i, normalized i = 1 := (Equiv.sum_comp ρ θ).trans hθ.2.2.1
  have hClose (A : Finset (Fin k)) (_ : A.Nonempty) :
      |roughBlockScale absolute A - roughBlockScale normalized A| ≤ p.gap / 8 :=
    roughBlockScale_close_of_scale hNonneg hSum hs A
  have hScale : 0 < s := by linarith only [(abs_le.mp hs).1, p.gap_lt]
  have hUnique (T : Finset (Finset (Fin k))) (hT : T ∈ cubeRootBlockPatterns k)
      (hActive : 0 < cubeRootOrderedPatternWindow p T absolute) : T = short := by
    obtain ⟨σ, hRegion, _⟩ := cubeRootOrderedPatternWindow_region p hk hScale hAbsolute hSurvive
      hClose hCoords hSum hActive
    have hSorted : θ = normalized ∘ σ :=
      Tuple.unique_monotone (σ := Equiv.refl (Fin k)) (τ := σ.trans ρ)
        (show Monotone (θ ∘ Equiv.refl _) from hθ.2.1)
        (show Monotone (θ ∘ (σ.trans ρ)) from hRegion.2.1)
    rw [← hSorted] at hRegion
    exact closedRegion_pattern_eq p hT hShort hRegion hθ
  calc
    _ = ∑ T ∈ cubeRootBlockPatterns k, cubeRootOrderedPatternWindow p T absolute := by
      symm
      refine sum_eq_single_of_mem short hShort (fun T hT hNe => ?_)
      exact le_antisymm (le_of_not_gt (fun h => hNe (hUnique T hT h)))
        (cubeRootOrderedPatternWindow_nonneg p T _)
    _ = _ := cubeRootOrderedPatternWindow_sum_eq_one p _

/-- The raw direct window takes value one on every surviving label order of its central core. -/
theorem CubeRoot31MarkRow.directWindow_eq_one_of_core (r : CubeRoot31MarkRow) (d : ℕ)
    (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) (hd : d+1 ≤ groupedMaxAtoms)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p η) (ρ : Equiv.Perm (Fin (d+1))) (j : Fin (d+1) → ℕ)
    {s : ℝ} (hs : |s - 1| ≤ p.gap / 8) (hSurvive : cubeRootDeletionProduct p ((s • θ) ∘ ρ) ≠ 0) :
    r.directWindow d p hη (d+1) j ((s • θ) ∘ ρ) = 1 := by
  have hCentral : |s - 1| ≤ 1 / 2 := hs.trans (by linarith only [p.gap_lt])
  rw [r.directWindow_on_core d p hη hθ ρ j hCentral, cubeRootOrderedRegionWindow_same]
  exact cubeRootOrderedPatternWindow_eq_one_of_closedRegion p hd (r.pattern_valid _)
    (r.cell_subset d p η hθ) ρ hs hSurvive

/-- Recover the raw plateau directly in the original tuple coordinates when
an ordering of the normalized logarithms belongs to the closed core. -/
theorem CubeRoot31MarkRow.directWindow_eq_one_of_tuple_core (r : CubeRoot31MarkRow) (d : ℕ)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart) {η : ℝ} (hη : 0 < η)
    (hd : d+1 ≤ groupedMaxAtoms) (j : Fin (d+1) → ℕ) (ρ : Equiv.Perm (Fin (d+1)))
    {t : Fin (d+1) → ℝ} {n : ℝ} (hn : 1 < n)
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    (hWeight : cubeRootPartTupleWeight x p part t ≠ 0)
    (hCore : (fun i => Real.log (t (ρ i)) / Real.log n) ∈ r.cell d p η) :
    r.directWindow d p hη (d+1) j (fun i => roughAtomScale x (t i)) = 1 := by
  let a (i : Fin (d+1)) := roughAtomScale x (t i)
  let θ (i : Fin (d+1)) := Real.log (t (ρ i)) / Real.log n
  let s := Real.log n / Real.log x.X
  have hDel : cubeRootDeletionProduct p a ≠ 0 := by
    intro h
    apply hWeight
    change cubeRootDeletionProduct p (fun i => roughAtomScale x (t i)) = 0 at h
    simp [cubeRootPartTupleWeight, h]
  have hAbsolute : (s • θ) ∘ ρ.symm = a := by
    funext i
    simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, θ, Equiv.apply_symm_apply, s, a, roughAtomScale]
    field_simp [(Real.log_pos hn).ne']
  have hCore' : θ ∈ r.cell d p η := hCore
  have hSurvive : cubeRootDeletionProduct p ((s • θ) ∘ ρ.symm) ≠ 0 := by rwa [hAbsolute]
  change r.directWindow d p hη (d+1) j a = 1
  rw [← hAbsolute]
  exact r.directWindow_eq_one_of_core d p hη hd hCore' ρ.symm j hScale hSurvive
/-- The ordered logarithmic coordinates of an active positive tuple belong to a closed region with positive pattern multiplier. -/
theorem cubeRoot31_activePositiveTuple_sorted_region (x : Scale) (p : CubeRootParameters .saving31Over200)
    (n : ℕ) {k : ℕ} {j a : Fin k → ℕ} (ha : a ∈ roughAtomTuples x j n) (hn : 1 < (n : ℝ))
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    (hWeight : cubeRootPartTupleWeight x p .positive (fun i => (a i ^ j i : ℕ)) ≠ 0) :
    let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
    let ρ := Tuple.sort t
    ∃ short ∈ cubeRootBlockPatterns k,
      (fun i => Real.log (t (ρ i)) / Real.log n) ∈ cubeRootClosedRegion p short ∧
      0 < cubeRootPatternMultiplier short := by
  intro t ρ
  have hPrime (i : Fin k) : (a i).Prime :=
    (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
  have hAtLeastOne (i : Fin k) : 1 ≤ t i := by
    change 1 ≤ ((a i ^ j i : ℕ) : ℝ)
    exact_mod_cast (show 1 ≤ a i ^ j i from one_le_pow₀ (hPrime i).one_lt.le)
  have hProduct : ∏ i, t i = (n : ℝ) := by
    change (∏ i, ((a i ^ j i : ℕ) : ℝ)) = (n : ℝ)
    exact_mod_cast (mem_filter.mp ha).2
  have hSortedProduct : ∏ i, (t ∘ ρ) i = (n : ℝ) := (Equiv.prod_comp ρ t).trans hProduct
  have hPermuted : cubeRootPartTupleWeight x p .positive (t ∘ ρ) =
      cubeRootPartTupleWeight x p .positive t := by
    have hAbsolute : (fun i => roughAtomScale x ((t ∘ ρ) i)) =
        (fun i => roughAtomScale x (t i)) ∘ ρ := rfl
    simp only [cubeRootPartTupleWeight, hSortedProduct, hProduct, hAbsolute, cubeRootDeletionProduct_comp_perm,
      roughPartitionMultiplier_comp_perm]
  have hActive : 0 < cubeRootPartTupleWeight x p .positive (t ∘ ρ) :=
    lt_of_le_of_ne (cubeRootPartTupleWeight_nonneg x p .positive _ (hSortedProduct ▸ hn.le))
      (by rw [hPermuted]; exact Ne.symm hWeight)
  obtain ⟨short, hShort, hRegion, hMultiplier⟩ := cubeRootActiveTuple_closedRegion x p .positive (t ∘ ρ)
    hSortedProduct hn (fun i => hAtLeastOne (ρ i)) (Tuple.monotone_sort t) hScale hActive
  refine ⟨short, hShort, hRegion, ?_⟩
  by_contra! h
  have hZero : max (cubeRootPatternMultiplier short : ℝ) 0 = 0 := max_eq_right (by exact_mod_cast h)
  apply hActive.ne'
  dsimp only [cubeRootPartTupleWeight]
  simp only [hMultiplier, RoughLogPart.multiplier, hZero, mul_zero, zero_div]

/-- Every active positive tuple with at most six atoms belongs to the plateau
of a positive row on the central addend range. -/
theorem eventually_cubeRoot31_positiveTuples_plateau_le_six (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X →
      ∀ {k : ℕ}, k ∈ Icc 1 groupedMaxAtoms → k ≤ 6 →
      ∀ {j a : Fin k → ℕ}, a ∈ roughAtomTuples x j n →
        cubeRootPartTupleWeight x p .positive (fun i => (a i ^ j i : ℕ)) ≠ 0 →
        ∃ i : Fin (cubeRoot31SignedRows .positive).length,
          let r := (cubeRoot31SignedRows .positive).get i
          r.2.directWindow r.1 p hη k j (fun i => roughAtomScale x (a i ^ j i : ℕ)) = 1 := by
  obtain ⟨Y, hY, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨Y, hY, fun x n hx hLo hHi k hk hSix j a ha hWeight => ?_⟩
  obtain ⟨hn, hScale⟩ := hCentral x n hx hLo hHi
  cases k with
  | zero => have := (mem_Icc.mp hk).1; omega
  | succ d =>
    obtain ⟨short, hShort, hRegion, hCoeff⟩ := cubeRoot31_activePositiveTuple_sorted_region x p n ha hn hScale hWeight
    obtain ⟨r, hr, _, hCoeffRow, hCore⟩ :=
      cubeRoot31_rows_exhaustive_le_six p hSix hShort hRegion hCoeff.ne' η
    have hrPositive : 0 < r.coefficient := hCoeffRow ▸ hCoeff
    have hSigned : (d, r) ∈ cubeRoot31SignedRows .positive := by
      apply List.mem_filter.mpr
      refine ⟨List.mem_flatMap.mpr ⟨d, List.mem_range.mpr (by omega), List.mem_map.mpr ⟨r, hr, rfl⟩⟩, ?_⟩
      simpa using hrPositive
    obtain ⟨i, hi⟩ := List.mem_iff_get.mp hSigned
    refine ⟨i, ?_⟩
    simp only [hi]
    exact r.directWindow_eq_one_of_tuple_core d x p .positive hη (mem_Icc.mp hk).2 j
      (Tuple.sort (fun i => ((a i ^ j i : ℕ) : ℝ))) hn hScale hWeight hCore

/-- Every nonzero summand in the given arities has a table plateau. -/
def CubeRoot31TuplePlateausOn (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    (part : RoughLogPart) (arities : Finset ℕ) (x : Scale) (n : ℕ) : Prop :=
  ∀ k ∈ arities, ∀ j ∈ roughExponents k groupedMaxAtoms, ∀ a ∈ roughAtomTuples x j n,
    (cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) *
      ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)) ≠ 0 →
    ∃ i : Fin (cubeRoot31SignedRows part).length,
      let r := (cubeRoot31SignedRows part).get i
      r.2.directWindow r.1 p hη k j (fun i => roughAtomScale x (a i ^ j i : ℕ)) = 1

/-- Every nonzero summand of the selected sign coefficient has a table plateau. -/
def CubeRoot31TuplePlateaus (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    (part : RoughLogPart) (x : Scale) (n : ℕ) : Prop :=
  CubeRoot31TuplePlateausOn p hη part (Icc 1 groupedMaxAtoms) x n
/-- Every nonempty region with positive multiplier has at most 25 atoms. -/
private theorem positiveRegion_arity_le_25 (p : CubeRootParameters .saving31Over200) {k : ℕ}
    {short : Finset (Finset (Fin k))} (hShort : short ∈ cubeRootBlockPatterns k)
    {θ : Fin k → ℝ} (hRegion : θ ∈ cubeRootClosedRegion p short)
    (hCoeff : 0 < cubeRootPatternMultiplier short) : k ≤ 25 := by
  have hk := cubeRoot31_region_card_le_26 p ⟨θ, hRegion⟩
  by_contra! hLarge
  have h26 : k = 26 := by omega
  subst k
  have hExists : ∃ r, r ∈ cubeRoot31MarkRows 26 := ⟨_, List.mem_cons_self⟩
  obtain ⟨r, hr⟩ := hExists
  rw [cubeRoot31_region26_pattern p hr hShort hRegion, cubeRoot31_region26_multiplier hr] at hCoeff
  have hNeg : r.coefficient < 0 := by
    simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
    subst r
    decide +kernel
  omega

/-- At central frequencies it suffices to verify positive plateaus in arities seven through 25. -/
theorem eventually_cubeRoot31_positiveTuplePlateaus_of_middle (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X →
      CubeRoot31TuplePlateausOn p hη .positive (Icc 7 25) x n → CubeRoot31TuplePlateaus p hη .positive x n := by
  obtain ⟨Y, hY, hSmall⟩ := eventually_cubeRoot31_positiveTuples_plateau_le_six p hη
  obtain ⟨Z, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨max Y Z, hY.trans (le_max_left _ _), fun x n hx hLo hHi hMiddle k hk j hj a ha hNZ => ?_⟩
  have hWeight := left_ne_zero_of_mul hNZ
  by_cases hSix : k ≤ 6
  · exact hSmall x n ((le_max_left _ _).trans hx) hLo hHi hk hSix ha hWeight
  obtain ⟨hn, hScale⟩ := hCentral x n ((le_max_right _ _).trans hx) hLo hHi
  obtain ⟨short, hShort, hRegion, hCoeff⟩ := cubeRoot31_activePositiveTuple_sorted_region x p n ha hn hScale hWeight
  exact hMiddle k (mem_Icc.mpr ⟨by omega, positiveRegion_arity_le_25 p hShort hRegion hCoeff⟩) j hj a ha hNZ
/-- The boundary coefficient vanishes when every contributing tuple lies on a row-window plateau. -/
theorem CubeRoot31RowMarks.boundaryCoefficient_eq_zero_of_tuple_plateaus (W : CubeRoot31RowMarks p hη part)
    (x : Scale) (n : ℕ) (h : CubeRoot31TuplePlateaus p hη part x n) :
    cubeRootWindowCoefficient x p part W.side.boundary n = 0 := by
  unfold cubeRootWindowCoefficient
  refine sum_eq_zero (fun k hk => sum_eq_zero (fun j hj => sum_eq_zero fun a ha => ?_))
  by_cases hNonzero : (cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) *
    ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)) ≠ 0
  · rw [(W.side_boundary_eq_zero_iff k j _).mpr (h k hk j hj a ha hNonzero), mul_zero]
  · rw [not_ne_iff.mp hNonzero, zero_mul]

/-- When the boundary has zero coefficient, the direct windows account for
the entire positive coefficient of that frequency. -/
theorem CubeRoot31RowMarks.total_positive_of_boundary_zero (W : CubeRoot31RowMarks p hη .positive)
    (x : Scale) (n : ℕ) (hBoundary : cubeRootWindowCoefficient x p .positive W.side.boundary n = 0)
    (hCover : ∀ i ∈ W.side.modes, cubeRootWindowCoefficient x p .positive (W.side.window i) n ≤
      cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n) :
    cubeRootPartCoefficient x p .positive n ≤
      ∑ i ∈ W.side.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n := by
  have hPartition := cubeRootWindowCoefficients_sum_boundary_eq x p .positive W.side.modes W.side.window
    W.side.boundary W.side.partition n
  rw [hBoundary, add_zero] at hPartition
  rw [← hPartition]
  exact sum_le_sum hCover

/-- A central squarefree frequency whose nonzero positive summands all meet
the table plateaus is covered by the actual positive marks. -/
theorem CubeRoot31RowMarks.eventually_total_positive_of_tuple_plateaus (W : CubeRoot31RowMarks p hη .positive) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X →
      Squarefree n → CubeRoot31TuplePlateaus p hη .positive x n →
      cubeRootPartCoefficient x p .positive n ≤
        ∑ i ∈ W.side.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n := by
  obtain ⟨Y, hY, hCover⟩ := W.side_covers
  refine ⟨Y, hY, fun x n hx hLo hHi hSq h => ?_⟩
  exact W.total_positive_of_boundary_zero x n (W.boundaryCoefficient_eq_zero_of_tuple_plateaus x n h)
    (hCover x n hx hLo hHi hSq)

/-- The central positive cover follows from the plateau condition on arities seven through 25. -/
theorem CubeRoot31RowMarks.eventually_total_positive_of_middle_tuple_plateaus
    (W : CubeRoot31RowMarks p hη .positive) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X →
      Squarefree n → CubeRoot31TuplePlateausOn p hη .positive (Icc 7 25) x n →
      cubeRootPartCoefficient x p .positive n ≤
        ∑ i ∈ W.side.modes, cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n := by
  obtain ⟨Y, hY, hCover⟩ := W.eventually_total_positive_of_tuple_plateaus
  obtain ⟨Z, _, hPlateau⟩ := eventually_cubeRoot31_positiveTuplePlateaus_of_middle p hη
  refine ⟨max Y Z, hY.trans (le_max_left _ _), fun x n hx hLo hHi hSq h => ?_⟩
  exact hCover x n ((le_max_left _ _).trans hx) hLo hHi hSq
    (hPlateau x n ((le_max_right _ _).trans hx) hLo hHi h)

end LeanGoldbach
