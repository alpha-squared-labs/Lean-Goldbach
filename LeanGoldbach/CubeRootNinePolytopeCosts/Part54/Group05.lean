/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 199. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 199, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 553280000000000000000), (mkRat 1 711360000000000000000), (mkRat (-1) 766080000000000000000), (mkRat 9 9405760000000000000000), (mkRat 1 1007760000000000000000), (mkRat 1 2134080000000000000000), (mkRat (-1) 1149120000000000000000), (mkRat (-1) 1330560000000000000000), (mkRat 1 2106720000000000000000), (mkRat (-1) 2439360000000000000000), (mkRat (-1) 477360000000000000000), (mkRat 1 1010880000000000000000), (mkRat 1 1088640000000000000000), (mkRat (-1) 1330560000000000000000), (mkRat 1 2439360000000000000000)]
/-- Every simplex in group 5 of 9-atom row 199 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 199 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 199 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 12055632325878457505441075686651392042300496766457663541283282542239494853744488874382768928248180379 39895087609919023614796924562915262361257333052480919342388152237881212813581727517553729317092366557847659078400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
