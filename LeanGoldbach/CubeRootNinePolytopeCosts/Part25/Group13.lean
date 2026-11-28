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
/-- Oriented projected determinants of the simplices in group 13 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 15178240000000000000000), (mkRat 9 36861440000000000000000), (mkRat (-3) 9215360000000000000000), (mkRat 3 8377600000000000000000), (mkRat (-27) 104720000000000000000000), (mkRat (-27) 123200000000000000000000), (mkRat (-27) 83776000000000000000000), (mkRat (-27) 95200000000000000000000), (mkRat 27 104720000000000000000000), (mkRat 27 123200000000000000000000), (mkRat 27 83776000000000000000000), (mkRat 27 95200000000000000000000)]
/-- Every simplex in group 13 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup13.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 13 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup13.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 13 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup13_valid_and_cost :
    simplexGroup13.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup13.map (·.upper)).sum = (mkRat 289977883097114815652462157790727762159740354535679779611122545823772136838667568691632530294654760965843 1095462309861245910825719484840605780909145814731825455794172402682078357612443244685413252784393597242050260905600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup13 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
