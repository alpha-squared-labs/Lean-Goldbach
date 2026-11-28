/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLargeRegions
import LeanGoldbach.CubeRootFiveDensity
import LeanGoldbach.CubeRootQuarticUpper

/-! Direct density of the selected smooth windows in the 31/200 table. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach.CubeRoot31MarkRow

/-- The same row window used for discrete coverage is supported on the closed
group cell in the continuous density, including all label orders. -/
theorem directDensity_le_cell (r : CubeRoot31MarkRow) (k : ℕ) (hk : k + 1 ≤ groupedMaxAtoms)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart) {η : ℝ} (hη : 0 < η)
    {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := k) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part (r.directWindow k p hη) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) *
        (part.multiplier (cubeRootPatternMultiplier (r.pattern (k+1)) : ℝ) *
          ∫ a in cubeRootSimplexProjection '' r.cell k p 0, cubeRootSimplexHarmonic 1 a) := by
  let short := r.pattern (k+1)
  let w := r.directWindow k p hη
  refine cubeRootWindowTupleDensity_le_of_simplexCover x p part w (r.contDiff_directWindow k p hη _ _)
    (fun θ => (r.directWindow_bounds k p hη _ _ θ).1) hu hScale (r.cell_compact k p 0)
    (fun θ hθ => (r.cell_subset k p 0 hθ).2.2.1)
    (fun θ hθ i => (by linarith only [p.width_bounds.1] : 0 < p.width).trans_le
      (((r.cell_subset k p 0 hθ).1 i).1)) (part.multiplier_nonneg _) ?_
  intro θ hCoords hSum absolute hSurvive hClose hWin
  have hs : 0 < Real.log u / Real.log x.X :=
    div_pos (Real.log_pos hu) (Real.log_pos (by linarith only [x.two_le]))
  have hW := (r.directWindow_bounds k p hη (k+1) (fun _ => 1) absolute).2
  rw [cubeRootOrderedRegionWindow_same] at hW
  obtain ⟨ρ, hRegion, hMult⟩ := cubeRootOrderedPatternWindow_region p hk hs
    (show absolute = (Real.log u / Real.log x.X) • θ from rfl) hSurvive hClose
    (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum (hWin.trans_le hW)
  have hAbs : (((Real.log u / Real.log x.X) • (θ ∘ ρ)) ∘ ρ.symm) = absolute := by
    funext i
    simp [Function.comp_def, absolute]
  have hCentral : |Real.log u / Real.log x.X - 1| ≤ 1/2 :=
    hScale.trans (by linarith only [p.gap_lt])
  refine ⟨ρ, r.directWindow_selects k p hη hRegion ρ.symm _ hCentral (hAbs ▸ hWin), ?_⟩
  rw [hMult]
  exact mul_le_of_le_one_right (part.multiplier_nonneg _) (hW.trans
    (cubeRootOrderedPatternWindow_le_one p (r.pattern_valid _) _))

/-- Translate all ordered coordinates by the common lower bound w.  The
ordering contributes a second factorial to the volume of the remaining simplex. -/
theorem cell_harmonic_le_uniform (r : CubeRoot31MarkRow) (d : ℕ) (p : CubeRootParameters .saving31Over200)
    (hw : 0 ≤ 1 - (d+2 : ℕ) * p.width) :
    (∫ a in cubeRootSimplexProjection '' r.cell (d+1) p 0, cubeRootSimplexHarmonic 1 a) ≤
      (p.width⁻¹) ^ (d+2) * ((1 - (d+2 : ℕ) * p.width) ^ (d+1) /
        (((d+1).factorial : ℝ) * (d+2).factorial)) := by
  have hW : 0 < p.width := by linarith only [p.width_bounds.1]
  have hSimplex := cubeRootGroupedDirect_harmonic_le (r.cell_compact (d+1) p 0)
    (fun _ => p.width) (fun _ => p.width) (fun _ => hW) (fun _ => le_rfl)
    (fun θ hθ i => ((r.cell_subset _ p 0 hθ).1 i).1)
    (fun θ hθ i j hij => sub_le_sub_right ((r.cell_subset _ p 0 hθ).2.1 hij) _)
    (fun θ hθ => (r.cell_subset _ p 0 hθ).2.2.1) (by simpa [nsmul_eq_mul] using hw)
  rw [show @cubeRootSimplexProjection (d+1) = (fun θ (i : Fin (d+1)) => θ i.castSucc) from rfl]
  simpa only [cubeRootSimplexHarmonic_eq, prod_const, sum_const,
    card_univ, Fintype.card_fin, nsmul_eq_mul] using hSimplex

/-- With the exact negative multiplier of the top row even the uniform
simplex estimate fits in a single 10⁻¹² table unit. -/
theorem last_directDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 25) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .negative (r.directWindow 25 p hη) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10 ^ 12) := by
  have hW : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hVolume := r.cell_harmonic_le_uniform 24 p (by rw [hW]; norm_num)
  have hDensity := r.directDensity_le_cell 25 (by decide) x p .negative hη hu hScale
  have hMult := cubeRoot31_region26_multiplier hr
  change cubeRootPatternMultiplier (r.pattern (25+1)) = r.coefficient at hMult
  rw [hMult] at hDensity
  refine hDensity.trans (mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left hVolume
    (RoughLogPart.negative.multiplier_nonneg _)).trans ?_) (mul_nonneg (Real.exp_nonneg _)
    (Real.smoothTransition.nonneg _)))
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  rw [hW]
  norm_num [RoughLogPart.multiplier, Nat.factorial_succ]

