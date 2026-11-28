/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 104. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 2816000000000000000000), (mkRat (-9) 8377600000000000000000), (mkRat (-27) 41888000000000000000000), (mkRat (-3) 2464000000000000000000), (mkRat 9 10662400000000000000000), (mkRat (-3) 3808000000000000000000), (mkRat 3 2665600000000000000000), (mkRat 1 761600000000000000000), (mkRat 3 3808000000000000000000), (mkRat 3 12512000000000000000000), (mkRat (-3) 7616000000000000000000), (mkRat (-1) 2502400000000000000000), (mkRat 1 2502400000000000000000), (mkRat 3 12512000000000000000000), (mkRat 1 761600000000000000000), (mkRat 3 3808000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 3569474725841515545189166749009742567128343520917386251901779451209415187020913621059136454025308486786585784899 4568036559919748436384663180013069538630845304740727906684981374637124339573921430783912220587562036908816449044052840038400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
