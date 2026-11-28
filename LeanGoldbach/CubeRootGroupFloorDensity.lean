/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLastRowDensity
import LeanGoldbach.CubeRootPatternCoefficients

/-! Direct row costs from the ordered simplex after shifting the floor by one
window width at each prescribed gap. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach.CubeRoot31MarkRow

/-- Integer floor multiplier at a label, counting the preceding group cuts. -/
def floorIndex (r : CubeRoot31MarkRow) (j : ℕ) : ℕ :=
  1 + ((range j).filter (fun a => a + 1 ∈ r.groupSizes.scanl (· + ·) 0)).card
/-- The mandatory floor increases one step precisely at the end of a group. -/
private theorem floorIndex_succ (r : CubeRoot31MarkRow) {d : ℕ} (a : Fin d) :
    r.floorIndex (a.val+1) = r.floorIndex a + (if a ∈ r.groupEnds d then 1 else 0) := by
  classical
  unfold floorIndex groupEnds
  simp only [mem_filter, mem_univ, true_and, range_add_one, filter_insert]
  split_ifs <;> simp_all [Nat.add_assoc]
/-- Subtracting the cumulative group floors preserves the order of coordinates in the row cell. -/
theorem floorIndex_ordered (r : CubeRoot31MarkRow) {d : ℕ} (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    Monotone (fun i : Fin (d+1) => θ i - (r.floorIndex i : ℝ) * p.width) := by
  apply Fin.monotone_iff_le_succ.mpr
  intro a
  have hMono := (r.cell_subset d p 0 hθ).2.1 (Fin.castSucc_le_succ a)
  have hStep := r.floorIndex_succ a
  change θ a.castSucc - (r.floorIndex a.val : ℝ) * p.width ≤
    θ a.succ - (r.floorIndex (a.val+1) : ℝ) * p.width
  rw [hStep]
  by_cases hCut : a ∈ r.groupEnds d
  · have hg : r.groupSizes ≠ [] := by
      rintro hg
      have ht := (mem_filter.mp hCut).2
      simp [hg] at ht
    have hGap : 0 ≤ cubeRootGroupGap p.width (r.groupEnds d) θ a := by
      rw [cell, ite_eq_right hg] at hθ
      exact hθ.2 a
    simp only [cubeRootGroupGap, ite_eq_left hCut] at hGap
    simp only [ite_eq_left hCut, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    linarith only [hGap]
  · simpa only [ite_eq_right hCut, add_zero] using sub_le_sub_right hMono _
/-- Every coordinate is at least its cumulative mandatory floor. -/
theorem floorIndex_bounds (r : CubeRoot31MarkRow) {d : ℕ} (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) (i : Fin (d+1)) :
    (r.floorIndex i : ℝ) * p.width ≤ θ i := by
  have hMono := r.floorIndex_ordered p hθ (Fin.zero_le i)
  have hFirst := ((r.cell_subset d p 0 hθ).1 0).1
  have hz : r.floorIndex 0 = 1 := by simp [floorIndex]
  change θ (0 : Fin (d+1)) - (r.floorIndex 0 : ℝ) * p.width ≤ θ i - (r.floorIndex i : ℝ) * p.width at hMono
  rw [hz, Nat.cast_one, one_mul] at hMono
  linarith only [hFirst, hMono]

/-- Ordered shifted-simplex envelope with the rational width 7/200. Using
rational arithmetic makes the resulting row tests decidable in the kernel. -/
def floorVolume (r : CubeRoot31MarkRow) (m : ℕ) : ℚ :=
  let floor := fun i : Fin (m+2) => (r.floorIndex i : ℚ) * (7/200)
  (∏ i, (floor i)⁻¹) * (max 0 (1 - ∑ i, floor i) ^ (m+1) /
    (((m+1).factorial : ℚ) * (m+2).factorial))
/-- The translated floor simplex bounds the harmonic integral on the projected row cell. -/
theorem cell_harmonic_le_floorVolume (r : CubeRoot31MarkRow) (m : ℕ)
    (p : CubeRootParameters .saving31Over200) :
    (∫ a in cubeRootSimplexProjection '' r.cell (m+1) p 0, cubeRootSimplexHarmonic 1 a) ≤
      (r.floorVolume m : ℝ) := by
  let floor := fun i : Fin (m+2) => (r.floorIndex i : ℝ) * p.width
  have hW : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hCast : (r.floorVolume m : ℝ) = (∏ i, (floor i)⁻¹) * (max 0 (1 - ∑ i, floor i) ^ (m+1) /
      (((m+1).factorial : ℝ) * (m+2).factorial)) := by
    simp only [floorVolume, floor, hW]
    push_cast
    rfl
  rw [hCast]
  have hp (i) : 0 < floor i := by
    dsimp [floor, floorIndex]
    rw [hW]
    positivity
  by_cases hc : (r.cell (m+1) p 0).Nonempty
  · obtain ⟨θ, hθ⟩ := hc
    have ht := (sum_le_sum fun i _ => r.floorIndex_bounds p hθ i).trans_eq (r.cell_subset _ p 0 hθ).2.2.1
    have hSum : 0 ≤ 1 - ∑ i, floor i := sub_nonneg.mpr ht
    rw [max_eq_right hSum]
    simp_rw [cubeRootSimplexHarmonic_eq]
    exact cubeRootGroupedDirect_harmonic_le (r.cell_compact (m+1) p 0) floor floor hp (fun _ => le_rfl)
      (fun _ h => r.floorIndex_bounds p h) (fun _ h => r.floorIndex_ordered p h)
      (fun _ h => (r.cell_subset _ p 0 h).2.2.1) hSum
  · rw [Set.not_nonempty_iff_eq_empty.mp hc, Set.image_empty, setIntegral_empty]
    positivity

/-- The translated simplex test uses the multiplier of the row itself. -/
def floorPays (r : CubeRoot31MarkRow) : ℕ → Bool
  | 0 => false
  | m+1 => decide (|(r.coefficient : ℚ)| * r.floorVolume m ≤ (r.directUnits : ℚ) / 10^12)

/-- Pass a rational harmonic envelope for a listed closed row to the actual signed window. -/
theorem windowDensity_le_units_of_harmonic (r : CubeRoot31MarkRow) {d : ℕ} (hd : d+1 ≤ groupedMaxAtoms)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (x : Scale) (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) {v : ℚ}
    (hV : 0 ≤ v) (hIntegral : (∫ a in cubeRootSimplexProjection '' r.cell d p 0, cubeRootSimplexHarmonic 1 a) ≤ (v : ℝ))
    (hTest : |(r.coefficient : ℚ)| * v ≤ (r.directUnits : ℚ) / 10^12) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  rw [r.windowDensity_eq_tuple d hd]
  apply (r.directDensity_le_cell d hd x p part hη hu hScale).trans
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))
  by_cases hc : (r.cell d p 0).Nonempty
  · obtain ⟨θ, hθ⟩ := hc
    let C := cubeRootPatternMultiplier (r.pattern (d+1))
    by_cases hz : C = 0
    · change part.multiplier (C : ℝ) * _ ≤ _
      cases part <;> simp [hz, RoughLogPart.multiplier] <;> positivity
    have hR := r.cell_subset d p 0 hθ
    have hSize := (Finset.sum_le_sum (s := univ) (fun i _ => (hR.1 i).1)).trans_eq hR.2.2.1
    have hWidth : p.width = 7/200 := by
      norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
    simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, hWidth] at hSize
    have hSmall : d+1 < 29 := by
      by_contra! hLarge
      have hLarge' : (29 : ℝ) ≤ ((d+1 : ℕ) : ℝ) := by exact_mod_cast hLarge
      linarith only [hSize, hLarge']
    have hMult := r.multiplier_of_closedCellsCover hSmall hr p hCells ⟨θ, hR⟩ hz
    have hBound := Rat.cast_le (K := ℝ) |>.mpr hTest
    push_cast at hBound
    apply (mul_le_mul_of_nonneg_left hIntegral (part.multiplier_nonneg _)).trans
    apply le_trans _ hBound
    apply mul_le_mul_of_nonneg_right _ (by exact_mod_cast hV)
    rw [hMult]
    cases part <;> simp only [RoughLogPart.multiplier, max_le_iff]
    · exact ⟨le_abs_self _, abs_nonneg _⟩
    · exact ⟨neg_le_abs _, abs_nonneg _⟩
  · rw [Set.not_nonempty_iff_eq_empty.mp hc, Set.image_empty, setIntegral_empty, mul_zero]
    positivity
/-- Passing the floor-volume budget gives the row's direct window density bound. -/
theorem windowDensity_le_units_of_floorPays (r : CubeRoot31MarkRow) (d : ℕ) (hd : d+1 ≤ groupedMaxAtoms)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (hPays : r.floorPays d = true) (x : Scale) (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  cases d with
  | zero => exact False.elim (Bool.noConfusion hPays)
  | succ m =>
    apply r.windowDensity_le_units_of_harmonic hd hr x p hCells part hη hu hScale
      (v := r.floorVolume m) _ (r.cell_harmonic_le_floorVolume m p) (of_decide_eq_true hPays)
    unfold floorVolume
    dsimp only
    positivity

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- For arities 22 through 25 every stored row is paid by its floor-volume budget. -/ private theorem floorPays_high_check : ∀ j : Fin 4, (cubeRoot31MarkRows (22+j.val)).all
    (fun r => r.floorPays (21+j.val)) = true := by decide +kernel

/-- Every direct row in arities 22 through 25 costs at most its stored unit
once the closed cells of that arity have been classified. -/
theorem floorPays_of_22_to_25 {r : CubeRoot31MarkRow} {d : ℕ} (hd : d+1 ∈ Icc 22 25)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) : r.floorPays d = true := by
  have hd' := mem_Icc.mp hd
  let j : Fin 4 := ⟨d-21, by omega⟩
  have he : 21+j.val = d := by dsimp [j]; omega
  have hn : 22+j.val = d+1 := by omega
  have h := floorPays_high_check j
  rw [he, hn] at h
  exact List.all_eq_true.mp h r hr

end LeanGoldbach.CubeRoot31MarkRow
