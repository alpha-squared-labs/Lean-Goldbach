/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 82001920000000000000000), (mkRat (-1) 1146880000000000000000), (mkRat 3 10895360000000000000000), (mkRat (-27) 239697920000000000000000), (mkRat (-1) 537600000000000000000), (mkRat 1 1075200000000000000000)]
/-- Every simplex in group 11 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 5122210219681540703720804656036744300143341416456826383010334645880012052601812764562328437 16194956978358761028829208155784678999583418717173500829657315935652567106278185395341399455367168000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
