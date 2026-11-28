/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 11200000000000000000000), (mkRat (-3) 10976000000000000000000), (mkRat 3 7134400000000000000000), (mkRat 9 54880000000000000000000), (mkRat (-1) 3920000000000000000000), (mkRat 1 3920000000000000000000), (mkRat (-1) 5600000000000000000000), (mkRat (-243) 2007040000000000000000000), (mkRat 243 1433600000000000000000000), (mkRat (-27) 89600000000000000000000), (mkRat 9 44800000000000000000000), (mkRat (-3) 49280000000000000000000), (mkRat 3 32032000000000000000000), (mkRat 9 246400000000000000000000), (mkRat 3 38720000000000000000000), (mkRat (-3) 25168000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 323785179656415172612670567319553496325013267541164915527864827224649784758350715702818936728056818992869689067122961815027 724279409558395933193634559804404504895062371649319897136807966681138955678007943450629901951928977455163282690522581351766529100800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
