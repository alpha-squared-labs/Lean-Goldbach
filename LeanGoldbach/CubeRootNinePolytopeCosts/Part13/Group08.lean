/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 53. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 53, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 13798400000000000000000), (mkRat 9 8780800000000000000000), (mkRat (-9) 12293120000000000000000), (mkRat 9 30732800000000000000000), (mkRat (-9) 33117700000000000000000), (mkRat 9 72858940000000000000000), (mkRat (-9) 50684480000000000000000), (mkRat (-9) 29814400000000000000000), (mkRat 9 21683200000000000000000), (mkRat (-9) 33117700000000000000000), (mkRat 9 72858940000000000000000), (mkRat (-9) 50684480000000000000000), (mkRat 9 29814400000000000000000), (mkRat (-9) 21683200000000000000000)]
/-- Every simplex in group 8 of 9-atom row 53 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 53 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 53 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 346543920751237579856043092527723731053261934724984768705152440678720602948657318112690931972295585912383009238500480603387266439011 622963068004817473842234969678381611626589647690346960483004375118739184310720672935822786297704559235141401600202435085630971419299620882108800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
