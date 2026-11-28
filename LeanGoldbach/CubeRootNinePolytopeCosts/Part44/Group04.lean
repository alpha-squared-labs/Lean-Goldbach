/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 10790780000000000000000), (mkRat (-3) 16676660000000000000000), (mkRat (-1) 7707700000000000000000), (mkRat 3 25325300000000000000000), (mkRat (-9) 35455420000000000000000), (mkRat 9 61241180000000000000000), (mkRat (-3) 47547500000000000000000), (mkRat (-1) 17517500000000000000000), (mkRat 3 59559500000000000000000), (mkRat 3 17517500000000000000000), (mkRat 3 24524500000000000000000), (mkRat (-3) 37901500000000000000000), (mkRat (-1) 22740900000000000000000), (mkRat 1 34869380000000000000000), (mkRat 1 55380780000000000000000), (mkRat (-1) 60196500000000000000000)]
/-- Every simplex in group 4 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 625512264937066877070791531981590982724410334646331632748527035380767771158216272443212021175654007731405359076939299120923651051788018988509188207031 10145722816131790804915871728083636649431949173609314153250772584248849523362177406067520980010791824891000732563838674217931424044173539024760289415860308000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
