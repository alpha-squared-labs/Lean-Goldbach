/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 153. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 153, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1576960000000000000000), (mkRat 1 887040000000000000000), (mkRat 1 806400000000000000000), (mkRat 1 739200000000000000000), (mkRat (-1) 1310400000000000000000), (mkRat 1 1310400000000000000000), (mkRat 1 2580480000000000000000), (mkRat (-1) 2580480000000000000000), (mkRat (-1) 2580480000000000000000), (mkRat 1 1372800000000000000000), (mkRat (-1) 1258400000000000000000), (mkRat (-1) 2230800000000000000000), (mkRat 3 12641200000000000000000), (mkRat 1 950400000000000000000), (mkRat 1 871200000000000000000), (mkRat (-1) 1544400000000000000000)]
/-- Every simplex in group 7 of 9-atom row 153 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 153 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 153 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 1472149174812892466746374430750402610984386539915198491095930788344826909265948897731967135547669854514893 3157581008068202800662617591161038145410803026483571316343054062642606331748863727563555267153931046184775181312000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
