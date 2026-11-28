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
/-- Oriented projected determinants of the simplices in group 6 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 455196672000000000000000), (mkRat 62748517 354041856000000000000000), (mkRat 4826809 39337984000000000000000), (mkRat (-62748517) 354041856000000000000000), (mkRat 62748517 278175744000000000000000), (mkRat (-4826809) 23181312000000000000000), (mkRat (-4826809) 21073920000000000000000), (mkRat 4826809 18439680000000000000000), (mkRat 62748517 168591360000000000000000), (mkRat 62748517 202309632000000000000000), (mkRat (-62748517) 147517440000000000000000), (mkRat 62748517 151732224000000000000000), (mkRat 62748517 202309632000000000000000), (mkRat (-62748517) 216760320000000000000000), (mkRat 62748517 189665280000000000000000), (mkRat (-62748517) 265531392000000000000000)]
/-- Every simplex in group 6 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 279142976860040216643732096958134928447343539108075008676997401712621782930249309730449686865901 3223636716493928344047674824817123402267475903547752978394106430184160981960747625823901833266022318080000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
