/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 94. -/

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 289013760000000000000000), (mkRat 62748517 346816512000000000000000), (mkRat (-62748517) 252887040000000000000000), (mkRat (-62748517) 370900992000000000000000), (mkRat 4826809 30908416000000000000000), (mkRat 4826809 28098560000000000000000), (mkRat (-4826809) 24586240000000000000000), (mkRat (-62748517) 224788480000000000000000), (mkRat (-62748517) 269746176000000000000000), (mkRat 62748517 196689920000000000000000), (mkRat 62748517 731566080000000000000000), (mkRat (-62748517) 438939648000000000000000), (mkRat 62748517 307257753600000000000000), (mkRat 62748517 409677004800000000000000), (mkRat (-62748517) 877879296000000000000000), (mkRat 4826809 62705664000000000000000)]
/-- Every simplex in group 3 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 444162144377168682724697748252774158214296130476274043756595761523551147020835985690183642804256625016072659 7281677559158597125951776628799464348314843249594668371062990644395313244060903199572642168529371960534893466746880000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
