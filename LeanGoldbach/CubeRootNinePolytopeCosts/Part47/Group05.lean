/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 169. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 169, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 6016204800000000000000000000), (mkRat (-62748517) 376012800000000000000000000), (mkRat 62748517 243302400000000000000000000), (mkRat (-62748517) 259522560000000000000000000), (mkRat 62748517 155713536000000000000000000), (mkRat (-62748517) 116785152000000000000000000), (mkRat 62748517 116785152000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 169 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 169 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 169 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 9183655701792667100091271828465461543716217905707532440648704184160564362261268591845627884591311027409643597 113360265530722578281433084645265268725039218971082284003924771837394009158235149536177153165092108175107413099151360000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
