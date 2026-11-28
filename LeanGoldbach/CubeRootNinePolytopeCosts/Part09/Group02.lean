/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-243) 3128000000000000000000000), (mkRat 243 4003840000000000000000000), (mkRat (-729) 2740864000000000000000000), (mkRat 729 4616192000000000000000000), (mkRat (-81) 329728000000000000000000), (mkRat 729 6256000000000000000000000), (mkRat (-729) 8007680000000000000000000), (mkRat 81 471040000000000000000000), (mkRat (-81) 250880000000000000000000), (mkRat 81 200704000000000000000000), (mkRat (-9) 14336000000000000000000), (mkRat 81 342608000000000000000000), (mkRat (-81) 577024000000000000000000), (mkRat 9 41216000000000000000000), (mkRat (-9) 23552000000000000000000), (mkRat 81 518144000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 5132152081139944633914236269225040031359239395616469916844369578278000493355783926773060814712325250718675503081041211638318554242846262890819819229 10089600403288997246140297995867418694852328059098302902020453167439366852648878712297948002603383836815641501627440543249574196302318150641608235862878126080000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
