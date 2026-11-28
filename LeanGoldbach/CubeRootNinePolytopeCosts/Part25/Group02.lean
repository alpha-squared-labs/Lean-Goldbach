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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 18659200000000000000000), (mkRat (-9) 42649600000000000000000), (mkRat 9 38416000000000000000000), (mkRat 9 46648000000000000000000), (mkRat (-27) 133280000000000000000000), (mkRat (-9) 50646400000000000000000), (mkRat 9 40517120000000000000000), (mkRat 9 26656000000000000000000), (mkRat (-9) 39952640000000000000000), (mkRat 9 57075200000000000000000), (mkRat 3 15366400000000000000000), (mkRat 1 7745920000000000000000), (mkRat (-1) 8153600000000000000000), (mkRat (-9) 54221440000000000000000), (mkRat 3 14268800000000000000000), (mkRat 9 54221440000000000000000)]
/-- Every simplex in group 2 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 127689636298997825022194734071399335408932817557993824797409381298685095422001717384163836593757438512469896723369685842804121 522750694415002629218919198274903449471859388175828887053793264429730150508254625794624770560751714427044084110748304447637109471877120000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
