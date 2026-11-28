/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 90. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 761600000000000000000), (mkRat 1 761600000000000000000), (mkRat (-1) 952000000000000000000), (mkRat 1 1237600000000000000000), (mkRat 3 4188800000000000000000), (mkRat (-3) 5236000000000000000000), (mkRat (-3) 4188800000000000000000), (mkRat 3 6806800000000000000000), (mkRat (-3) 5519360000000000000000), (mkRat 1 1034880000000000000000), (mkRat (-3) 3153920000000000000000), (mkRat 9 17346560000000000000000), (mkRat (-9) 17346560000000000000000)]
/-- Every simplex in group 3 of 9-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 9583152361161421264477749213702502330628089250746426194970450249762384786598767655238009432897385803646470928773261450401 10619519076178915621794774165359309387572016750305170718763272699321843984169302344308031972089308264072201507210266629912378880000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
