/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 125. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 125, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 242771558400000000000000000), (mkRat 62748517 242771558400000000000000000), (mkRat 62748517 69363302400000000000000000), (mkRat 815730721 693633024000000000000000000), (mkRat (-62748517) 104044953600000000000000000), (mkRat 62748517 474166067200000000000000000), (mkRat (-62748517) 449209958400000000000000000), (mkRat 62748517 237817036800000000000000000), (mkRat 62748517 198180864000000000000000000), (mkRat (-62748517) 418381824000000000000000000), (mkRat 815730721 1981808640000000000000000000), (mkRat (-815730721) 4183818240000000000000000000), (mkRat 62748517 336907468800000000000000000), (mkRat (-62748517) 262039142400000000000000000), (mkRat (-62748517) 178362777600000000000000000), (mkRat (-62748517) 198180864000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 125 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 125 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 125 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 2523655553201158122843781077508274551210213490887972277158291980592155174248244135317745610206843166285552228967540165552353105894098149 8268152644448631486830613736190374940830010882037745961138689672273776417871083407786911602177715348897642011473040951301461179645297504487997440000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
