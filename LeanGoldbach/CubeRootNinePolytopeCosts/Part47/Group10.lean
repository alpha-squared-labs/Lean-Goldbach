/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 178. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 178, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 8192000000000000000000), (mkRat 81 31129600000000000000000), (mkRat (-81) 15564800000000000000000), (mkRat 27 15564800000000000000000), (mkRat 27 11468800000000000000000), (mkRat (-27) 11468800000000000000000)]
/-- Every simplex in group 10 of 9-atom row 178 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 178 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 178 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 176560326099780652172092007130931504711352571857884871069499564175141359093307 232032555788935091256108004284156338552920389728718573894040261936161281097620378175406080000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
