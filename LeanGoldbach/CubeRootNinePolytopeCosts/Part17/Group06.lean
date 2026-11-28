/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 71. -/

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 71, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 89497600000000000000000), (mkRat 3 7782400000000000000000), (mkRat (-3) 15564800000000000000000), (mkRat 3 15564800000000000000000), (mkRat 9 30617600000000000000000), (mkRat 9 44748800000000000000000), (mkRat (-9) 89497600000000000000000), (mkRat (-3) 7782400000000000000000), (mkRat 3 15564800000000000000000), (mkRat (-3) 15564800000000000000000), (mkRat 3 8372000000000000000000), (mkRat (-3) 8050000000000000000000), (mkRat (-1) 1794000000000000000000), (mkRat (-1) 2622000000000000000000), (mkRat (-1) 3325000000000000000000), (mkRat 3 10925000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 71 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 71 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 71 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 501336255390773777438177052917210252293683143042626149329187490930591582815837995892504707055078714243868395991531458696817 1122360341348407263109083571861272187809587170773375392318867679833307770947006496576321583872172047854677271976563395786378854400000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
