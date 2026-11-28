/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 15 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 17233920000000000000000), (mkRat 1 10053120000000000000000), (mkRat 1 15079680000000000000000), (mkRat (-1) 30159360000000000000000), (mkRat 1 23876160000000000000000), (mkRat (-1) 8796480000000000000000), (mkRat (-1) 15193920000000000000000), (mkRat 3 67020800000000000000000), (mkRat 1 33510400000000000000000), (mkRat (-3) 58643200000000000000000), (mkRat 3 58643200000000000000000), (mkRat (-1) 11995200000000000000000), (mkRat 1 13406400000000000000000), (mkRat (-1) 8796480000000000000000), (mkRat 1 17364480000000000000000), (mkRat (-1) 20106240000000000000000)]
/-- Every simplex in group 15 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup15.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 15 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup15.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 15 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup15_valid_and_cost :
    simplexGroup15.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup15.map (·.upper)).sum = (mkRat 289949759962641644799552195248411000535144564213580637179388888812721797759717746081584019510952300941140830757 7509096604611788213827816393998182155045489819388772754372157255437619881014458451615606891763909780290291582864287835955200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup15 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
