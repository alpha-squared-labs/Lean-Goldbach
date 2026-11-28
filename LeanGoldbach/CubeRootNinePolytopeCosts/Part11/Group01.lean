/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 306544000000000000000000), (mkRat (-81) 963424000000000000000000), (mkRat (-27) 213248000000000000000000), (mkRat 81 670208000000000000000000), (mkRat (-27) 304640000000000000000000), (mkRat 27 152320000000000000000000), (mkRat 243 3411968000000000000000000), (mkRat (-243) 2437120000000000000000000), (mkRat (-27) 360640000000000000000000), (mkRat 81 1133440000000000000000000), (mkRat 27 250880000000000000000000), (mkRat 27 342608000000000000000000), (mkRat (-27) 342608000000000000000000), (mkRat (-27) 238336000000000000000000), (mkRat (-27) 250880000000000000000000), (mkRat 27 238336000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 8822853253218950114410550093357789383334896004657919859029224883935539263548680652556680302061456115228177014574639183726607 41516613408775263712531106736718634744130751845774540963171805711483377524596115456328607984172656032053467634358611040471682520115609600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
