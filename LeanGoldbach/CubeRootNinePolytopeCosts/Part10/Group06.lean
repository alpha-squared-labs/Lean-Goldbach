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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 46, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 878601830400000000000000000), (mkRat 62748517 615021281280000000000000000), (mkRat (-62748517) 478349885440000000000000000), (mkRat (-815730721) 7175248281600000000000000000), (mkRat (-62748517) 878601830400000000000000000), (mkRat (-62748517) 693633024000000000000000000), (mkRat 62748517 1129630924800000000000000000), (mkRat (-62748517) 790741647360000000000000000), (mkRat 62748517 615021281280000000000000000), (mkRat 815730721 9225319219200000000000000000), (mkRat 62748517 343926374400000000000000000), (mkRat (-62748517) 305712332800000000000000000), (mkRat 62748517 414895308800000000000000000), (mkRat 62748517 283233484800000000000000000), (mkRat (-62748517) 472055808000000000000000000), (mkRat 62748517 269746176000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 46 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 46 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 46 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 52206221750823344295465687604473413787802922648634377452359720366596138944312373862641157642696413653252189996887642173099728685294683359587731 254060190786104992719318455326901781432204819004333586882208219521105752092652739986686245247928505649409982560256010311544792007089262708682629117378560000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
