/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 197. -/

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 2491416576000000000000000000), (mkRat 62748517 495452160000000000000000000), (mkRat (-62748517) 743178240000000000000000000), (mkRat 815730721 8918138880000000000000000000), (mkRat (-815730721) 14269022208000000000000000000), (mkRat (-62748517) 330301440000000000000000000), (mkRat 62748517 495452160000000000000000000), (mkRat (-815730721) 5945425920000000000000000000), (mkRat 815730721 9512681472000000000000000000), (mkRat (-815730721) 6794772480000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 296082456209837809537547237869409510014563926801386725443512747857068139329848083842698227799014529519270109373841 8676969396259571089033229781905616165955585359615454651526088513157518614798136933612865935263509379109191166360895881216000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
