/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 46. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 46, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 3468165120000000000000000000), (mkRat 815730721 4612659609600000000000000000), (mkRat 815730721 7907416473600000000000000000), (mkRat 815730721 6242697216000000000000000000), (mkRat (-815730721) 4459069440000000000000000000), (mkRat (-815730721) 5930562355200000000000000000), (mkRat 62748517 878601830400000000000000000), (mkRat 62748517 693633024000000000000000000), (mkRat (-62748517) 1129630924800000000000000000), (mkRat 62748517 790741647360000000000000000), (mkRat (-62748517) 615021281280000000000000000), (mkRat (-815730721) 9225319219200000000000000000), (mkRat (-815730721) 7907416473600000000000000000), (mkRat (-815730721) 6242697216000000000000000000), (mkRat 815730721 4459069440000000000000000000), (mkRat 815730721 5930562355200000000000000000)]
/-- Every simplex in group 8 of 9-atom row 46 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 46 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 46 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 248958829487627466114799736332038098668994475527288512475862000841637544226541189922407905138341999286818120041705175664823713 1183326685146875658001410991059924024598830613448430509350500515723128818260547814457805105861621129192986528994995705357980687983968256000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
