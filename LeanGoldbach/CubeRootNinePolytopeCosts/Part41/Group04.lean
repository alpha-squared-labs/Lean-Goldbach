/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 150. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 150, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1152000000000000000000), (mkRat 1 1152000000000000000000), (mkRat 1 1056000000000000000000), (mkRat 1 1872000000000000000000), (mkRat (-1) 1872000000000000000000), (mkRat 1 2496000000000000000000), (mkRat (-1) 1872000000000000000000), (mkRat 1 1872000000000000000000), (mkRat (-1) 2496000000000000000000), (mkRat 1 2304000000000000000000), (mkRat 3 3203200000000000000000), (mkRat 27 54454400000000000000000), (mkRat (-3) 1830400000000000000000), (mkRat (-1) 844800000000000000000), (mkRat (-1) 1152000000000000000000), (mkRat (-1) 2304000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 150 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 150 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 150 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 220381874465372935516782924315456701187439986615070659608955072813676057634832501736832060147888316310259 491929391003898669350483701385471773161021946858722380779554877794789473862973053622215123332574474125106278400000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
