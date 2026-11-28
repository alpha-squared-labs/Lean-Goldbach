/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 2853760000000000000000), (mkRat 1 2332400000000000000000), (mkRat 1 8602440000000000000000), (mkRat 1 8192800000000000000000), (mkRat (-1) 4312000000000000000000), (mkRat 3 18326000000000000000000), (mkRat 3 21560000000000000000000), (mkRat (-3) 11662000000000000000000), (mkRat (-1) 3745560000000000000000), (mkRat 1 5350800000000000000000), (mkRat 1 2881200000000000000000), (mkRat 1 3498600000000000000000), (mkRat (-1) 6997200000000000000000), (mkRat 1 5331200000000000000000), (mkRat (-1) 4802000000000000000000), (mkRat (-1) 5831000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 1320859945312734865675103017704579276833260828091866036984797027771311355516554336610990225581114304162504504207499462413809 4625658896670405192699068896999513188468397661925676512225622600238721771393533011144257416611517850833757366253793598382550920323840000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
