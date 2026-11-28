/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 68. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 68, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 2096640000000000000000), (mkRat (-1) 901120000000000000000), (mkRat 1 1064960000000000000000), (mkRat 1 1351680000000000000000), (mkRat 1 931840000000000000000), (mkRat (-1) 931840000000000000000), (mkRat (-1) 1630720000000000000000), (mkRat 9 6307840000000000000000), (mkRat (-9) 7454720000000000000000), (mkRat (-3) 3153920000000000000000), (mkRat (-1) 4160000000000000000000), (mkRat 1 6400000000000000000000), (mkRat 3 23296000000000000000000), (mkRat (-1) 4659200000000000000000), (mkRat 1 3261440000000000000000), (mkRat (-1) 3261440000000000000000)]
/-- Every simplex in group 9 of 9-atom row 68 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 68 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 68 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 85217952183884628566331746011614824672033309113460577441746805453869291012083815574605668487524715667 75357415739849869887028953983394746989375579880252809958959246419399323331776439953833107535992569949880320000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
