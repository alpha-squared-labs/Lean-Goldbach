/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 4139520000000000000000), (mkRat (-1) 5268480000000000000000), (mkRat 1 6256320000000000000000), (mkRat 1 4139520000000000000000), (mkRat (-1) 3494400000000000000000), (mkRat 1 3261440000000000000000), (mkRat 1 2956800000000000000000), (mkRat (-1) 2956800000000000000000), (mkRat 1 12364800000000000000000), (mkRat (-1) 7341600000000000000000), (mkRat (-1) 15014400000000000000000), (mkRat (-1) 11289600000000000000000), (mkRat 1 13406400000000000000000), (mkRat 1 13708800000000000000000), (mkRat 1 11010560000000000000000), (mkRat (-1) 10053120000000000000000)]
/-- Every simplex in group 2 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 3695040834096201251294078125558839578875371763237334315154128912094636320352307719426453590593778204712138578067835891899882358873414288430621 35614441416627520939661748780947343045361341794308969923339517940546422810135086901954540171813202541184021125763735580741615558253219953260622509389312000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
