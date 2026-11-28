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
/-- Oriented projected determinants of the simplices in group 7 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1920000000000000000), (mkRat 1 1344000000000000000), (mkRat (-1) 1848000000000000000), (mkRat 1 1232000000000000000), (mkRat (-3) 9856000000000000000), (mkRat 1 4928000000000000000), (mkRat 3 7168000000000000000), (mkRat (-1) 2867200000000000000), (mkRat (-1) 5824000000000000000), (mkRat 1 4659200000000000000), (mkRat 27 98560000000000000000), (mkRat (-9) 49280000000000000000), (mkRat (-3) 8960000000000000000), (mkRat (-27) 50176000000000000000), (mkRat 9 20070400000000000000), (mkRat 3 6272000000000000000)]
/-- Every simplex in group 7 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 1129030228618289576463638286898767257197284205104004900818557738394359379107686799 8050205904786490159010253974379840781825753452188902219572645489065239757975128672665600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
