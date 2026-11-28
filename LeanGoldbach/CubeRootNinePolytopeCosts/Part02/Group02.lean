/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 30. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 30, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 583925760000000000000000000), (mkRat 62748517 908328960000000000000000000), (mkRat 815730721 4671406080000000000000000000), (mkRat (-815730721) 4282122240000000000000000000), (mkRat (-62748517) 61931520000000000000000000), (mkRat 62748517 96337920000000000000000000), (mkRat (-815730721) 674365440000000000000000000), (mkRat 62748517 123863040000000000000000000), (mkRat (-62748517) 192675840000000000000000000), (mkRat (-815730721) 990904320000000000000000000), (mkRat 62748517 111476736000000000000000000), (mkRat (-62748517) 173408256000000000000000000), (mkRat 815730721 1213857792000000000000000000), (mkRat (-815730721) 2023096320000000000000000000), (mkRat (-62748517) 111476736000000000000000000), (mkRat 62748517 173408256000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 30 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 30 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 30 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 53182757312009965756827834042242647468615456529034310167998959550481890196421373276580789814515802637857010157680624634987172924101873781 51270858616827891830682939552054577380446804076175559496276071374327942545826858690439506113033402206650192933080312534693943665321053131898880000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
