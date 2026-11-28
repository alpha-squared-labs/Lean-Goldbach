/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 104. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 46076800000000000000000), (mkRat (-81) 230384000000000000000000), (mkRat (-27) 73722880000000000000000), (mkRat 27 65824000000000000000000), (mkRat (-9) 26808320000000000000000), (mkRat 9 26808320000000000000000), (mkRat 9 16755200000000000000000), (mkRat 27 83776000000000000000000), (mkRat (-9) 16755200000000000000000), (mkRat (-3) 2710400000000000000000), (mkRat (-9) 13552000000000000000000), (mkRat 3 3872000000000000000000), (mkRat (-9) 6899200000000000000000), (mkRat (-27) 34496000000000000000000), (mkRat 3 1724800000000000000000), (mkRat 9 8624000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 1155895115498932530258063323752259035115596311750964661441720097060915774854947889576834208774787 1681905488182236548012342305039933461032883050141770419933485834681655071591844960981373380307613267215564800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
