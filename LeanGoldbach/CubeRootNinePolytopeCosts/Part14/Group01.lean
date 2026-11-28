/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 54. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 54, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 29321600000000000000000), (mkRat 81 64507520000000000000000), (mkRat (-729) 838597760000000000000000), (mkRat 243 410502400000000000000000), (mkRat 729 1313607680000000000000000), (mkRat (-729) 1219778560000000000000000), (mkRat 729 762361600000000000000000), (mkRat 729 1108889600000000000000000), (mkRat 243 667066400000000000000000), (mkRat 729 2134612480000000000000000), (mkRat 243 762361600000000000000000), (mkRat (-243) 762361600000000000000000), (mkRat (-81) 95295200000000000000000), (mkRat (-81) 138611200000000000000000), (mkRat 27 69305600000000000000000), (mkRat 3 4188800000000000000000)]
/-- Every simplex in group 1 of 9-atom row 54 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 54 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 54 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 3515049392102886395163738085750493950757401462910950375981274768505319410087568310933948745230011187192879378320019 3735357070707953988661012177521665927095164679106568659226998208991663642698444265125907606567529771082409575293888971665408000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
