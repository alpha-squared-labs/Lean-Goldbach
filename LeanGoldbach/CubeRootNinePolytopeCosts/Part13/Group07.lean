/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 53. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 53, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 18972800000000000000000), (mkRat 9 24147200000000000000000), (mkRat 9 18972800000000000000000), (mkRat (-9) 12073600000000000000000), (mkRat (-1) 4766720000000000000000), (mkRat 3 11916800000000000000000), (mkRat 1 1756160000000000000000), (mkRat (-1) 1756160000000000000000), (mkRat (-27) 262169600000000000000000), (mkRat 81 524339200000000000000000), (mkRat (-9) 95334400000000000000000), (mkRat 9 35123200000000000000000), (mkRat 9 12293120000000000000000), (mkRat (-9) 30732800000000000000000), (mkRat 9 13798400000000000000000), (mkRat (-9) 17561600000000000000000)]
/-- Every simplex in group 7 of 9-atom row 53 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 53 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 53 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 18033658124700124018948157104254163861308262134644203365874474571742303507391380074755118614693897046642920189646310971 26781290669644081360194079906307095678636082730765106354380435253731346126453314287230325167495292544957474043753006897123787980800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
