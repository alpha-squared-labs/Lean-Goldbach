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
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 3440640000000000000000), (mkRat 1 2867200000000000000000), (mkRat 1 5591040000000000000000), (mkRat 1 3960320000000000000000), (mkRat (-1) 3046400000000000000000), (mkRat 1 2828800000000000000000), (mkRat (-1) 1966080000000000000000), (mkRat 1 3194880000000000000000), (mkRat (-3) 15564800000000000000000), (mkRat (-3) 12451840000000000000000), (mkRat (-1) 2263040000000000000000), (mkRat 1 2263040000000000000000), (mkRat (-3) 9052160000000000000000), (mkRat 3 11468800000000000000000), (mkRat (-9) 28672000000000000000000), (mkRat (-3) 18636800000000000000000)]
/-- Every simplex in group 1 of 9-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 6518092803381085434509978067902921762880089193022351029686590845834180887002686245183403151684496493905838528337 18769581270209940029824808679662262388980032157401684218077187757158352373384656468748420444708360610468942640749608960000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
