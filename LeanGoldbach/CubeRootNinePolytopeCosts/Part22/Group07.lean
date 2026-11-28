/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 86. -/

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 86, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 232960000000000000000000), (mkRat 243 232960000000000000000000), (mkRat (-27) 35840000000000000000000), (mkRat 27 30464000000000000000000), (mkRat 27 29120000000000000000000), (mkRat (-27) 29120000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 86 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 86 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 86 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 127900415174644656012352497950454315378177146073147978876807433254092434937500222801575596812523 343466183135720244978645072625088849102250162870731155352102904915993630691696149577133784663049728000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
