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
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 9052160000000000000000), (mkRat (-1) 4259840000000000000000), (mkRat 1 6225920000000000000000), (mkRat (-1) 7454720000000000000000), (mkRat (-3) 15841280000000000000000), (mkRat (-9) 104366080000000000000000), (mkRat (-27) 221777920000000000000000), (mkRat 1 2129920000000000000000), (mkRat (-1) 3112960000000000000000), (mkRat 1 3727360000000000000000), (mkRat 9 104366080000000000000000), (mkRat 27 221777920000000000000000), (mkRat (-27) 221777920000000000000000), (mkRat 3 15073280000000000000000), (mkRat (-3) 17899520000000000000000), (mkRat (-3) 12451840000000000000000)]
/-- Every simplex in group 4 of 9-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 6267898734072295791845286033235561070259023203241182491906511654790235236697783149137400541417246059748899294957711 27706201778635151150307395473167487470288789673979844790556525777933011149608958481909017770510154841789542839470945468416000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
