/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowBoundary

/-! Covering the discrete positive coefficient on closed cells, including the
interfaces between the smooth direct windows of adjacent grouped rows. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- Every closed ordered tuple with nonzero multiplier belongs to a listed
cell with its actual pattern and signed coefficient. -/
def CubeRoot31ClosedCellsCover (p : CubeRootParameters .saving31Over200) : Prop :=
  ∀ (d : ℕ) {short : Finset (Finset (Fin (d+1)))}, short ∈ cubeRootBlockPatterns (d+1) →
    ∀ {θ : Fin (d+1) → ℝ}, θ ∈ cubeRootClosedRegion p short → cubeRootPatternMultiplier short ≠ 0 →
      ∃ r ∈ cubeRoot31MarkRows (d+1), short = r.pattern (d+1) ∧
        r.coefficient = cubeRootPatternMultiplier short ∧ θ ∈ r.cell d p 0

/-- Closed-cell classification in a specified range of arities. -/
def CubeRoot31ClosedCellsCoverOn (p : CubeRootParameters .saving31Over200) (arities : Finset ℕ) : Prop :=
  ∀ (d : ℕ), d+1 ∈ arities → ∀ {short : Finset (Finset (Fin (d+1)))}, short ∈ cubeRootBlockPatterns (d+1) →
    ∀ {θ : Fin (d+1) → ℝ}, θ ∈ cubeRootClosedRegion p short → cubeRootPatternMultiplier short ≠ 0 →
      ∃ r ∈ cubeRoot31MarkRows (d+1), short = r.pattern (d+1) ∧
        r.coefficient = cubeRootPatternMultiplier short ∧ θ ∈ r.cell d p 0
/-- Reduce coverage of all closed cells to classification of the intermediate arities. -/
theorem cubeRoot31_closedCellsCover_of_middle (p : CubeRootParameters .saving31Over200)
    (hMiddle : CubeRoot31ClosedCellsCoverOn p (Icc 7 25)) : CubeRoot31ClosedCellsCover p := by
  intro d short hValid θ hRegion hCoeff
  by_cases hSmall : d+1 ≤ 6
  · obtain ⟨r, hr, hPat, hMult, hCell⟩ :=
      cubeRoot31_rows_exhaustive_le_six p hSmall hValid hRegion hCoeff 0
    exact ⟨r, hr, hPat, hMult.symm, hCell⟩
  by_cases hMid : d+1 ≤ 25
  · exact hMiddle d (mem_Icc.mpr ⟨by omega, hMid⟩) hValid hRegion hCoeff
  have hMax := cubeRoot31_region_card_le_26 p ⟨θ, hRegion⟩
  have hd : d = 25 := by omega
  subst d
  obtain ⟨r, hr⟩ : ∃ r, r ∈ cubeRoot31MarkRows 26 := ⟨_, List.mem_cons_self⟩
  have hPat := cubeRoot31_region26_pattern p hr hValid hRegion
  have hCell := cubeRoot31_region26_mem_core p hr hValid hRegion
  refine ⟨r, hr, hPat, hPat ▸ (cubeRoot31_region26_multiplier hr).symm, ?_⟩
  unfold CubeRoot31MarkRow.cell at hCell ⊢
  split_ifs at hCell ⊢ with hg
  · exact hCell
  · exact ⟨hCell.1, fun a => (by norm_num : (0:ℝ) ≤ 1/200).trans (hCell.2 a)⟩
/-- Sort the tuple and divide its coordinates by their sum. -/
private def normalizedOrder {k : ℕ} (a : Fin k → ℝ) : Fin k → ℝ :=
  fun i => a (Tuple.sort a i) / ∑ j, a j
/-- Sorting and normalizing a positively rescaled permutation recovers the original ordered normalized tuple. -/
private theorem normalizedOrder_dilate {k : ℕ} {θ : Fin k → ℝ}
    (hMono : Monotone θ) (hTotal : ∑ i, θ i = 1) (ρ : Equiv.Perm (Fin k)) {s : ℝ} (hs : 0 < s) :
    normalizedOrder ((s • θ) ∘ ρ) = θ := by
  let f := s • θ
  let a := f ∘ ρ
  have hSorted : a ∘ Tuple.sort a = f :=
    Tuple.unique_monotone (σ := (Tuple.sort a).trans ρ) (τ := Equiv.refl _)
      (show Monotone (a ∘ Tuple.sort a) from Tuple.monotone_sort a)
      (show Monotone f from hMono.const_mul hs.le)
  have hSum : ∑ i, a i = s := by
    change (∑ i, f (ρ i)) = s
    rw [Equiv.sum_comp]
    simp only [f, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hTotal, mul_one]
  funext i
  change (a ∘ Tuple.sort a) i / (∑ j, a j) = _
  rw [hSorted, hSum]
  exact mul_div_cancel_left₀ _ hs.ne'

