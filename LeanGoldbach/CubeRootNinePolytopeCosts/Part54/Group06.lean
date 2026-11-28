/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 200. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 200, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-129140163) 656015360000000000000000), (mkRat 1162261467 5248122880000000000000000), (mkRat 129140163 596377600000000000000000), (mkRat 129140163 834928640000000000000000), (mkRat 129140163 954204160000000000000000), (mkRat (-1162261467) 8349286400000000000000000), (mkRat 387420489 1640038400000000000000000), (mkRat (-3486784401) 22960537600000000000000000), (mkRat (-3486784401) 20992491520000000000000000), (mkRat 387420489 3816816640000000000000000), (mkRat 14348907 64225280000000000000000), (mkRat 14348907 73400320000000000000000), (mkRat (-43046721) 403701760000000000000000), (mkRat (-129140163) 642252800000000000000000), (mkRat (-387420489) 3229614080000000000000000), (mkRat (-4782969) 32112640000000000000000)]
/-- Every simplex in group 6 of 9-atom row 200 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 200 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 200 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 22573740246844996190367642442930899948188204444199112502673515853408220467643189578282614559843445020659412681 405422902601604597652938762319194545061816474362039311158552278614985067523276432789201706734643573690020795714109440000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
