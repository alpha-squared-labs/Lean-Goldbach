/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 12 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 50176000000000000000000), (mkRat 27 44800000000000000000000), (mkRat 27 119168000000000000000000), (mkRat (-27) 85120000000000000000000), (mkRat 243 1191680000000000000000000), (mkRat (-27) 148960000000000000000000), (mkRat (-243) 595840000000000000000000), (mkRat 27 74480000000000000000000)]
/-- Every simplex in group 12 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 9848460511099619746454001961000393414429964605480713254384269501891950581273634105530262853 26602845040926164092440377973127905953015922582033713500142634117355758377326615369873904389141948800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
