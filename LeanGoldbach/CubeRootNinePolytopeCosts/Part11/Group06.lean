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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 167552000000000000000000), (mkRat 81 526592000000000000000000), (mkRat (-27) 239360000000000000000000), (mkRat 27 119680000000000000000000), (mkRat 243 2680832000000000000000000), (mkRat (-243) 1914880000000000000000000), (mkRat 9 34408000000000000000000), (mkRat (-3) 12042800000000000000000), (mkRat 3 8377600000000000000000), (mkRat (-27) 134041600000000000000000), (mkRat (-243) 1261568000000000000000000), (mkRat 243 901120000000000000000000), (mkRat 27 63078400000000000000000), (mkRat (-81) 309760000000000000000000), (mkRat 27 140800000000000000000000), (mkRat (-27) 70400000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 1298036481499656694582775327679132729607559947619582250650390816804322722287266743417156286158299208804074238717329 2641398037032303093177377413563542384955030279045866699485222797065116955156269938959486752608029754280578805479603529627852800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