namespace CubeRoot31MarkRow

/-- An auxiliary discrete window. On its entire closed cell use the ordered
pattern window, retaining the smooth direct window everywhere else. -/
def closedWindow (r : CubeRoot31MarkRow) (d : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (k : ℕ) (j : Fin k → ℕ) (a : Fin k → ℝ) : ℝ := by
  classical
  exact if ∃ he : k = d+1, normalizedOrder (a ∘ Fin.cast he.symm) ∈ r.cell d p 0
    then cubeRootOrderedRegionWindow p (r.pattern (d+1)) k j a else r.directWindow d p hη k j a
/-- The closed-cell window lies between its direct window and the window of the ordered region. -/
theorem closedWindow_bounds (r : CubeRoot31MarkRow) (d : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (k : ℕ) (j : Fin k → ℕ) (a : Fin k → ℝ) :
    r.closedWindow d p hη k j a ∈ Set.Icc (r.directWindow d p hη k j a)
      (cubeRootOrderedRegionWindow p (r.pattern (d+1)) k j a) := by
  classical
  have hb := (r.directWindow_bounds d p hη k j a).2
  unfold closedWindow
  split_ifs
  · exact ⟨hb, le_rfl⟩
  · exact ⟨le_rfl, hb⟩
/-- A tuple selected by the closed window belongs to the matching row cell after normalization. -/
theorem closedWindow_selects (r : CubeRoot31MarkRow) (d : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p (r.pattern (d+1)))
    (ρ : Equiv.Perm (Fin (d+1))) (j : Fin (d+1) → ℕ) {s : ℝ} (hs : |s-1| ≤ 1/2)
    (hw : 0 < r.closedWindow d p hη (d+1) j ((s • θ) ∘ ρ)) : θ ∈ r.cell d p 0 := by
  classical
  unfold closedWindow at hw
  split_ifs at hw with hc
  · obtain ⟨he, h⟩ := hc
    change normalizedOrder ((s • θ) ∘ ρ) ∈ _ at h
    rwa [normalizedOrder_dilate hθ.2.1 hθ.2.2.1 ρ (by linarith only [(abs_le.mp hs).1])] at h
  · exact r.directWindow_selects d p hη hθ ρ j hs hw
/-- The closed window equals one on a suitably normalized and permuted point of its row cell. -/
theorem closedWindow_eq_one (r : CubeRoot31MarkRow) (d : ℕ) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (hd : d+1 ≤ groupedMaxAtoms) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    (ρ : Equiv.Perm (Fin (d+1))) (j : Fin (d+1) → ℕ) {s : ℝ} (hs : |s-1| ≤ p.gap/8)
    (hSurvive : cubeRootDeletionProduct p ((s • θ) ∘ ρ) ≠ 0) :
    r.closedWindow d p hη (d+1) j ((s • θ) ∘ ρ) = 1 := by
  classical
  have hR := r.cell_subset d p 0 hθ
  have hScale : 0 < s := by linarith only [(abs_le.mp hs).1, p.gap_lt]
  have hOrder := normalizedOrder_dilate hR.2.1 hR.2.2.1 ρ hScale
  have hMember : normalizedOrder ((s • θ) ∘ ρ) ∈ r.cell d p 0 := by rwa [hOrder]
  unfold closedWindow
  rw [ite_eq_left ⟨rfl, hMember⟩, cubeRootOrderedRegionWindow_same]
  exact cubeRootOrderedPatternWindow_eq_one_of_closedRegion p hd (r.pattern_valid _) hR ρ hs hSurvive

/-- A mark chosen for the closed projection dominates coefficients even on
interfaces, with the same harmonic integral allowance as for a smooth direct window. -/
theorem exists_closedWindow_mark {d : ℕ} (hd : d+1 < 29) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hm : r.markBits ≠ 0) (p : CubeRootParameters .saving31Over200)
    {η ε : ℝ} (hη : 0 < η) (hε : 0 < ε) {V : Set (Fin (r.marks (d+1)).card → ℝ)} (hV : IsOpen V)
    (hInside : cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0 ⊆ V) :
    ∃ w : (Fin (r.marks (d+1)).card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ a, w a ≠ 0 → a ∈ V ∧ (∑ i, a i) < 1 - p.lower) ∧
      (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0,
        ∏ i, (a i)⁻¹) + ε ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2*x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (r.closedWindow d p hη) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootProjectedMarkWeight
            (fun a => part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * w a)) n :=
  eventually_cubeRoot31MarkRow_covers (k := ⟨d+1, hd⟩) hr hm p (r.cell_compact d p 0) (r.cell_subset d p 0)
    (r.closedWindow d p hη) (fun k j a => (r.directWindow_bounds d p hη k j a).1.trans
      (r.closedWindow_bounds d p hη k j a).1) (fun k j a => (r.closedWindow_bounds d p hη k j a).2)
    (by norm_num : (0:ℝ) < 1/2) (fun _ hθ ρ j _ hs h => r.closedWindow_selects d p hη hθ ρ j hs h)
    hV hInside hε
