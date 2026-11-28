/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 85. -/

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 27104000000000000000), (mkRat (-1) 968000000000000000), (mkRat 1 1078000000000000000), (mkRat (-3) 4312000000000000000), (mkRat 3 9856000000000000000), (mkRat 1 616000000000000000), (mkRat (-81) 86240000000000000000), (mkRat 27 34496000000000000000), (mkRat 9 10780000000000000000), (mkRat (-81) 197120000000000000000), (mkRat 27 56320000000000000000), (mkRat 27 78848000000000000000), (mkRat (-1) 2400000000000000000), (mkRat 3 12800000000000000000), (mkRat 1 1680000000000000000), (mkRat (-3) 7280000000000000000)]
/-- Every simplex in group 10 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 5122602229038796596793006847640034966661872361555605036065849135708198393044766103 23437675832886080050739663784587294974004477471580900951788050830982276977203087651328000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
