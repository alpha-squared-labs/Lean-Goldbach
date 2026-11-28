/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 107. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 107, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 25683840000000000), (mkRat (-1) 44029440000000000), (mkRat (-1) 29964480000000000), (mkRat 1 39952640000000000), (mkRat 1 23708160000000000), (mkRat 1 71124480000000000), (mkRat (-1) 60963840000000000), (mkRat 1 53343360000000000)]
/-- Every simplex in group 7 of 9-atom row 107 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 107 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 107 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 71635701645486451978370848994140765292780455558599350906370955306510460917171878080972075 7040970523164316485644038546900042555310057194543848628663531417980279544752668804708896840253374464) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
