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
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 4529848320000000000000000000), (mkRat 815730721 5945425920000000000000000000), (mkRat (-62748517) 495452160000000000000000000), (mkRat (-815730721) 9512681472000000000000000000), (mkRat (-815730721) 3397386240000000000000000000), (mkRat 62748517 283115520000000000000000000), (mkRat (-62748517) 311427072000000000000000000), (mkRat 815730721 16043212800000000000000000000), (mkRat (-815730721) 12834570240000000000000000000), (mkRat (-815730721) 15401484288000000000000000000), (mkRat 815730721 12834570240000000000000000000), (mkRat (-62748517) 1283457024000000000000000000), (mkRat (-815730721) 10267656192000000000000000000), (mkRat (-815730721) 28075622400000000000000000000), (mkRat 815730721 22460497920000000000000000000), (mkRat 815730721 26952597504000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 7189113042292105063763714229216005968316117399504357372647826720488669993130010765258138402240219228357617040051931062552030797485484287 171245639447730656462039270493078966007173468976373055727737542056927080319435426982246221627270421241113372322610919926104261495454242523054080000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
