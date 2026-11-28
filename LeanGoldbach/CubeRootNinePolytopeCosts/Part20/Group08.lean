/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 78. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 78, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 6552000000000000000000), (mkRat 1 7257600000000000000000), (mkRat 1 7257600000000000000000), (mkRat 1 5241600000000000000000), (mkRat (-1) 5806080000000000000000), (mkRat (-1) 7840000000000000000000), (mkRat 1 8330000000000000000000), (mkRat 9 101920000000000000000000), (mkRat (-1) 7280000000000000000000), (mkRat 1 6552000000000000000000), (mkRat (-1) 5241600000000000000000), (mkRat (-1) 7660800000000000000000), (mkRat (-1) 5532800000000000000000), (mkRat 1 6128640000000000000000), (mkRat 1 5532800000000000000000), (mkRat (-1) 9984000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 78 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 78 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 78 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 3608601294767924258008548984827871818383676201134895100658369263569168150368214474425904390095974640146046220443725133477247715875602270408769 16472047169006007771218074009568769215372768947498144253255056965858028798137252620250077159203741708221961159074518579717418705613686802550443104000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
