/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 42. -/

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 42, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 4390400000000000000000), (mkRat (-9) 10662400000000000000000), (mkRat 3 8780800000000000000000), (mkRat (-9) 8377600000000000000000), (mkRat 3 4188800000000000000000), (mkRat (-9) 16755200000000000000000), (mkRat (-9) 21781760000000000000000), (mkRat 9 21781760000000000000000), (mkRat 9 12544000000000000000000), (mkRat (-9) 14336000000000000000000), (mkRat (-3) 8512000000000000000000), (mkRat 3 7168000000000000000000), (mkRat (-3) 8341760000000000000000), (mkRat 9 23833600000000000000000), (mkRat 27 119168000000000000000000), (mkRat (-27) 100352000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 42 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 42 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 42 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 4809308033309941354885395016299724311859743718780581156992515144847343587009787055257964928611722425917990913569572848232953445982457177 6211767177117986475342930092288053584165769363787342563566477173734849777487007039609218924141996493227933105073966538022238192616756174464594124800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
