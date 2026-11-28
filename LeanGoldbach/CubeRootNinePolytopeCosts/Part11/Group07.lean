/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 70400000000000000000000), (mkRat (-27) 56320000000000000000000), (mkRat 2187 12615680000000000000000000), (mkRat (-2187) 9011200000000000000000000), (mkRat (-243) 630784000000000000000000), (mkRat 243 563200000000000000000000), (mkRat 81 653752000000000000000000), (mkRat (-243) 2288132000000000000000000), (mkRat (-27) 228813200000000000000000), (mkRat (-81) 497420000000000000000000), (mkRat 81 445060000000000000000000), (mkRat 27 142120000000000000000000), (mkRat 27 159174400000000000000000), (mkRat (-27) 113696000000000000000000), (mkRat 27 248710000000000000000000), (mkRat (-27) 222530000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 211457240040083064313988302367472220462859698537204845848800816925448349103444978549621064247497317486445245899652857173016624303 438518079486147769351974659036309710574632958849666453310643620489684002506903319178867589473087054434328447448694484995267911319127128064000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
