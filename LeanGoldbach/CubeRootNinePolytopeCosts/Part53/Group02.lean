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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 4529848320000000000000000000), (mkRat (-62748517) 452984832000000000000000000), (mkRat (-815730721) 5662310400000000000000000000), (mkRat 815730721 9909043200000000000000000000), (mkRat 62748517 396361728000000000000000000), (mkRat 815730721 5945425920000000000000000000), (mkRat (-62748517) 673814937600000000000000000), (mkRat (-815730721) 6606028800000000000000000000), (mkRat (-62748517) 440401920000000000000000000), (mkRat 62748517 394474291200000000000000000), (mkRat (-62748517) 358612992000000000000000000), (mkRat 62748517 627572736000000000000000000), (mkRat 62748517 1066873651200000000000000000), (mkRat (-62748517) 838257868800000000000000000), (mkRat 815730721 12573868032000000000000000000), (mkRat 815730721 12049396531200000000000000000)]
/-- Every simplex in group 2 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 537692848304335639642348387497383561383755342704485813084805455909589957633997240026276493610478151506599282683131331282279209266089317928962569934251577 11046288821060684241305320356675240592404097121666968303627046761182341087901813822661581218151424851808025685790522834981165375195265883229906688171353634242560000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
