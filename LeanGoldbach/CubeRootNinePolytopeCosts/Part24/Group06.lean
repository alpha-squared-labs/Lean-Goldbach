/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 91. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 91, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 2888981544960000000000000000), (mkRat (-815730721) 3058921635840000000000000000), (mkRat 815730721 5777963089920000000000000000), (mkRat (-815730721) 1208462868480000000000000000), (mkRat (-815730721) 1812694302720000000000000000), (mkRat 62748517 86318776320000000000000000), (mkRat 62748517 129478164480000000000000000), (mkRat 62748517 314446970880000000000000000), (mkRat (-4826809) 19652935680000000000000000), (mkRat 371293 1637744640000000000000000), (mkRat (-371293) 1910702080000000000000000), (mkRat (-4826809) 15285616640000000000000000)]
/-- Every simplex in group 6 of 9-atom row 91 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 91 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 91 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 851430622948249405674223524755996255958415661866125186537843649157292201517277563961918091002663212160839 3202181703494965994930957809058563049091427171207343088147352408768607648551274284593394129719847827635973163843584000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
