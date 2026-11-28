/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 70. -/

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 70, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3486784401) 12363366400000000000000000), (mkRat 3486784401 15454208000000000000000000), (mkRat (-3486784401) 7024640000000000000000000), (mkRat 10460353203 22830080000000000000000000), (mkRat (-10460353203) 18264064000000000000000000), (mkRat 3486784401 5218304000000000000000000), (mkRat (-3486784401) 3727360000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 70 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 70 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 70 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 9932206295267567328331910160574848814870697052715455925593168817557510150266890680211668456214740901612620842513428652486913 37497685661480988267869058857917390427732217767996888277090690525626944035360924195500662631901014859668363551800446097145397248000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
