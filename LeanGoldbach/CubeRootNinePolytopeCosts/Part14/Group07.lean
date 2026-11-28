/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 57. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 57, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 23856336000000000), (mkRat 1 12922182000000000), (mkRat 1 51120720000000000), (mkRat 1 8989344000000000), (mkRat 1 13484016000000000), (mkRat 1 93721320000000000), (mkRat (-1) 65604924000000000), (mkRat (-1) 80332560000000000), (mkRat 1 37488528000000000), (mkRat (-1) 20306286000000000), (mkRat 1 30459429000000000), (mkRat (-1) 103093452000000000), (mkRat 1 72165416400000000), (mkRat 1 88365816000000000), (mkRat (-1) 96399072000000000), (mkRat (-1) 61344864000000000)]
/-- Every simplex in group 7 of 9-atom row 57 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 57 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 57 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 61057837983400001448697911133794204282052090631871530989043595609776933052147651635878710086271937163211510492626216405275 1770820291325431342725429853231288009929147954556679368728476622134775224949811407235714121997343814960528344444750692392939791462176) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
