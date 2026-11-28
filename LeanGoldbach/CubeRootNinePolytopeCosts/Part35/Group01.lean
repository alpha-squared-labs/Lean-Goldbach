/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1218560000000000000000), (mkRat 1 1044480000000000000000), (mkRat 9 15841280000000000000000), (mkRat (-3) 4526080000000000000000), (mkRat 1 1392640000000000000000), (mkRat 1 1556480000000000000000), (mkRat 1 1167360000000000000000), (mkRat (-1) 1556480000000000000000), (mkRat 27 49786880000000000000000), (mkRat (-9) 15319040000000000000000), (mkRat (-9) 17121280000000000000000), (mkRat 3 8560640000000000000000), (mkRat 3 7782400000000000000000), (mkRat 1 2918400000000000000000), (mkRat (-1) 2334720000000000000000), (mkRat (-9) 18636800000000000000000)]
/-- Every simplex in group 1 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 2817829140860139275949527496464544457782978056946135237246801105344702871430569449455241770715815299447963332739197 5107298195790772744155465884457907769935565564911053267074506906916636353328326183817466269316663787197523141904811294720000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
