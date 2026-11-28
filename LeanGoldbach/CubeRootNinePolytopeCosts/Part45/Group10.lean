/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 165. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 165, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1219680000000000000000), (mkRat (-1) 3455760000000000000000), (mkRat 1 1393920000000000000000), (mkRat (-1) 9379920000000000000000), (mkRat 1 1219680000000000000000), (mkRat 1 3455760000000000000000), (mkRat (-1) 2962080000000000000000), (mkRat 1 6253280000000000000000), (mkRat 1 1084160000000000000000), (mkRat (-1) 1239040000000000000000), (mkRat (-1) 1084160000000000000000), (mkRat 1 591360000000000000000), (mkRat 1 776160000000000000000), (mkRat 1 2199120000000000000000), (mkRat (-1) 1884960000000000000000), (mkRat 1 517440000000000000000)]
/-- Every simplex in group 10 of 9-atom row 165 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 165 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 165 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 4451282897189061337766299721108057242750321894065303715003340824080200698429550333691825058792573 7186078280655010562722216392510963304004487587651539241423762942735951018095970910822342758425408995352522752000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
