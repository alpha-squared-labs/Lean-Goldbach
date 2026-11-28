/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 46. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 46, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 515889561600000000000000000), (mkRat 62748517 458568499200000000000000000), (mkRat (-62748517) 622342963200000000000000000), (mkRat (-62748517) 424850227200000000000000000), (mkRat 62748517 708083712000000000000000000), (mkRat (-62748517) 404619264000000000000000000), (mkRat 62748517 1025035468800000000000000000), (mkRat 62748517 809238528000000000000000000), (mkRat 815730721 8254232985600000000000000000), (mkRat (-815730721) 7337095987200000000000000000), (mkRat 815730721 9957487411200000000000000000), (mkRat (-815730721) 10543221964800000000000000000), (mkRat (-62748517) 1025035468800000000000000000), (mkRat (-62748517) 809238528000000000000000000), (mkRat 62748517 1317902745600000000000000000), (mkRat 815730721 5974492446720000000000000000)]
/-- Every simplex in group 4 of 9-atom row 46 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 46 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 46 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 33031642904070805207950984334378966302823129007829170451686817788919291329267203262980389365099388168727038746983997957210584817618660346429821 209828966753360119201288957688643571007096850315760282706857263969870598509529776186254772767577047676908096757444592051563384884174833780554733379911680000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
