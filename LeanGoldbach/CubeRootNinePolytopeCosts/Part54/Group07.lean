/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 200. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 200, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 4782969 36700160000000000000000), (mkRat (-14348907) 146800640000000000000000), (mkRat (-43046721) 807403520000000000000000), (mkRat (-43046721) 321126400000000000000000), (mkRat (-387420489) 6459228160000000000000000), (mkRat 387420489 3532390400000000000000000), (mkRat (-129140163) 504627200000000000000000), (mkRat 129140163 504627200000000000000000), (mkRat (-43046721) 321126400000000000000000)]
/-- Every simplex in group 7 of 9-atom row 200 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 200 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 200 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 48001372685262473130719831376031444632557980532852093515369554648716249082523752773858022966939 1953682798211576604562170207368190099288058837141953821651186075292110266951656391166335395242910836326400) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
