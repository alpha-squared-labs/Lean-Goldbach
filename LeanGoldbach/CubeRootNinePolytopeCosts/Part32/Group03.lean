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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-243) 2615008000000000000000000), (mkRat 2187 52300160000000000000000000), (mkRat (-81) 915252800000000000000000), (mkRat 2187 38656640000000000000000000), (mkRat (-2187) 30925312000000000000000000), (mkRat 243 1819136000000000000000000), (mkRat 9 79587200000000000000000), (mkRat (-27) 181913600000000000000000), (mkRat 9 93829120000000000000000), (mkRat 9 111422080000000000000000), (mkRat 27 254679040000000000000000), (mkRat 2187 27059648000000000000000000), (mkRat (-2187) 21647718400000000000000000), (mkRat (-243) 1273395200000000000000000), (mkRat (-243) 2752640000000000000000000), (mkRat 243 2034560000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 495494125172407675117087785700220715771632228522177302778540651923300016766818465307377140893752374074958272603528215963516189 4938253886286572007950384780941805259108736577978037376308709718927021408031882414894502821773289450046195642653936420148362856562715033600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
