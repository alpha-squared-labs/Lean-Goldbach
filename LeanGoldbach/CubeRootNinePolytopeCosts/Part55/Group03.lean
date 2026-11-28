/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 211. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 211, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 81 190400000000000000000000), (mkRat 81 180880000000000000000000), (mkRat (-81) 167960000000000000000000), (mkRat (-81) 99008000000000000000000), (mkRat 3 4710400000000000000000), (mkRat 9 10009600000000000000000), (mkRat (-3) 4352000000000000000000), (mkRat (-27) 27200000000000000000000), (mkRat (-81) 141440000000000000000000), (mkRat (-27) 68000000000000000000000), (mkRat 81 190400000000000000000000), (mkRat (-81) 180880000000000000000000), (mkRat (-81) 167960000000000000000000), (mkRat 243 1274000000000000000000000), (mkRat (-243) 1210300000000000000000000), (mkRat (-27) 50960000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 211 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 211 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 211 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 25505230766640680105478345476514434364838557935276146541847222631542434351518404508496943187300815287085372485504343682548472522959814189066523 102242364181446115862813136600329906327761674819978730052657011544320276340342148675851594541386837572911922851301478011025131200098898153308160000000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
