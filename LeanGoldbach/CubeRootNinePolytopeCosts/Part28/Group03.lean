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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5591040000000000000000), (mkRat (-1) 6056960000000000000000), (mkRat 1 9318400000000000000000), (mkRat (-1) 4193280000000000000000), (mkRat (-1) 4542720000000000000000), (mkRat 3 25742080000000000000000), (mkRat (-1) 3440640000000000000000), (mkRat (-1) 3727360000000000000000), (mkRat 1 5734400000000000000000), (mkRat 1 2580480000000000000000), (mkRat 1 2795520000000000000000), (mkRat (-1) 1451520000000000000000), (mkRat (-1) 2096640000000000000000), (mkRat 1 2903040000000000000000), (mkRat (-1) 1048320000000000000000), (mkRat 1 1397760000000000000000)]
/-- Every simplex in group 3 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 9694600515109836061622550129675386651518149889840177706627524210113097911320728761656621 22131269277953934586029040101754777076330039985642219385215234425536252345084875285883429355520000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
