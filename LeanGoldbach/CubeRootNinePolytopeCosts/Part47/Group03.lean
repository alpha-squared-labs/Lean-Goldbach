/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 168. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 168, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 66123540000000000), (mkRat (-1) 179478180000000000), (mkRat (-1) 65012220000000000), (mkRat 1 95017860000000000), (mkRat (-1) 65012220000000000), (mkRat 1 95017860000000000), (mkRat (-1) 102334050000000000), (mkRat 1 149565150000000000), (mkRat (-1) 79181550000000000), (mkRat (-1) 79181550000000000), (mkRat 1 133025004000000000), (mkRat (-1) 110854170000000000), (mkRat (-1) 91017108000000000), (mkRat (-1) 45162810000000000), (mkRat (-1) 90325620000000000), (mkRat 1 80817660000000000)]
/-- Every simplex in group 3 of 9-atom row 168 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 168 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 168 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 81542121664418431933495972933987283337930489501164233030676124627671226632230723941146837530911212872305324840049265875716904041306103750 15118394010214208259667930365363978612093816407118209843149732794403037669924422457136865304089295865703726482490078216472461463411549233203430514787) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
