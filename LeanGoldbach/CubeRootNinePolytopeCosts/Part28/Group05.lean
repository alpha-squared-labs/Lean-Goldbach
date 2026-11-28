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
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 5712000000000000000000), (mkRat 1 19040000000000000000000), (mkRat (-81) 3895091200000000000000000), (mkRat (-27) 820019200000000000000000), (mkRat (-3) 48455680000000000000000), (mkRat 3 74547200000000000000000), (mkRat 9 177049600000000000000000), (mkRat 27 697016320000000000000000), (mkRat (-27) 823746560000000000000000), (mkRat 81 2788065280000000000000000), (mkRat (-1) 12113920000000000000000), (mkRat 1 18636800000000000000000), (mkRat 9 205936640000000000000000), (mkRat 1 13628160000000000000000), (mkRat (-1) 20966400000000000000000), (mkRat (-1) 25742080000000000000000)]
/-- Every simplex in group 5 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 300820141681293523660428186160883286293205046171629530696990307545801467807539773351574439428623054401484790554763630244959860873 4419253807309094193468405089660524122664261078289050540347659627608427772261336045100377095390742814967146242294361655379377312958382080000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
