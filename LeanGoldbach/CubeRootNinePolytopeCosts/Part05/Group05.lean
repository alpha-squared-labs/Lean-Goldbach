/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5586000000000000000000), (mkRat (-1) 10976000000000000000000), (mkRat 1 7840000000000000000000), (mkRat 1 4116000000000000000000), (mkRat (-1) 6860000000000000000000), (mkRat 3 17561600000000000000000), (mkRat (-3) 12544000000000000000000), (mkRat (-1) 2195200000000000000000), (mkRat 3 10976000000000000000000), (mkRat (-1) 2352000000000000000000), (mkRat 1 2352000000000000000000), (mkRat (-3) 25088000000000000000000), (mkRat 3 17920000000000000000000), (mkRat (-1) 3360000000000000000000), (mkRat 27 250880000000000000000000), (mkRat (-27) 179200000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 376556901938739219041125735839712421191082603564966767106682539061496437935417910588119421780082553863 698613333486227832714804468902496595468376114671818189892463875324046535334054094418930657809307673291402473600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
