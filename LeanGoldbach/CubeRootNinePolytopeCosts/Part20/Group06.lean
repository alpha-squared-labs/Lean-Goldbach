/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 78. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 78, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 15600000000000000000000), (mkRat (-1) 6240000000000000000000), (mkRat 1 6240000000000000000000), (mkRat (-1) 14560000000000000000000), (mkRat (-1) 14040000000000000000000), (mkRat 1 5616000000000000000000), (mkRat (-1) 5616000000000000000000), (mkRat 1 13104000000000000000000), (mkRat 9 257600000000000000000000), (mkRat (-27) 644000000000000000000000), (mkRat 9 182000000000000000000000), (mkRat (-3) 72800000000000000000000), (mkRat 3 47320000000000000000000), (mkRat (-1) 18928000000000000000000), (mkRat 1 11232000000000000000000), (mkRat (-1) 4492800000000000000000)]
/-- Every simplex in group 6 of 9-atom row 78 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 78 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 78 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 2764868090224568964738137560897782440051778941203190461909266725414615686822494002844001592040653526551127193 19526337210003012064635894221074519354831630177635225050635441914138636213099857577936034051458400205864086168128000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
