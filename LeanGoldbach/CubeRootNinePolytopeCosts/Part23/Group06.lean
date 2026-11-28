/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 88. -/

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 88, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 63232000000000000000000), (mkRat (-81) 63232000000000000000000), (mkRat (-81) 134368000000000000000000), (mkRat 81 214988800000000000000000), (mkRat (-27) 27664000000000000000000), (mkRat 243 470288000000000000000000), (mkRat (-27) 25292800000000000000000), (mkRat 3 3161600000000000000000), (mkRat 9 12646400000000000000000), (mkRat 9 7072000000000000000000), (mkRat (-9) 11315200000000000000000), (mkRat 27 29120000000000000000000), (mkRat (-243) 495040000000000000000000), (mkRat (-81) 70720000000000000000000), (mkRat (-27) 29120000000000000000000), (mkRat 243 495040000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 88 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 10581480000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 88 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 10581480000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 88 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 30929421271900875786614376693574520023349878605129738588425085473695197151154407017568155371286896262461469740321131 37465670077829135091710940604898332419797086457823864881961899089062017084270442027965947470400368048950256055366023168000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 10581480000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