/-- The geometric four-atom bound fits the negative row before rounding. -/
theorem quartic_directDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 3) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .negative (r.directWindow 3 p hη) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10 ^ 12) := by
  have h := cubeRootQuartic31_window_direct_upper x p (r.directWindow 3 p hη)
    (r.contDiff_directWindow 3 p hη _ _) (fun θ => ?_) hu hScale
  · have hCap : r.directUnits = 161727572994 := by
      simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
      subst r
      rfl
    rw [mul_comm (323 / 2000 : ℝ)] at h
    exact h.trans (mul_le_mul_of_nonneg_left (by rw [hCap]; norm_num)
      (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))
  · have hBounds := r.directWindow_bounds 3 p hη 4 (fun _ => 1) θ
    exact ⟨hBounds.1, hBounds.2.trans ((cubeRootOrderedRegionWindow_same p _ _ _).trans_le
      (cubeRootOrderedPatternWindow_le_one p (r.pattern_valid 4) _))⟩
/-- Checks each ungrouped five-atom row against the six short-subset patterns and their tabulated direct charges. -/
private theorem fiveRow_caps : (cubeRoot31MarkRows 5).all (fun r =>
    decide (r.groupSizes = []) && (List.finRange 6).any (fun s =>
      r.pattern 5 == cubeRootFiveShort s && 100 * r.directUnits == cubeRootFiveDirectUnits s)) = true := by
  decide +kernel

/-- The five positive rows of the numerical table bound the actual smooth
direct density with exactly the stored units, before the smoothing allowance. -/
theorem five_directDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 5)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := 4) (fun _ => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p .positive (r.directWindow 4 p hη) (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10 ^ 12) := by
  have h := List.all_eq_true.mp fiveRow_caps r hr
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨hg, s, _, hPattern, hUnits⟩ := h
  have hDensity := r.directDensity_le_cell 4 (by decide) x p .positive hη hu hScale
  change _ ≤ _ * (RoughLogPart.positive.multiplier (cubeRootPatternMultiplier (r.pattern 5) : ℝ) *
    ∫ a in cubeRootSimplexProjection '' r.cell 4 p 0, cubeRootSimplexHarmonic 1 a) at hDensity
  have hCell : r.cell 4 p 0 = cubeRootFiveRegionHull s := by
    simpa only [cell, hg, ite_true, hPattern] using cubeRootFiveRegion_eq_hull p s
  have hPos : ∀ s, 0 ≤ cubeRootFiveCoefficient s := by decide +kernel
  rw [hPattern, cubeRootFivePatternMultiplier, RoughLogPart.multiplier,
    max_eq_left (by exact_mod_cast hPos s), hCell] at hDensity
  refine hDensity.trans (mul_le_mul_of_nonneg_left ?_ (mul_nonneg (Real.exp_nonneg _)
    (Real.smoothTransition.nonneg _)))
  refine (cubeRootFive_hull_direct_upper s).trans_eq ?_
  rw [← hUnits]
  push_cast
  ring

end LeanGoldbach.CubeRoot31MarkRow
