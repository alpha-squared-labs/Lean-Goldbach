/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 15232000000000000000000), (mkRat 1 4300800000000000000000), (mkRat (-1) 11468800000000000000000), (mkRat 3 22937600000000000000000), (mkRat (-3) 15841280000000000000000), (mkRat 3 24371200000000000000000), (mkRat (-1) 5734400000000000000000), (mkRat 1 3960320000000000000000), (mkRat (-1) 6092800000000000000000), (mkRat 1 3225600000000000000000), (mkRat (-1) 6451200000000000000000), (mkRat (-3) 7920640000000000000000), (mkRat 1 1523200000000000000000), (mkRat 1 1980160000000000000000), (mkRat (-1) 4950400000000000000000), (mkRat 1 7616000000000000000000)]
/-- Every simplex in group 9 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 262389803546598977654264772963487597522021851158201160409025527576660784006818121274530752591 877961037626764332266527092929250693159228084743448754668173037354715796420064155167807918892728320000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
