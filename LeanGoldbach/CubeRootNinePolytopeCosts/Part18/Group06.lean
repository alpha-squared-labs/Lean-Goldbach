/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 74. -/

namespace LeanGoldbach.CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 74, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 3371056496640000000000000000), (mkRat 62748517 374561832960000000000000000), (mkRat (-62748517) 187280916480000000000000000), (mkRat 62748517 140460687360000000000000000), (mkRat (-815730721) 6616283627520000000000000000), (mkRat 815730721 5571607265280000000000000000), (mkRat (-62748517) 327741603840000000000000000), (mkRat (-62748517) 140460687360000000000000000), (mkRat 815730721 6616283627520000000000000000), (mkRat (-815730721) 5571607265280000000000000000), (mkRat 62748517 327741603840000000000000000), (mkRat 62748517 140460687360000000000000000), (mkRat 815730721 4213820620800000000000000000), (mkRat (-815730721) 3371056496640000000000000000), (mkRat 62748517 374561832960000000000000000), (mkRat (-62748517) 187280916480000000000000000)]
/-- Every simplex in group 6 of 9-atom row 74 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 74 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 74 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 1273346181110801680262599099061403022063474968381825692465286907681962671142140002051804640673164599030212135306706281362952049 2670727512970184657384887426063405536882256558191088864008135667783358875468901166452981177387922283707380911740581291593021146753269760000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
