/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 6664000000000000000000), (mkRat 1 1176000000000000000000), (mkRat (-3) 8330000000000000000000), (mkRat 3 13090000000000000000000), (mkRat 3 15400000000000000000000), (mkRat 3 10472000000000000000000), (mkRat (-1) 2058000000000000000000), (mkRat 1 2352000000000000000000), (mkRat (-3) 13328000000000000000000), (mkRat (-1) 3430000000000000000000), (mkRat (-1) 4165000000000000000000), (mkRat 3 11900000000000000000000), (mkRat (-1) 2140320000000000000000), (mkRat 1 3057600000000000000000), (mkRat 1 1646400000000000000000), (mkRat 1 1999200000000000000000)]
/-- Every simplex in group 7 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 575287211203078862702146083948649110600971022414958844424538256455927300495842381437075932263997963081025435087908631 1167065729427039936558448970874491825692969938002567049475185042414938694038972001356378557087046343450528448347922139151523200000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
