/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 32. -/

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 32, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 5632000000000000000000), (mkRat 3 2816000000000000000000), (mkRat (-3) 2816000000000000000000), (mkRat 9 8704000000000000000000), (mkRat (-27) 21760000000000000000000), (mkRat (-9) 11968000000000000000000), (mkRat 1 844800000000000000000), (mkRat 1 1196800000000000000000), (mkRat (-1) 1056000000000000000000), (mkRat (-1) 1496000000000000000000), (mkRat (-9) 12185600000000000000000), (mkRat 27 30464000000000000000000), (mkRat 9 12185600000000000000000), (mkRat (-1) 1740800000000000000000), (mkRat 1 2176000000000000000000), (mkRat 3 3520000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 32 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 32 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 32 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 121514709519873347484350472911915316971837153107878372177469620470823664248372415342688018690147186329977323 73128639014192190750750827251215808990218171611442760268758701856398606045909885694341936577497044547588895549120051200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart03
