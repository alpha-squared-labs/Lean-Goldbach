/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 105. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 105, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 949506539520000000000000000), (mkRat (-815730721) 2034656870400000000000000000), (mkRat 815730721 1307993702400000000000000000), (mkRat (-815730721) 1307993702400000000000000000), (mkRat (-62748517) 118688317440000000000000000), (mkRat 815730721 1780324761600000000000000000), (mkRat (-815730721) 1144494489600000000000000000), (mkRat 815730721 1144494489600000000000000000), (mkRat (-815730721) 2899386040320000000000000000), (mkRat 62748517 152599265280000000000000000), (mkRat 815730721 2899386040320000000000000000), (mkRat 62748517 152599265280000000000000000), (mkRat (-815730721) 2255078031360000000000000000), (mkRat 815730721 3165021798400000000000000000), (mkRat (-815730721) 9495065395200000000000000000), (mkRat 815730721 7121299046400000000000000000)]
/-- Every simplex in group 1 of 9-atom row 105 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 105 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 105 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 461626110355663444208295042203200445297786962465311236661018068232779961765895732719749885162216966513493614893377642677082950601003549155736581 893720224827248471528887829703196557286373618448030052207834670734904685675814264324349917064717520002945515881162499545412465865335426533236890782400512000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
