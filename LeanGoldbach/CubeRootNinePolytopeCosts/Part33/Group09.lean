/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 110. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 110, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 20854400000000000000000), (mkRat 27 17726240000000000000000), (mkRat (-9) 5488000000000000000000), (mkRat (-9) 2744000000000000000000), (mkRat (-27) 10427200000000000000000), (mkRat 9 1509200000000000000000), (mkRat (-3) 2979200000000000000000), (mkRat (-3) 2532320000000000000000), (mkRat 1 784000000000000000000), (mkRat (-1) 560000000000000000000), (mkRat (-1) 392000000000000000000), (mkRat (-3) 1489600000000000000000), (mkRat 1 280000000000000000000), (mkRat 3 2979200000000000000000), (mkRat 3 2532320000000000000000), (mkRat (-1) 784000000000000000000)]
/-- Every simplex in group 9 of 9-atom row 110 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 110 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 110 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 331880681457424348415604649362973364353982166733077856471718745283495974588887704460420548115174320703 178108243130089515314391595509107627955275553393240271458056540499799464792143712444689768914389823952288056704000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
