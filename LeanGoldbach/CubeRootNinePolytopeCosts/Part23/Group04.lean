/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 87. -/

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-729) 4027878400000000000000000), (mkRat 9 38729600000000000000000), (mkRat 3 5324800000000000000000), (mkRat 27 53248000000000000000000), (mkRat 9 10117120000000000000000), (mkRat 3 6225920000000000000000), (mkRat 81 149094400000000000000000), (mkRat (-729) 5754112000000000000000000), (mkRat 729 6056960000000000000000000), (mkRat (-729) 1938227200000000000000000), (mkRat 81 221312000000000000000000), (mkRat (-81) 232960000000000000000000), (mkRat (-27) 83200000000000000000000), (mkRat 81 719264000000000000000000), (mkRat (-81) 757120000000000000000000), (mkRat 81 242278400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 10581480000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 10581480000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 24912892866947077041134234579679279949949506752911936333569931940418107258216871943055316792943534613605701896130427587663 76763109300067420150191342001534935707953252991124975534971280161705360916376211836431990498665577774458310395488014532608000000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 10581480000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
