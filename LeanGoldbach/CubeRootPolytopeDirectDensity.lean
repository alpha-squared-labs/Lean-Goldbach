/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex
import LeanGoldbach.CubeRootLastRowDensity

/-! Direct-window bounds for cells covered by certified simplices. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach.CubeRootPolytopeSimplexCertificate
/-- A verified direct polytope certificate pays for the row's actual direct window density. -/
theorem windowDensity_le_units {d : ℕ} (C : CubeRootPolytopeSimplexCertificate d) (hd : d+1 ≤ groupedMaxAtoms)
    (h : C.valid = true) (hMult : cubeRootPatternMultiplier (C.row.pattern (d+1)) = C.row.coefficient)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (C.row.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((C.row.directUnits : ℝ) / 10^12) := by
  rw [C.row.windowDensity_eq_tuple d hd]
  apply (C.row.directDensity_le_cell d hd x p part hη hu hScale).trans
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))
  rw [hMult]
  apply le_trans _ (C.harmonic_le_units h p)
  apply mul_le_mul_of_nonneg_right
  · cases part <;> simp only [RoughLogPart.multiplier, max_le_iff]
    · exact ⟨le_abs_self _, abs_nonneg _⟩
    · exact ⟨neg_le_abs _, abs_nonneg _⟩
  · apply setIntegral_nonneg ((C.row.cell_compact d p 0).image (continuous_pi fun i : Fin d => continuous_apply i.castSucc)).measurableSet
    rintro a ⟨θ, hθ, rfl⟩
    have hR := C.row.cell_subset d p 0 hθ
    change 0 ≤ ∏ i, (cubeRootSimplexLift 1 (cubeRootSimplexProjection θ) i)⁻¹
    rw [cubeRootSimplexLift_projection hR.2.2.1]
    exact prod_nonneg fun i _ => inv_nonneg.mpr ((by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hR.1 i).1)

end LeanGoldbach.CubeRootPolytopeSimplexCertificate
