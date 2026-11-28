/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 125. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 125, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 949506539520000000000000000), (mkRat (-62748517) 135643791360000000000000000), (mkRat 62748517 271287582720000000000000000), (mkRat (-62748517) 84777369600000000000000000), (mkRat 815730721 847773696000000000000000000), (mkRat 62748517 127166054400000000000000000), (mkRat (-815730721) 904291942400000000000000000), (mkRat 62748517 69363302400000000000000000), (mkRat (-815730721) 693633024000000000000000000), (mkRat 62748517 104044953600000000000000000), (mkRat 815730721 1266008719360000000000000000), (mkRat (-815730721) 2255078031360000000000000000), (mkRat (-815730721) 2630924369920000000000000000), (mkRat (-62748517) 322154004480000000000000000), (mkRat 815730721 2215515258880000000000000000), (mkRat 62748517 644308008960000000000000000)]
/-- Every simplex in group 5 of 9-atom row 125 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 125 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 125 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 587876896985546389482532868115396625216899306522766835296104027506553420160441236742517149248949309407950454705763158593846844963224517872082139 1249185206159627596211465076836278541522166093370638783474125564326610118994845940498419002442269361743951953595555755595735012441469734799699936106260725760) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
