/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 197. -/

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 373712486400000000000000000), (mkRat 815730721 5979399782400000000000000000), (mkRat 62748517 339738624000000000000000000), (mkRat 815730721 5096079360000000000000000000), (mkRat (-815730721) 8153726976000000000000000000), (mkRat 62748517 452984832000000000000000000), (mkRat 815730721 12706224537600000000000000000), (mkRat (-815730721) 10588520448000000000000000000), (mkRat (-62748517) 794139033600000000000000000), (mkRat (-62748517) 594542592000000000000000000), (mkRat (-815730721) 8918138880000000000000000000), (mkRat 62748517 1010722406400000000000000000), (mkRat 62748517 415236096000000000000000000), (mkRat (-815730721) 3321888768000000000000000000), (mkRat (-62748517) 377487360000000000000000000), (mkRat 62748517 660602880000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 4815161315935125202364599103935375787544624944846483709350737931802212181377796431315610960273844751802115044089530105696158971739123169117 93390378625806068092652429619605959911102537911353776402053013745245567708034619388849266255027916767421984240978620740407077891586092483588653056000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
