/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 192. -/

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 192, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 871995801600000000000000000), (mkRat (-62748517) 72666316800000000000000000), (mkRat (-62748517) 145332633600000000000000000), (mkRat (-815730721) 22481141760000000000000000000), (mkRat 815730721 11989942272000000000000000000), (mkRat (-815730721) 9991618560000000000000000000), (mkRat (-815730721) 10191450931200000000000000000), (mkRat (-815730721) 3806330880000000000000000000), (mkRat (-815730721) 7993294848000000000000000000), (mkRat (-815730721) 9059067494400000000000000000), (mkRat 815730721 7411964313600000000000000000), (mkRat 815730721 1903165440000000000000000000), (mkRat (-815730721) 3996647424000000000000000000), (mkRat 815730721 4529533747200000000000000000), (mkRat 62748517 215692083200000000000000000), (mkRat (-62748517) 188730572800000000000000000)]
/-- Every simplex in group 4 of 9-atom row 192 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 192 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 192 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 11381423854474072463811322298607818735106425063960962431807040400624771183139362317450460542297709568564687989481587201086663719601401654364454947301047 83074484194876257146264170235666038930898169360390221811002168953649723859128502063129337301581919941645617656013024911491014910003781579940779068029164228444160000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
