/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 66. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 66, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 4932501504000000000000000000), (mkRat (-815730721) 1691143372800000000000000000), (mkRat 815730721 1014686023680000000000000000)]
/-- Every simplex in group 3 of 9-atom row 66 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 66 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 66 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 10220561245240416663551336878731685552385544629397525974771920534371731471713643 74381899997187328118899253985506838844713271012151424755059506007685563926736505017466880000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
