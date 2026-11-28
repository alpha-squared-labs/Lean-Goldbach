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
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 74, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 13582046822400000000000000000), (mkRat 815730721 14296891392000000000000000000), (mkRat 815730721 10994990284800000000000000000), (mkRat (-815730721) 9258939187200000000000000000), (mkRat (-815730721) 12254478336000000000000000000), (mkRat 815730721 9803582668800000000000000000), (mkRat (-815730721) 16203143577600000000000000000), (mkRat 815730721 13644752486400000000000000000), (mkRat (-62748517) 802632499200000000000000000), (mkRat 815730721 9029615616000000000000000000), (mkRat (-815730721) 7223692492800000000000000000), (mkRat 62748517 802632499200000000000000000), (mkRat 815730721 7561467002880000000000000000), (mkRat (-815730721) 6367551160320000000000000000), (mkRat 62748517 374561832960000000000000000), (mkRat 815730721 4213820620800000000000000000)]
/-- Every simplex in group 5 of 9-atom row 74 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 74 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 74 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 23053014099135619067945482895724513377572870149684248008167697157174124275674134781662558636433524392344097621900696887730827385185056490016068703890373 123205274678448915404740522607771390354611581074726429504245912780174554443362533106005379992946486353751817961837998713770913596004632632830608519785358355857408000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
