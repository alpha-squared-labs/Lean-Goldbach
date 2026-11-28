/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 196. -/

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 196, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 1237600000000000000000), (mkRat 3 1237600000000000000000), (mkRat (-3) 1237600000000000000000), (mkRat 3 1237600000000000000000), (mkRat (-3) 1237600000000000000000), (mkRat 3 1237600000000000000000), (mkRat (-1) 265200000000000000000)]
/-- Every simplex in group 8 of 9-atom row 196 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 196 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 196 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 217717697418775380104063983378927869578783873592236527238869274067952312403 459686856839751997047761722404580349315624381626908663594420664287347356434926880000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
