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
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 74, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 140460687360000000000000000), (mkRat (-62748517) 160526499840000000000000000), (mkRat 62748517 124853944320000000000000000), (mkRat (-815730721) 5881141002240000000000000000), (mkRat 815730721 4952539791360000000000000000), (mkRat (-62748517) 291325870080000000000000000), (mkRat (-62748517) 124853944320000000000000000), (mkRat (-62748517) 124853944320000000000000000)]
/-- Every simplex in group 7 of 9-atom row 74 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 74 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 74 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 218867990929736575614766837045723467252939796611546042339947584351210578740228459226980481525665126111792814874919 647664842244479701788915550197771374161205066848337783719842413620495081507441490149583687442520940573129643877849387499520000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
