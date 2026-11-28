/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5426400000000000000000), (mkRat 1 7596960000000000000000), (mkRat 1 3998400000000000000000), (mkRat (-1) 4264960000000000000000), (mkRat (-1) 7996800000000000000000), (mkRat 1 6092800000000000000000), (mkRat 1 5809440000000000000000), (mkRat (-1) 6115200000000000000000), (mkRat (-3) 13555360000000000000000), (mkRat 3 9044000000000000000000), (mkRat (-3) 12661600000000000000000), (mkRat 3 10427200000000000000000), (mkRat (-1) 7244160000000000000000), (mkRat 1 5864320000000000000000), (mkRat (-1) 3665200000000000000000), (mkRat (-1) 3731840000000000000000)]
/-- Every simplex in group 4 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 119466325776511625033948682959393696927517095107453667722961820238678025323993961289432104493979446862545930684963506582328470343292811 453000298224510595712748327399182055052122155524294293153019580230595496956666867362819924929960485227644609062653923932661516114624368844493209600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
