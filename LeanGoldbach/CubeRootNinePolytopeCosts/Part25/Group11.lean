/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 12661600000000000000000), (mkRat (-3) 10427200000000000000000), (mkRat (-3) 23514400000000000000000), (mkRat 3 32920160000000000000000), (mkRat 3 17326400000000000000000), (mkRat (-9) 55444480000000000000000), (mkRat (-3) 34652800000000000000000), (mkRat 9 79206400000000000000000), (mkRat 27 164600800000000000000000), (mkRat (-27) 230441120000000000000000), (mkRat 27 194055680000000000000000), (mkRat 9 86632000000000000000000), (mkRat (-27) 198016000000000000000000), (mkRat (-9) 69305600000000000000000), (mkRat 3 10427200000000000000000), (mkRat (-3) 8780800000000000000000)]
/-- Every simplex in group 11 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 134686905333599196487817379626252562913780603112607881961303525196798179335774767743759346570596448266258304663779817104607429 638860943945096546074937999117973735503996774739585530943912381445834849248180772045967861490964812243577195695628658098254185400084480000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
