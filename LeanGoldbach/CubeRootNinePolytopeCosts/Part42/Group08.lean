/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 153. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 153, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 2230800000000000000000), (mkRat 1 1887600000000000000000), (mkRat 3 12641200000000000000000), (mkRat 1 1544400000000000000000), (mkRat 1 1306800000000000000000), (mkRat (-1) 1956240000000000000000), (mkRat (-1) 982800000000000000000), (mkRat (-1) 831600000000000000000), (mkRat 1 1244880000000000000000), (mkRat (-1) 2351440000000000000000), (mkRat (-1) 604800000000000000000), (mkRat (-1) 554400000000000000000), (mkRat 1 982800000000000000000)]
/-- Every simplex in group 8 of 9-atom row 153 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 153 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 153 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 69902541038801240570068367070346797518579798223074284535426028594856321161817763818121250979883155243924627 162492513477973569940172803200831505291088239712008370681137264180644268569014907645706814724665353876118566266240000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
