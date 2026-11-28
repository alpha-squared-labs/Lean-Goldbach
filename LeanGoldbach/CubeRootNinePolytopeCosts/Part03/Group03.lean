/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 33. -/

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 33, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 762996326400000000000000000), (mkRat (-815730721) 832359628800000000000000000), (mkRat (-815730721) 953745408000000000000000000), (mkRat 815730721 1498742784000000000000000000), (mkRat 815730721 1165303480320000000000000000), (mkRat 815730721 998831554560000000000000000), (mkRat (-62748517) 129478164480000000000000000), (mkRat (-62748517) 157223485440000000000000000), (mkRat (-815730721) 1886681825280000000000000000), (mkRat 62748517 194217246720000000000000000), (mkRat 62748517 235835228160000000000000000), (mkRat 815730721 2830022737920000000000000000), (mkRat 815730721 5660045475840000000000000000), (mkRat (-4826809) 24277155840000000000000000), (mkRat 4826809 29479403520000000000000000), (mkRat (-62748517) 339880181760000000000000000)]
/-- Every simplex in group 3 of 9-atom row 33 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 33 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 33 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 147893552969649596540933700238068689739703170995792975699729193231540653503746730233791832317608043873131583088742809681514843576008330153858083 239372817973436917516832196142280345886020024794762307132167480856165482568416891958362137715426542286289007340576581008221624939904510276733478958530560000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart03
