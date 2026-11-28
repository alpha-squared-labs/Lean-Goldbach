/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 104. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 2464000000000000000000), (mkRat (-81) 117286400000000000000000), (mkRat 27 41888000000000000000000), (mkRat (-27) 29321600000000000000000), (mkRat (-9) 8377600000000000000000), (mkRat (-27) 41888000000000000000000), (mkRat 3 1724800000000000000000), (mkRat 9 6899200000000000000000), (mkRat (-243) 368614400000000000000000), (mkRat (-729) 1843072000000000000000000), (mkRat (-243) 589783040000000000000000), (mkRat 243 526592000000000000000000), (mkRat (-27) 21683200000000000000000), (mkRat (-81) 108416000000000000000000), (mkRat 27 30976000000000000000000), (mkRat (-27) 47872000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 158852892994211227248741448826585250967780165284062326933306186564761293142721916051490523326614737 189718939066956282615792212008504494404509208055991703368497202152090692075560111598698917298698776541915709440000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
