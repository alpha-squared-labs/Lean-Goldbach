/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 87. -/

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 8-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 206438400000000000000000), (mkRat 62748517 283852800000000000000000), (mkRat (-62748517) 227082240000000000000000), (mkRat 62748517 378470400000000000000000), (mkRat (-62748517) 412876800000000000000000), (mkRat (-62748517) 473088000000000000000000), (mkRat 4826809 40550400000000000000000), (mkRat 4826809 67584000000000000000000), (mkRat (-4826809) 29491200000000000000000), (mkRat 4826809 15482880000000000000000), (mkRat (-4826809) 18923520000000000000000), (mkRat (-4826809) 17694720000000000000000), (mkRat (-4826809) 28385280000000000000000), (mkRat 4826809 34693120000000000000000), (mkRat (-4826809) 74342400000000000000000), (mkRat 62748517 123863040000000000000000)]
/-- Every simplex in group 3 of 8-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 8-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 8-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 4949535892955467911825311265627751163400749586895820226788664128051774356350304120402123507655773197134407423 98662538802438403518651356477539448526920633954898448628161199613711269151305003987356827130516493495366760638447616000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart10
