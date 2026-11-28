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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 81 198016000000000000000000), (mkRat (-27) 260915200000000000000000), (mkRat (-81) 554444800000000000000000), (mkRat 81 554444800000000000000000), (mkRat (-3) 1638400000000000000000), (mkRat 3 2662400000000000000000), (mkRat (-3) 2662400000000000000000), (mkRat (-27) 38912000000000000000000), (mkRat (-27) 31129600000000000000000), (mkRat 3 3891200000000000000000), (mkRat 3 2048000000000000000000), (mkRat (-3) 3328000000000000000000), (mkRat 3 3328000000000000000000), (mkRat (-3) 9318400000000000000000), (mkRat (-1) 3112960000000000000000), (mkRat 1 2785280000000000000000)]
/-- Every simplex in group 3 of 9-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 1221144464148738548714602131765346022635850297351811047123925589444343726584984935209243127634569598114046268251659601 1537335205984541694581890804725386422584836312662838500196003277534459108215188006094167192973898890452042391810069368012800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
