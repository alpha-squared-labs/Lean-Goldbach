/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 129. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 129, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 387420489 1089536000000000000000000), (mkRat (-3486784401) 2996224000000000000000000), (mkRat 3486784401 5046272000000000000000000), (mkRat (-387420489) 778240000000000000000000), (mkRat (-3486784401) 12615680000000000000000000), (mkRat (-3486784401) 11714560000000000000000000), (mkRat 10460353203 32800768000000000000000000), (mkRat (-3486784401) 5046272000000000000000000), (mkRat (-3486784401) 5857280000000000000000000), (mkRat 10460353203 16400384000000000000000000), (mkRat (-10460353203) 8830976000000000000000000), (mkRat 10460353203 8830976000000000000000000), (mkRat (-1162261467) 3891200000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 129 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 129 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 129 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 3603325042452330398455833256518156149864997252737960310327441630817996736039942696552242410865460257820780843692004093803289957181261879351 9129586244989748207741232673758576126761099554810088274763548413357284877377624320912119225535757785631139038280006317634899160371042160607232000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
