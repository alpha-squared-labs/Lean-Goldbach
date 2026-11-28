/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 17 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 11995200000000000000000), (mkRat (-1) 13406400000000000000000), (mkRat (-1) 14883840000000000000000), (mkRat 1 17233920000000000000000), (mkRat 1 17510400000000000000000), (mkRat (-1) 15667200000000000000000), (mkRat (-1) 17233920000000000000000), (mkRat (-1) 16755200000000000000000), (mkRat (-1) 16755200000000000000000), (mkRat (-1) 12566400000000000000000), (mkRat 1 14361600000000000000000), (mkRat 3 39793600000000000000000), (mkRat 9 52433920000000000000000), (mkRat (-3) 26216960000000000000000), (mkRat 3 15178240000000000000000), (mkRat 27 209735680000000000000000)]
/-- Every simplex in group 17 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup17.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 17 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup17.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 17 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup17_valid_and_cost :
    simplexGroup17.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup17.map (·.upper)).sum = (mkRat 255906631925975935288680511260006110113644424929397789845394520504223605550276777094744132381795613621453853775907035894199 4803776323905711358501703690525675351359037885159199689141007073415198899863353268915859770963157185711852732045954279998786894529676800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup17 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
