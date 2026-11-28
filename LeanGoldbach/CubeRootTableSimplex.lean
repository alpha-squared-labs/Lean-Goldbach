/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellSimplex
import LeanGoldbach.CubeRootLastRowDensity

/-! Direct row bounds from a finite list of checked simplex certificates. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- A row together with its enclosing simplex and the subdivision depth for certifying its direct density. -/
structure CubeRootTableSimplex (d : ℕ) where
  row : CubeRoot31MarkRow
  depth : ℕ
  simplex : CubeRootCellSimplex d

namespace CubeRootTableSimplex

variable {d : ℕ}
/-- Checks that the simplex encloses the row cell and that its density fits the tabulated cost. -/
def valid (s : CubeRootTableSimplex d) : Bool :=
  decide (s.simplex.checkHull s.row) && decide (s.simplex.checkCost s.row s.depth)
/-- A validated table simplex bounds the central direct-window density by the row's stored charge. -/
theorem windowDensity_le_units (s : CubeRootTableSimplex d) (hd : d+1 ≤ groupedMaxAtoms)
    (h : s.valid = true) (hMult : cubeRootPatternMultiplier (s.row.pattern (d+1)) = s.row.coefficient)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (s.row.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((s.row.directUnits : ℝ) / 10^12) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  have hInt := s.simplex.harmonic_le_units _ _ h.1 h.2 p
  rw [s.row.windowDensity_eq_tuple d hd]
  apply (s.row.directDensity_le_cell d hd x p part hη hu hScale).trans
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))
  rw [hMult]
  apply le_trans _ hInt
  apply mul_le_mul_of_nonneg_right
  · cases part <;> simp only [RoughLogPart.multiplier, max_le_iff]
    · exact ⟨le_abs_self _, abs_nonneg _⟩
    · exact ⟨neg_le_abs _, abs_nonneg _⟩
  · apply setIntegral_nonneg ((s.row.cell_compact d p 0).image (continuous_pi fun i : Fin d => continuous_apply i.castSucc)).measurableSet
    rintro a ⟨θ, hθ, rfl⟩
    have hR := s.row.cell_subset d p 0 hθ
    unfold cubeRootSimplexHarmonic
    have he : cubeRootSimplexLift 1 (fun i : Fin d => θ i.castSucc) = θ := cubeRootSimplexLift_projection hR.2.2.1
    rw [he]
    exact prod_nonneg fun i _ => inv_nonneg.mpr ((by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hR.1 i).1)

end CubeRootTableSimplex
end LeanGoldbach