/-- The closed window equals one on the log coordinates of an arithmetic tuple meeting the row hypotheses. -/
theorem closedWindow_eq_one_of_tuple (r : CubeRoot31MarkRow) (d : ℕ)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    (hd : d+1 ≤ groupedMaxAtoms) (j : Fin (d+1) → ℕ) (ρ : Equiv.Perm (Fin (d+1)))
    {t : Fin (d+1) → ℝ} {n : ℝ} (hn : 1 < n)
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    (hWeight : cubeRootPartTupleWeight x p .positive t ≠ 0)
    (hCell : (fun i => Real.log (t (ρ i)) / Real.log n) ∈ r.cell d p 0) :
    r.closedWindow d p hη (d+1) j (fun i => roughAtomScale x (t i)) = 1 := by
  let θ (i : Fin (d+1)) := Real.log (t (ρ i)) / Real.log n
  let s := Real.log n / Real.log x.X
  have hAbsolute : (s • θ) ∘ ρ.symm = fun i => roughAtomScale x (t i) := by
    funext i
    simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, θ, Equiv.apply_symm_apply, s, roughAtomScale]
    field_simp [(Real.log_pos hn).ne']
  rw [← hAbsolute]
  apply r.closedWindow_eq_one d p hη hd hCell ρ.symm j hScale
  rw [hAbsolute]
  intro h
  exact hWeight (by simp [cubeRootPartTupleWeight, h])

end CubeRoot31MarkRow
/-- Closed covering window attached to a positive row of the signed table. -/
def cubeRoot31PositiveClosedWindow (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η)
    (i : Fin (cubeRoot31SignedRows .positive).length) :=
  let a := (cubeRoot31SignedRows .positive).get i
  a.2.closedWindow a.1 p hη

/-- A nonzero positive tuple gives one full unit in the sum of the closed windows. -/
private theorem positiveClosedWindow_sum_ge_one (x : Scale) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (hCells : CubeRoot31ClosedCellsCover p) (n : ℕ) (hn : 1 < (n : ℝ))
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8)
    {k : ℕ} (hk : k ∈ Icc 1 groupedMaxAtoms) {j a : Fin k → ℕ} (ha : a ∈ roughAtomTuples x j n)
    (hWeight : cubeRootPartTupleWeight x p .positive (fun i => (a i ^ j i : ℕ)) ≠ 0) :
    1 ≤ ∑ i, cubeRoot31PositiveClosedWindow p hη i k j (fun l => roughAtomScale x (a l ^ j l : ℕ)) := by
  classical
  cases k with
  | zero => have := (mem_Icc.mp hk).1; omega
  | succ d =>
    obtain ⟨short, hValid, hRegion, hCoeff⟩ := cubeRoot31_activePositiveTuple_sorted_region x p n ha hn hScale hWeight
    obtain ⟨r, hr, _, hMult, hCell⟩ := hCells d hValid hRegion hCoeff.ne'
    have hSigned : (d, r) ∈ cubeRoot31SignedRows .positive := by
      refine List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨d, List.mem_range.mpr ?_, List.mem_map.mpr ⟨r, hr, rfl⟩⟩, ?_⟩
      · have := cubeRoot31_region_card_le_26 p ⟨_, hRegion⟩
        omega
      · simpa only [decide_eq_true_eq, hMult] using hCoeff
    obtain ⟨i, hi⟩ := List.mem_iff_get.mp hSigned
    have hOne : cubeRoot31PositiveClosedWindow p hη i (d+1) j (fun l => roughAtomScale x (a l ^ j l : ℕ)) = 1 := by
      simp only [cubeRoot31PositiveClosedWindow, hi]
      exact r.closedWindow_eq_one_of_tuple d x p hη (mem_Icc.mp hk).2 j
        (Tuple.sort (fun i => ((a i ^ j i : ℕ) : ℝ))) hn hScale hWeight hCell
    rw [← hOne]
    apply single_le_sum (f := fun i => cubeRoot31PositiveClosedWindow p hη i (d+1) j _)
    · intro z _
      let b := (cubeRoot31SignedRows .positive).get z
      exact (b.2.directWindow_bounds b.1 p hη _ _ _).1.trans (b.2.closedWindow_bounds b.1 p hη _ _ _).1
    · exact mem_univ _

