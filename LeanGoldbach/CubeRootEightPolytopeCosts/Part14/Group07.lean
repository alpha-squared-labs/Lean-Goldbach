/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 94. -/

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-4826809) 29503488000000000000000), (mkRat 62748517 265531392000000000000000)]
/-- Every simplex in group 7 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 142125939841625250750960717580020199788195357774464805150826642913263 17047179554752957290546036958010347188160033066022891208980049342714420264960000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
