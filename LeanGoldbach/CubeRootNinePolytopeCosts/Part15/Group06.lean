/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 61. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 61, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 167215104000000000000000000), (mkRat (-62748517) 148635648000000000000000000), (mkRat 62748517 167215104000000000000000000), (mkRat (-815730721) 3137863680000000000000000000), (mkRat 815730721 2196504576000000000000000000), (mkRat 815730721 1486356480000000000000000000), (mkRat 62748517 353009664000000000000000000), (mkRat (-62748517) 274563072000000000000000000), (mkRat (-815730721) 7060193280000000000000000000), (mkRat 62748517 188271820800000000000000000), (mkRat (-62748517) 146433638400000000000000000), (mkRat (-815730721) 1317902745600000000000000000), (mkRat 815730721 1317902745600000000000000000)]
/-- Every simplex in group 6 of 9-atom row 61 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 61 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 61 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 3095093560865633017087973683655026327889586694654711893344370118882181231409884259184347909920795804466760192930151623426744774487 7750487771902487268219925884166319321934075966465933263491914602614816582686514788411649482561407466659904578375150894901414941750722560000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
