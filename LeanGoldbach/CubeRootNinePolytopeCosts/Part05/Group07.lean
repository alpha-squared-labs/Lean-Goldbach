/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 213928000000000000000000), (mkRat 3 24640000000000000000000), (mkRat (-3) 16016000000000000000000), (mkRat (-9) 123200000000000000000000), (mkRat 1 8800000000000000000000), (mkRat (-3) 17248000000000000000000), (mkRat 3 11211200000000000000000), (mkRat 9 86240000000000000000000), (mkRat (-1) 6160000000000000000000), (mkRat 1 6160000000000000000000), (mkRat 3 17248000000000000000000), (mkRat (-3) 11211200000000000000000), (mkRat (-9) 86240000000000000000000), (mkRat 1 6160000000000000000000), (mkRat (-1) 6160000000000000000000), (mkRat 1 8800000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 8604212030391041806614129408763133400438794769506372987342066990352028158391359992363847705434326397205345429791155577510948499901 23167765556001300488578076179420066510161299163190928360606920078407846364876819238708367599773270538407553196986076397708018451312898709440000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
