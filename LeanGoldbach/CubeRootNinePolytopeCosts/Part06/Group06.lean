/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 41. -/

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 41, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 481579499520000000000000000), (mkRat (-62748517) 541776936960000000000000000), (mkRat 62748517 948109639680000000000000000), (mkRat (-815730721) 6636767477760000000000000000), (mkRat 815730721 8849023303680000000000000000), (mkRat 62748517 285380444160000000000000000), (mkRat (-62748517) 321052999680000000000000000), (mkRat 62748517 361184624640000000000000000), (mkRat (-62748517) 632073093120000000000000000), (mkRat 815730721 4424511651840000000000000000), (mkRat (-815730721) 5899348869120000000000000000), (mkRat 815730721 5899348869120000000000000000)]
/-- Every simplex in group 6 of 9-atom row 41 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 41 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 41 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 525643824485408098686845360485805533504727633146311475723945160471936861149510084329765934939 2385791472131051355173185107989189242947343476353385878002423564595324903799650216533187586330124615680000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart06
