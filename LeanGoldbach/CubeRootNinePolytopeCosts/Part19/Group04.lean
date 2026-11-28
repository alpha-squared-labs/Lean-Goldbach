/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 76. -/

namespace LeanGoldbach.CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 76, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 1361360000000000000000000), (mkRat (-729) 5445440000000000000000000), (mkRat 243 1281280000000000000000000), (mkRat 243 1237600000000000000000000), (mkRat (-243) 1237600000000000000000000), (mkRat (-81) 291200000000000000000000), (mkRat (-27) 98560000000000000000000), (mkRat 9 22400000000000000000000), (mkRat (-81) 633080000000000000000000), (mkRat 243 1989680000000000000000000), (mkRat (-729) 7958720000000000000000000), (mkRat 81 468160000000000000000000), (mkRat 3 9856000000000000000000), (mkRat (-1) 2240000000000000000000), (mkRat (-9) 46816000000000000000000), (mkRat (-3) 7884800000000000000000)]
/-- Every simplex in group 4 of 9-atom row 76 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 76 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 76 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 1224648544354397596500309428344784980916320373392996475762158660757345478705910851704852246268121629005953165609789335682039 2665452292324869721491762221675645877126111802699217446025021885929621431224061468318830813403356433696185006656311090575426404416000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart19
