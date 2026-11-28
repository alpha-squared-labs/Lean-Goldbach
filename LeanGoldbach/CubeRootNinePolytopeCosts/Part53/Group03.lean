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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 7530872832000000000000000000), (mkRat 815730721 4303355904000000000000000000), (mkRat (-62748517) 493092864000000000000000000), (mkRat 62748517 448266240000000000000000000), (mkRat (-815730721) 5379194880000000000000000000), (mkRat 815730721 8032931020800000000000000000), (mkRat (-815730721) 5020581888000000000000000000), (mkRat (-62748517) 448266240000000000000000000), (mkRat 815730721 5379194880000000000000000000), (mkRat 62748517 418381824000000000000000000), (mkRat 62748517 711249100800000000000000000), (mkRat (-815730721) 5379194880000000000000000000), (mkRat 815730721 5737807872000000000000000000), (mkRat (-815730721) 3963617280000000000000000000), (mkRat 62748517 330301440000000000000000000), (mkRat 815730721 6341787648000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 20502075408289055238104140289799720755413163389768247266044388956257569736236856603743578263485329181727383208942700290537042938113170649835277597333 339525055713120326797611519215038579718253752919764069019367490703359629325848314218624912504027605783557021666815466281636276961538696866550108564916011008000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
