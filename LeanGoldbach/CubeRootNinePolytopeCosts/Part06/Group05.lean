/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 41. -/

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 41, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 15288238080000000000000000000), (mkRat 815730721 17199267840000000000000000000), (mkRat 815730721 19110297600000000000000000000), (mkRat 815730721 12230590464000000000000000000), (mkRat (-815730721) 13759414272000000000000000000), (mkRat 815730721 15479341056000000000000000000), (mkRat (-62748517) 1223059046400000000000000000), (mkRat 62748517 1375941427200000000000000000), (mkRat (-62748517) 1547934105600000000000000000), (mkRat 62748517 2708884684800000000000000000), (mkRat 62748517 489223618560000000000000000), (mkRat (-62748517) 550376570880000000000000000), (mkRat 62748517 619173642240000000000000000), (mkRat (-62748517) 1083553873920000000000000000), (mkRat 815730721 7584877117440000000000000000), (mkRat (-62748517) 428070666240000000000000000)]
/-- Every simplex in group 5 of 9-atom row 41 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 41 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 41 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 1621479660720654347709939569718370555458688866516379078704662079476879034502251057483675164903302414222125431643096290180177 10436944812924498822783323220564154387728205255474497497390285994490698738505649827184971116957995916064329481356324602455217059921920000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart06
