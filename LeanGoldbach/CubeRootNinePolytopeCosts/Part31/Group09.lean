/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 8470000000000000000000), (mkRat 27 143990000000000000000000), (mkRat 9 71995000000000000000000), (mkRat 81 662354000000000000000000), (mkRat 1 2032800000000000000000), (mkRat 1 3388000000000000000000), (mkRat (-9) 47432000000000000000000), (mkRat 9 100793000000000000000000), (mkRat 1 5082000000000000000000), (mkRat (-1) 5420800000000000000000), (mkRat 1 8470000000000000000000), (mkRat 3 16940000000000000000000), (mkRat (-9) 54208000000000000000000), (mkRat 81 921536000000000000000000), (mkRat (-1) 4065600000000000000000), (mkRat 1 4336640000000000000000)]
/-- Every simplex in group 9 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 530877908314979420586099893165106374184941674226943850012782044183602710102562730171388985841060464362569584597006721 2427580959736722692002682424061990185895528768269686300865122775882521207124454268436080820509667790989865717703034395481222144000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
