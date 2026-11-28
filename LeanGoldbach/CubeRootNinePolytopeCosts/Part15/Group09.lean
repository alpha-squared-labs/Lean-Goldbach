/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 65. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 65, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 214592716800000000000000000), (mkRat (-62748517) 114449448960000000000000000), (mkRat 62748517 152599265280000000000000000), (mkRat (-815730721) 1525992652800000000000000000), (mkRat 815730721 1109812838400000000000000000), (mkRat (-815730721) 863187763200000000000000000), (mkRat 815730721 647390822400000000000000000)]
/-- Every simplex in group 9 of 9-atom row 65 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 65 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 65 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 1613780708772230044295397239800550622214130942973889482529643033961816742161309445599507738875413843763781128042306510321 2597359850410252225564282080453037644459097750761411339618334593593064096519927524093797798108367887142700398556407524255963545600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
