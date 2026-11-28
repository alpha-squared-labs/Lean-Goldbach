/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 61. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 61, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 4267494604800000000000000000), (mkRat 815730721 4042889625600000000000000000), (mkRat 815730721 3567255552000000000000000000), (mkRat (-62748517) 178362777600000000000000000), (mkRat 815730721 2675441664000000000000000000), (mkRat 62748517 133772083200000000000000000), (mkRat 62748517 133772083200000000000000000), (mkRat 815730721 3032167219200000000000000000), (mkRat (-815730721) 2358352281600000000000000000), (mkRat 62748517 178362777600000000000000000), (mkRat (-815730721) 3137863680000000000000000000), (mkRat 815730721 2196504576000000000000000000), (mkRat 815730721 1486356480000000000000000000), (mkRat 815730721 1317902745600000000000000000), (mkRat (-815730721) 3344302080000000000000000000), (mkRat (-62748517) 167215104000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 61 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 61 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 61 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 905619587458513053535923077616330131200226931455329444961778439295466182028243501592100506507705768610539584101153892845744459937362148748229 1985073813530564558402931271302100049727435078400049296434020147576609825874705957852707538234473920184530771290329406471463698570305762542454046720000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
