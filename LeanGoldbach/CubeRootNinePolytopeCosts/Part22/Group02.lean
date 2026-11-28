/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 85. -/

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 39603200000000000000000), (mkRat 9 30464000000000000000000), (mkRat (-9) 28288000000000000000000), (mkRat 27 260915200000000000000000), (mkRat 81 554444800000000000000000), (mkRat 27 57344000000000000000000), (mkRat (-81) 143360000000000000000000), (mkRat (-27) 93184000000000000000000), (mkRat (-81) 198016000000000000000000), (mkRat 81 152320000000000000000000), (mkRat (-81) 141440000000000000000000), (mkRat 27 93184000000000000000000), (mkRat 81 198016000000000000000000), (mkRat (-81) 198016000000000000000000), (mkRat (-81) 152320000000000000000000), (mkRat 81 141440000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 999097695607385372777113862313466155624596326215453733405809073307433676457896117741725983097031 2325329082975139743703365301017902222597116150138589971872636326391916401511072673624747288886755328000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
