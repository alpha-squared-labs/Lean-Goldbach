/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 68. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 68, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 13312000000000000000000), (mkRat (-3) 5632000000000000000000), (mkRat 3 8704000000000000000000), (mkRat 9 23296000000000000000000), (mkRat (-9) 30464000000000000000000), (mkRat (-9) 11264000000000000000000), (mkRat 9 13312000000000000000000), (mkRat 3 5632000000000000000000), (mkRat 27 73216000000000000000000), (mkRat (-27) 113152000000000000000000), (mkRat (-27) 73216000000000000000000), (mkRat 1 1126400000000000000000), (mkRat (-1) 1331200000000000000000), (mkRat (-1) 1689600000000000000000), (mkRat (-1) 1198080000000000000000), (mkRat 1 1198080000000000000000)]
/-- Every simplex in group 8 of 9-atom row 68 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 68 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 68 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 2914724709654118791248633298894667119504354480812717912916253078241778274888483921041652925178542915796271882780598161 3044250365459102276627094662411830679576432944171731114505937786327780914765873037652875865957563744524318953258411997593600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
