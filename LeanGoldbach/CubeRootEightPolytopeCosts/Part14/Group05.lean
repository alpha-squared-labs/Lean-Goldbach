/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 94. -/

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 325140480000000000000000), (mkRat (-62748517) 284497920000000000000000), (mkRat (-62748517) 1192181760000000000000000), (mkRat 62748517 715309056000000000000000), (mkRat (-62748517) 715309056000000000000000), (mkRat 62748517 455196672000000000000000), (mkRat 4826809 119218176000000000000000), (mkRat (-4826809) 119218176000000000000000), (mkRat (-4826809) 79478784000000000000000), (mkRat 4826809 50577408000000000000000), (mkRat (-62748517) 455196672000000000000000), (mkRat (-4826809) 50577408000000000000000), (mkRat 62748517 1192181760000000000000000), (mkRat (-62748517) 715309056000000000000000), (mkRat 62748517 715309056000000000000000), (mkRat (-62748517) 455196672000000000000000)]
/-- Every simplex in group 5 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 35394323298575698711698692529651907042904190277111790087307169343093402928324138279253957696369654381 1008055783915688278765425843358658794064568098415877748180533913440112290867126063009137857489187577553485824000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
