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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 16660000000000000000000), (mkRat 1 6330800000000000000000), (mkRat (-1) 5064640000000000000000), (mkRat (-1) 3332000000000000000000), (mkRat 1 1675520000000000000000), (mkRat (-1) 1256640000000000000000), (mkRat 1 1142400000000000000000), (mkRat (-1) 2132480000000000000000), (mkRat 1 1630720000000000000000), (mkRat 1 1332800000000000000000), (mkRat 3 5331200000000000000000), (mkRat (-1) 940800000000000000000), (mkRat 1 5691840000000000000000), (mkRat (-1) 4607680000000000000000), (mkRat 1 3455760000000000000000), (mkRat (-1) 3141600000000000000000)]
/-- Every simplex in group 6 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 828847031471613345046265508777099547122152818136898877855680510871198664837010251998648323367904204707605303170074367271795051313 1377056536958604905415714128049348804953850784609975405671011196124280697081139440821499727023984673381305405248928297467357142178333620480000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
