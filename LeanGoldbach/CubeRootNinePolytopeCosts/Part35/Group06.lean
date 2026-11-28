/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 14909440000000000000000), (mkRat (-27) 74547200000000000000000), (mkRat 81 573440000000000000000000), (mkRat (-81) 680960000000000000000000), (mkRat (-27) 114688000000000000000000), (mkRat (-9) 16384000000000000000000), (mkRat 9 14336000000000000000000), (mkRat 3 8192000000000000000000), (mkRat 3 9728000000000000000000), (mkRat (-9) 18636800000000000000000), (mkRat (-9) 25292800000000000000000), (mkRat 9 16384000000000000000000), (mkRat (-9) 14336000000000000000000), (mkRat (-9) 12185600000000000000000), (mkRat 9 11315200000000000000000), (mkRat 9 15841280000000000000000)]
/-- Every simplex in group 6 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 11689955187850454959976799958231361186993325350335775902229753588926097743444423736112661877922367413964263913 27065520761528505906007849583240303304151398214299952347773690319408019015925731785071271619920647098234490598850560000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
