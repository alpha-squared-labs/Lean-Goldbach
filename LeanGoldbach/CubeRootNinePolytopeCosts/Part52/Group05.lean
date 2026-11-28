/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 195. -/

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 195, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 7134400000000000000000), (mkRat (-1) 6160000000000000000000), (mkRat 1 2772000000000000000000), (mkRat 3 19712000000000000000000), (mkRat (-3) 25088000000000000000000), (mkRat (-3) 17981600000000000000000), (mkRat 1 6624800000000000000000), (mkRat (-1) 7571200000000000000000), (mkRat 1 6916000000000000000000), (mkRat (-1) 7644000000000000000000), (mkRat 1 6426000000000000000000), (mkRat 1 4914000000000000000000), (mkRat (-1) 4998000000000000000000), (mkRat (-1) 5140800000000000000000), (mkRat (-1) 3931200000000000000000), (mkRat 1 6988800000000000000000)]
/-- Every simplex in group 5 of 9-atom row 195 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 195 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 195 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 9182837422146237907894488900401546686149445159499778004130407225443175297117890392541228488706621867582292071530397667598643652649 131482818834702646121861014037968059216073503536696570647618395050772745664871537612444959191299544121233789161873903019346728623207360000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
