/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 66. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 66, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 3737124864000000000000000000), (mkRat 815730721 3737124864000000000000000000), (mkRat (-815730721) 8719958016000000000000000000), (mkRat (-815730721) 2989699891200000000000000000), (mkRat (-62748517) 124853944320000000000000000), (mkRat 62748517 187280916480000000000000000), (mkRat 62748517 214035333120000000000000000), (mkRat (-815730721) 1712282664960000000000000000), (mkRat 815730721 1141521776640000000000000000), (mkRat 815730721 2717908992000000000000000000), (mkRat (-815730721) 2717908992000000000000000000), (mkRat 815730721 6341787648000000000000000000), (mkRat 815730721 2174327193600000000000000000), (mkRat (-815730721) 1304596316160000000000000000), (mkRat (-815730721) 2113929216000000000000000000), (mkRat 815730721 2113929216000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 66 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 66 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 66 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1250544093323901973531419843689746496809657918506401406437310243646262309480450220943644908429342215088735797 2284184668766640196915657784645058981025219575984028146498008961761414194335317498852415421585670291834153294679244800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
