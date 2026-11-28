/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 55. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 55, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 1040449536000000000000000000), (mkRat (-62748517) 115605504000000000000000000), (mkRat (-815730721) 1486356480000000000000000000), (mkRat 815730721 1857945600000000000000000000), (mkRat 62748517 61656268800000000000000000), (mkRat (-815730721) 1640056750080000000000000000), (mkRat 62748517 117146910720000000000000000), (mkRat 62748517 205007093760000000000000000), (mkRat (-4826809) 14643363840000000000000000), (mkRat 4826809 32947568640000000000000000), (mkRat (-815730721) 1857945600000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 55 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 55 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 55 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 2393874856943864593346518233164798266138566015432818398067661107706784532356373466779299946448853331670245856454538700488807631209 6393238176084296113868567234690879022347663439974942351423124431014619645637598912320970730772217487943334143222430440278117013478440960000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