/-- Sum the pointwise closed-cell cover over all prime-power factorizations of
the actual frequency. No measure-zero exception is used in this discrete comparison. -/
theorem cubeRoot31_positiveCoefficient_le_closedWindows (x : Scale) (p : CubeRootParameters .saving31Over200)
    {η : ℝ} (hη : 0 < η) (hCells : CubeRoot31ClosedCellsCover p) (n : ℕ) (hn : 1 < (n : ℝ))
    (hScale : |Real.log n / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootPartCoefficient x p .positive n ≤ ∑ i,
      cubeRootWindowCoefficient x p .positive (cubeRoot31PositiveClosedWindow p hη i) n := by
  classical
  rw [← cubeRootWindowCoefficient_sum]
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  refine sum_le_sum fun k hk => sum_le_sum fun j _ => sum_le_sum fun a ha => ?_
  by_cases hWeight : cubeRootPartTupleWeight x p .positive (fun i => (a i ^ j i : ℕ)) = 0
  · simp only [hWeight, zero_mul, le_refl]
  have hProd : ∏ i, ((a i ^ j i : ℕ) : ℝ) = (n : ℝ) := by exact_mod_cast (mem_filter.mp ha).2
  exact mul_le_mul_of_nonneg_left (positiveClosedWindow_sum_ge_one x p hη hCells n hn hScale hk ha hWeight)
    (mul_nonneg (cubeRootPartTupleWeight_nonneg x p .positive _ (hProd ▸ hn.le))
      (prod_nonneg fun i _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _))

/-- The support neighborhood and harmonic tolerance can be specified independently
for each positive row when proving its continuous compensation bound. -/
structure CubeRoot31ProjectionNeighborhood (p : CubeRootParameters .saving31Over200) (d : ℕ)
    (r : CubeRoot31MarkRow) where
  supportSet : Set (Fin (r.marks (d+1)).card → ℝ)
  isOpen : IsOpen supportSet
  contains : cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0 ⊆ supportSet
  tolerance : ℝ
  tolerance_pos : 0 < tolerance

namespace CubeRoot31ProjectionNeighborhood

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {d : ℕ} {r : CubeRoot31MarkRow}
/-- Choose a smooth mark dominating the positive window coefficient on central squarefree integers. -/
theorem exists_mark (U : CubeRoot31ProjectionNeighborhood p d r) (hη : 0 < η)
    (hs : (d,r) ∈ cubeRoot31SignedRows .positive) :
    ∃ M : CubeRoot31RowMark p hη .positive d r,
      (∃ w : (Fin (r.marks (d+1)).card → ℝ) → ℝ, ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
        (∀ a, w a ≠ 0 → a ∈ U.supportSet ∧ (∑ i, a i) < 1 - p.lower) ∧
        (∫ a, w a * ∏ i, (a i)⁻¹) ≤ (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0,
          ∏ i, (a i)⁻¹) + U.tolerance ∧
        M.mark = cubeRootProjectedMarkWeight
          (fun a => RoughLogPart.positive.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * w a)) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2*x.X → Squarefree n → cubeRootWindowCoefficient x p .positive (r.closedWindow d p hη) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent M.mark n := by
  obtain ⟨hd, hr, hSign⟩ := cubeRoot31SignedRows_mem hs
  have hAdm := (cubeRoot31MarkRow_admissible (k := ⟨d+1,hd⟩) hr).2.2
  have hm : r.markBits ≠ 0 := by
    intro h
    obtain ⟨_, he⟩ := ite_eq_left h ▸ hAdm
    change 0 < r.coefficient at hSign
    omega
  obtain ⟨w, hSm, hRange, hSupp, hMass, Y, hY, hCover⟩ := CubeRoot31MarkRow.exists_closedWindow_mark hd hr hm p
    hη U.tolerance_pos U.isOpen U.contains
  let A := RoughLogPart.positive.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
  have hA : 0 ≤ A := RoughLogPart.positive.multiplier_nonneg _
  have hW (a) : A * w a ∈ Set.Icc 0 A :=
    ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
  have hCard := card_pos.mpr (ite_eq_right hm ▸ hAdm).1
  let M : CubeRoot31RowMark p hη .positive d r :=
    ⟨cubeRootProjectedMarkWeight (fun a => A * w a), cubeRootProjectedMarkWeight_nonneg (fun a => (hW a).1),
      .projected _ hCard (contDiff_const.mul hSm) hA (fun a => (abs_of_nonneg (hW a).1).trans_le (hW a).2),
      Y, hY, fun x n hx hLo hHi hSq =>
        (cubeRootWindowCoefficient_le_of_window_le x p .positive
          (fun k j a => (r.closedWindow_bounds d p hη k j a).1) n).trans (hCover x n hx hLo hHi hSq .positive)⟩
  exact ⟨M, ⟨w, hSm, hRange, hSupp, hMass, rfl⟩, Y, hY, fun x n hx hLo hHi hSq => hCover x n hx hLo hHi hSq .positive⟩

end CubeRoot31ProjectionNeighborhood
/-- A family of projection neighborhoods with one member for every positive row. -/
def CubeRoot31PositiveNeighborhoods (p : CubeRootParameters .saving31Over200) :=
  (i : Fin (cubeRoot31SignedRows .positive).length) →
    let a := (cubeRoot31SignedRows .positive).get i
    CubeRoot31ProjectionNeighborhood p a.1 a.2

namespace CubeRoot31PositiveNeighborhoods

variable {p : CubeRootParameters .saving31Over200} {η : ℝ}
/-- Choose the positive row marks supplied by the individual projection neighborhoods. -/
def rowMarks (U : CubeRoot31PositiveNeighborhoods p) (hη : 0 < η) : CubeRoot31RowMarks p hη .positive :=
  fun i => ((U i).exists_mark hη ((cubeRoot31SignedRows .positive).get_mem i)).choose

/-- The same chosen marks used in the density estimates cover the whole positive
coefficient at every central squarefree frequency, including grouped-cell interfaces. -/
theorem total_positive (U : CubeRoot31PositiveNeighborhoods p) (hη : 0 < η) (hCells : CubeRoot31ClosedCellsCover p) :
    ∃ Y : ℝ, ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X → Squarefree n →
      cubeRootPartCoefficient x p .positive n ≤ ∑ i ∈ (U.rowMarks hη).side.modes,
        cubeRootMarkedCoefficient x p p.compensationRoughExponent ((U.rowMarks hη).side.mark i) n := by
  classical
  let rows := cubeRoot31SignedRows .positive
  let W := U.rowMarks hη
  have hEach : ∀ᶠ Y : ℝ in Filter.atTop, ∀ i : Fin rows.length, ∀ (x : Scale) (n : ℕ), Y ≤ x.X →
      x.X / x.log^8 ≤ (n : ℝ) → (n : ℝ) ≤ 2*x.X → Squarefree n →
      cubeRootWindowCoefficient x p .positive (cubeRoot31PositiveClosedWindow p hη i) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (W i).mark n := by
    apply Filter.eventually_all.mpr
    intro i
    obtain ⟨Y, _, hCover⟩ := ((U i).exists_mark hη (rows.get_mem i)).choose_spec.2
    filter_upwards [Filter.eventually_ge_atTop Y] with Z hZ x n hx hLo hHi hSq
    exact hCover x n (hZ.trans hx) hLo hHi hSq
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp hEach
  obtain ⟨Z, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨max Y Z, fun x n hx hLo hHi hSq => ?_⟩
  obtain ⟨hn, hScale⟩ := hCentral x n ((le_max_right _ _).trans hx) hLo hHi
  refine (cubeRoot31_positiveCoefficient_le_closedWindows x p hη hCells n hn hScale).trans ?_
  calc
    _ ≤ ∑ i : Fin rows.length, cubeRootMarkedCoefficient x p p.compensationRoughExponent (W i).mark n :=
      sum_le_sum fun i _ => hY Y le_rfl i x n ((le_max_left _ _).trans hx) hLo hHi hSq
    _ = _ := by
      change _ = ∑ i ∈ range rows.length, cubeRootMarkedCoefficient x p p.compensationRoughExponent (W.side.mark i) n
      rw [← Fin.sum_univ_eq_sum_range (fun i => cubeRootMarkedCoefficient x p p.compensationRoughExponent
        (W.side.mark i) n) rows.length]
      exact sum_congr rfl fun i _ => by rw [W.side_mark_at i]

end CubeRoot31PositiveNeighborhoods

end LeanGoldbach
