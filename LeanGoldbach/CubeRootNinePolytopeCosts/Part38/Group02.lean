/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 127. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 127, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 3400000000000000000000), (mkRat 9 19760000000000000000000), (mkRat 9 25292800000000000000000), (mkRat (-9) 10275200000000000000000), (mkRat 9 13520000000000000000000), (mkRat 9 20800000000000000000000), (mkRat 3 26000000000000000000000), (mkRat (-81) 291200000000000000000000), (mkRat 81 276640000000000000000000), (mkRat 81 256880000000000000000000), (mkRat (-1) 1228800000000000000000), (mkRat (-3) 7782400000000000000000), (mkRat 1 1536000000000000000000), (mkRat (-3) 9728000000000000000000), (mkRat (-3) 6323200000000000000000), (mkRat 9 10275200000000000000000)]
/-- Every simplex in group 2 of 9-atom row 127 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 127 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 127 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1094529820304162825858577745359223771505726689920512176006313794259198604934200433818161353609754642664872958982343110591933967 2530560913863781229740538948208102093567071558729529976498161405589081789624866224448143188596443915595747767810229782305614778882560000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
