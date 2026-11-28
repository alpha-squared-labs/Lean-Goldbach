/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 198. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 198, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 273322156800000000), (mkRat (-1) 110119464000000000), (mkRat 1 66071678400000000), (mkRat (-1) 124802059200000000), (mkRat 1 141582168000000000), (mkRat 1 105601742400000000), (mkRat (-1) 165945595200000000), (mkRat 1 379304217600000000), (mkRat 1 468552268800000000), (mkRat (-1) 234276134400000000), (mkRat (-1) 50340326400000000), (mkRat (-1) 44047785600000000), (mkRat 1 31462704000000000), (mkRat 1 74542406400000000), (mkRat 1 117138067200000000), (mkRat (-1) 31462704000000000)]
/-- Every simplex in group 3 of 9-atom row 198 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 198 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 198 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 589888024153177425084572624683790194426768819721537258317718001682628245956319369839059718290423702234424580848663684763719358548875 95343991111983216087435932044252148812601599005142290527125193477887487863979561953362834814121324604334258138860727946819294909467218877420512) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
