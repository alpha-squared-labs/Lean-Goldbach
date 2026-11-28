/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 12320000000000000000000), (mkRat (-1) 6468000000000000000000), (mkRat 1 10780000000000000000000), (mkRat (-3) 27596800000000000000000), (mkRat 3 19712000000000000000000), (mkRat 1 3449600000000000000000), (mkRat (-3) 17248000000000000000000), (mkRat 1 3696000000000000000000), (mkRat (-1) 3696000000000000000000), (mkRat 3 39424000000000000000000), (mkRat (-3) 28160000000000000000000), (mkRat 1 5280000000000000000000), (mkRat (-27) 394240000000000000000000), (mkRat 27 281600000000000000000000), (mkRat (-3) 17600000000000000000000), (mkRat 1 6517000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 28754520032243939602408187750445397705127138560642641101586752944282478858682946458331222784448320445272327872130029 77890725011448799012721684347457420281973982538980800402654422955802547123505440344762531492178920416093242400463888231599424000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
