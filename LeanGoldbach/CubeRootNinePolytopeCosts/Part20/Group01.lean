/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 77. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 77, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 36763435008000000000000000000), (mkRat (-815730721) 40848261120000000000000000000), (mkRat (-815730721) 51468809011200000000000000000), (mkRat (-815730721) 9803582668800000000000000000), (mkRat 815730721 12254478336000000000000000000), (mkRat 815730721 15250017484800000000000000000), (mkRat 815730721 12962514862080000000000000000), (mkRat 815730721 13725015736320000000000000000), (mkRat 815730721 10915801989120000000000000000), (mkRat (-815730721) 11557907988480000000000000000), (mkRat (-815730721) 4127824281600000000000000000), (mkRat 815730721 5159780352000000000000000000), (mkRat 815730721 3210529996800000000000000000), (mkRat (-815730721) 5618427494400000000000000000), (mkRat (-815730721) 2996494663680000000000000000), (mkRat (-815730721) 9702935101440000000000000000)]
/-- Every simplex in group 1 of 9-atom row 77 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 77 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 77 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 625490358923710066625258157103385473941219016060555640526656227803465167910171638327339362456529390752261001363644008603364837930793686018143076999 4031916632993228014241616639938098831975513912618257856079872356043762936729586273913268872800549640193894432809891146698149714940848932220755775745016463360000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
