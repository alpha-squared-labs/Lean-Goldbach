/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 45. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 45, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 2790386565120000000000000000), (mkRat (-815730721) 474753269760000000000000000), (mkRat (-815730721) 712129904640000000000000000), (mkRat 815730721 6991820881920000000000000000), (mkRat (-815730721) 7865798492160000000000000000), (mkRat (-62748517) 776868986880000000000000000), (mkRat 62748517 332943851520000000000000000), (mkRat (-62748517) 285380444160000000000000000), (mkRat 62748517 326149079040000000000000000), (mkRat (-62748517) 253671505920000000000000000)]
/-- Every simplex in group 3 of 9-atom row 45 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 45 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 45 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 49896372282639015088510930146216219219625127639027158205945619725847186810825851080932600238956392467914461 113389947641542264125068433397317453689849778080598828383929250708007830137449123932971964072593049293531480829460480000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
