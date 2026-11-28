/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 90. -/

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 8-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 15366400000000000000), (mkRat 27 39239200000000000000), (mkRat (-9) 22422400000000000000), (mkRat (-81) 364364000000000000000), (mkRat 81 463736000000000000000), (mkRat 81 364364000000000000000), (mkRat (-9) 28028000000000000000), (mkRat 81 89689600000000000000), (mkRat (-81) 81536000000000000000), (mkRat (-27) 44844800000000000000), (mkRat 729 627827200000000000000), (mkRat (-729) 570752000000000000000), (mkRat 81 71344000000000000000), (mkRat 9 7134400000000000000), (mkRat (-9) 7683200000000000000), (mkRat (-27) 30732800000000000000)]
/-- Every simplex in group 5 of 8-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 8-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 8-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 313829334222553830038341117345371964563565642885652854374684390554878591057310147 929006074736689904499563141303836525120530969860167612859598375389134798333247878732800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart11
