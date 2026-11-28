/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 56. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 56, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 3210240000000000000000), (mkRat 27 33510400000000000000000), (mkRat 9 9574400000000000000000), (mkRat 81 105318400000000000000000), (mkRat 1 1900800000000000000000), (mkRat (-1) 2407680000000000000000), (mkRat 1 3210240000000000000000), (mkRat 3 17121280000000000000000), (mkRat 1 1077120000000000000000), (mkRat 1 1468800000000000000000), (mkRat (-1) 1316480000000000000000), (mkRat (-9) 13164800000000000000000)]
/-- Every simplex in group 6 of 9-atom row 56 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 56 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 56 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 57195682765333862037758849819722636188252165168471688404427513182382092601439728066057945554059853546016430727013 110160278047409863407695064491575713482666786053198995638370520604725562689547185838489702307331530388149753773116303937372160000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
