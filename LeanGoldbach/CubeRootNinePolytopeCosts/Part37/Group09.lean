/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 126. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 126, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 1572480000000000000000), (mkRat (-1) 786240000000000000000), (mkRat 1 954720000000000000000), (mkRat 1 604800000000000000000), (mkRat (-1) 604800000000000000000), (mkRat 1 604800000000000000000), (mkRat 1 786240000000000000000), (mkRat (-1) 954720000000000000000), (mkRat (-1) 1697280000000000000000), (mkRat 1 1485120000000000000000), (mkRat 1 1142400000000000000000), (mkRat 1 1697280000000000000000), (mkRat 1 537600000000000000000)]
/-- Every simplex in group 9 of 9-atom row 126 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 126 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 126 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 143326315225316040471790769535793359187780364872335707456333742684311780639836637964588460163 187146342125012628673652787075796730801887872515186329360655038150623589118107726066006282287381504000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
