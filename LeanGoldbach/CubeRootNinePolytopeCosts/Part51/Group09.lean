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
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 15014400000000000000000), (mkRat 1 11289600000000000000000), (mkRat (-1) 13406400000000000000000), (mkRat (-1) 13708800000000000000000), (mkRat (-1) 11010560000000000000000), (mkRat 1 10053120000000000000000), (mkRat 1 10716160000000000000000), (mkRat (-1) 6362720000000000000000), (mkRat (-1) 11481600000000000000000), (mkRat 1 9715200000000000000000), (mkRat 1 11827200000000000000000), (mkRat 1 17740800000000000000000), (mkRat (-1) 23347200000000000000000), (mkRat (-1) 25804800000000000000000), (mkRat (-1) 11827200000000000000000), (mkRat 9 220211200000000000000000)]
/-- Every simplex in group 9 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 292513626023998487860673371784210164846206366023800445933391928277336433628764660319733455261610964940940971236562211931539037016717104399593452381 6151818616497739979880386174775481680514262065208591648110633013397255972463416579950509174645979635682314970068996756396104262875517435686339743869348804608000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
