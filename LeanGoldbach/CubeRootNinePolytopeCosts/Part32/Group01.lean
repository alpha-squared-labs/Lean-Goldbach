/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 103. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 103, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 222953472000000000000000000), (mkRat (-815730721) 3121348608000000000000000000), (mkRat (-62748517) 167215104000000000000000000), (mkRat 815730721 2006581248000000000000000000), (mkRat 815730721 3121348608000000000000000000), (mkRat (-815730721) 2006581248000000000000000000), (mkRat (-815730721) 3121348608000000000000000000), (mkRat 815730721 2006581248000000000000000000), (mkRat 815730721 3121348608000000000000000000), (mkRat 815730721 1942172467200000000000000000), (mkRat 815730721 1456629350400000000000000000), (mkRat (-815730721) 1664719257600000000000000000), (mkRat 815730721 1664719257600000000000000000), (mkRat (-815730721) 1664719257600000000000000000), (mkRat (-62748517) 208089907200000000000000000), (mkRat 62748517 156067430400000000000000000)]
/-- Every simplex in group 1 of 9-atom row 103 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 103 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 103 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 867149857285355384058004237105668883238593515373133677636993513459551454202886039186112494399711142912973 2336485009420023272922905408743509096543214365720851725734140135525744171812152057942774920170773374374570151116800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
