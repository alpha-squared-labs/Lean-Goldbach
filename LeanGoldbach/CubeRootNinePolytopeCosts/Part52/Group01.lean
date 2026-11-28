/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 194. -/

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 194, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1162261467 5740134400000000000000000), (mkRat (-1162261467) 1640038400000000000000000), (mkRat (-1162261467) 5330124800000000000000000), (mkRat 1162261467 10660249600000000000000000), (mkRat 129140163 117145600000000000000000), (mkRat (-387420489) 937164800000000000000000), (mkRat 3486784401 12183142400000000000000000), (mkRat (-3486784401) 24366284800000000000000000), (mkRat (-1162261467) 7462174720000000000000000), (mkRat 1162261467 8036188160000000000000000), (mkRat 3486784401 88398069760000000000000000), (mkRat (-1162261467) 2665062400000000000000000), (mkRat 1162261467 2870067200000000000000000), (mkRat 1162261467 5330124800000000000000000), (mkRat (-129140163) 117145600000000000000000), (mkRat (-387420489) 937164800000000000000000)]
/-- Every simplex in group 1 of 9-atom row 194 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 194 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 194 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 15465617256431423794133812827573837878938305178955642518252855436641744328589504676147312012133970784684266868491513243770649 82533452747632572875892953050053475028068408630979289161312777316152546053268006091539307984563616134609846714064087987340296847360000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
