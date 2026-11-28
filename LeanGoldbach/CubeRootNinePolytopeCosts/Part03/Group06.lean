/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 35. -/

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 35, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 59488000000000000000000), (mkRat 3 11897600000000000000000), (mkRat (-3) 20820800000000000000000), (mkRat 9 45760000000000000000000), (mkRat (-3) 9152000000000000000000), (mkRat (-9) 97240000000000000000000), (mkRat 27 130873600000000000000000), (mkRat (-9) 26174720000000000000000), (mkRat 9 45805760000000000000000), (mkRat (-3) 14094080000000000000000), (mkRat (-3) 10067200000000000000000), (mkRat 1 2013440000000000000000), (mkRat (-1) 3523520000000000000000), (mkRat 1 3252480000000000000000), (mkRat (-1) 2956800000000000000000), (mkRat 3 6406400000000000000000)]
/-- Every simplex in group 6 of 9-atom row 35 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 35 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 35 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 2471476163418899089938421727989449136503869688417275229808056052435762244545949423711704181652632374700805505667805448573093 2721613920286133497632308917397675236376596950592606119411688968660117039228065311271744643892493117946467151760934416383035906394163200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart03
