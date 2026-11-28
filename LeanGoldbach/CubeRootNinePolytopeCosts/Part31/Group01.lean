/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 60569600000000000000000), (mkRat 3 7571200000000000000000), (mkRat (-1) 3494400000000000000000), (mkRat 1 1965600000000000000000), (mkRat 1 3276000000000000000000), (mkRat 1 2096640000000000000000), (mkRat (-1) 1512000000000000000000), (mkRat (-1) 2520000000000000000000), (mkRat (-1) 1680000000000000000000), (mkRat 1 1863680000000000000000), (mkRat 9 37273600000000000000000), (mkRat (-3) 14336000000000000000000), (mkRat 1 1344000000000000000000), (mkRat (-1) 1747200000000000000000), (mkRat 1 3808000000000000000000), (mkRat (-1) 2912000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 2458537965536687482659813424712138618985321507365657089797323535183474678674723741843081012188987629941893 5588256954453509225861220937646268717693836094166395942888903349297299298336298917565015350401709600542647562240000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
