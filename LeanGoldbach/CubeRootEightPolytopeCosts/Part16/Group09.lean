/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 100. -/

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 8-atom row 100, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 212889600000000000000000), (mkRat (-62748517) 170311680000000000000000), (mkRat (-62748517) 364953600000000000000000), (mkRat (-62748517) 189235200000000000000000), (mkRat 62748517 151388160000000000000000), (mkRat (-62748517) 194641920000000000000000), (mkRat (-62748517) 106444800000000000000000), (mkRat 62748517 85155840000000000000000), (mkRat 62748517 182476800000000000000000), (mkRat (-62748517) 162201600000000000000000), (mkRat 62748517 124185600000000000000000), (mkRat (-62748517) 99348480000000000000000), (mkRat (-62748517) 212889600000000000000000), (mkRat 62748517 189235200000000000000000), (mkRat (-62748517) 378470400000000000000000)]
/-- Every simplex in group 9 of 8-atom row 100 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 8-atom row 100 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 8-atom row 100 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 29480970879182235027401249128986411635908181136718497058197366040134068475950839649 293391840358685277288891074882076684580344040825142219509209215686739163573759309461952921600) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
