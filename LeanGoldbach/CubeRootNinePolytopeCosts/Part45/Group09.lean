/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 164. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 164, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 639221760000000000000000000), (mkRat 62748517 497172480000000000000000000), (mkRat 815730721 6350438400000000000000000000), (mkRat (-815730721) 6016204800000000000000000000), (mkRat 62748517 300810240000000000000000000), (mkRat 815730721 3735552000000000000000000000), (mkRat 815730721 2778316800000000000000000000), (mkRat (-815730721) 4445306880000000000000000000), (mkRat (-815730721) 7938048000000000000000000000), (mkRat 62748517 300810240000000000000000000), (mkRat (-62748517) 233963520000000000000000000), (mkRat 62748517 160432128000000000000000000)]
/-- Every simplex in group 9 of 9-atom row 164 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 164 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 164 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 466010341679812841133786071304883245488381234461520147281034576966854055389781858607873538451244080844610515220218240586282199 4768928527535154941830150907699200910778753619584683816464661805260057719913634692207713036051423358862914609551951599172636272230400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
