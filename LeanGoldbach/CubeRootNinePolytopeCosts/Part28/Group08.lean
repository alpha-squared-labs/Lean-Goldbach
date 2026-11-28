/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 24371200000000000000000), (mkRat (-1) 6289920000000000000000), (mkRat 1 8225280000000000000000), (mkRat 1 27417600000000000000000), (mkRat 1 7862400000000000000000), (mkRat (-1) 10281600000000000000000), (mkRat (-1) 34272000000000000000000), (mkRat (-1) 5569200000000000000000), (mkRat 3 15841280000000000000000), (mkRat (-1) 3046400000000000000000), (mkRat (-1) 3960320000000000000000), (mkRat 1 4455360000000000000000), (mkRat 9 63365120000000000000000), (mkRat (-9) 97484800000000000000000), (mkRat 3 22937600000000000000000), (mkRat (-1) 5376000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 12227165810558083969431019247152680412878956514412777331177048671501730415495463838243311975606801147451 68074012433787741736489244653088100366514753095893867381130815287117349226870904200664917186128733384379760640000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
