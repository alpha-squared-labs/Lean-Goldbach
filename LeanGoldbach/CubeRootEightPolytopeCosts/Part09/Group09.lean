/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 85. -/

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 45056000000000000000), (mkRat (-9) 63078400000000000000), (mkRat (-81) 108416000000000000000), (mkRat 81 128128000000000000000), (mkRat (-9) 11858000000000000000), (mkRat (-81) 189728000000000000000), (mkRat 9 6776000000000000000), (mkRat 9 11648000000000000000), (mkRat (-3) 3584000000000000000), (mkRat 27 39424000000000000000), (mkRat (-81) 172480000000000000000), (mkRat 27 49280000000000000000), (mkRat 9 10780000000000000000), (mkRat 9 15488000000000000000), (mkRat (-9) 18304000000000000000), (mkRat 1 1694000000000000000)]
/-- Every simplex in group 9 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 1811219434902824148983655769016384893491248412787943910417667948404467307863450813869 8522270788375190651201836055420015925364171520812164004548713993777791810529106189094502400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
