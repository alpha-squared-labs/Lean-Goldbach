/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 209. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 13 of 9-atom row 209, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 941201817600000000000000000), (mkRat 815730721 775107379200000000000000000), (mkRat (-815730721) 516738252800000000000000000), (mkRat 815730721 328833433600000000000000000), (mkRat 62748517 76126617600000000000000000), (mkRat (-815730721) 1294152499200000000000000000), (mkRat (-62748517) 152253235200000000000000000)]
/-- Every simplex in group 13 of 9-atom row 209 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup13.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 13 of 9-atom row 209 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup13.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 13 of 9-atom row 209 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup13_valid_and_cost :
    simplexGroup13.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup13.map (·.upper)).sum = (mkRat 78634774177149577221547821312501973884702456489109832665280730459637383222677766707958739564496143975956835889669051158111 289732692461131817329581472576545633745016836942652787731352057917998398887652589081518228389527105112880345402615195852217264373760000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup13 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
