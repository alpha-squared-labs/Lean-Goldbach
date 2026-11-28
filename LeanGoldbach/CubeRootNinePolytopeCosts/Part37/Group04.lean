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
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 125, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 138726604800000000000000000), (mkRat (-815730721) 2497078886400000000000000000), (mkRat 815730721 1997663109120000000000000000), (mkRat (-62748517) 184968806400000000000000000), (mkRat 62748517 369937612800000000000000000), (mkRat (-62748517) 277453209600000000000000000), (mkRat 62748517 101732843520000000000000000), (mkRat (-62748517) 101732843520000000000000000), (mkRat 62748517 152599265280000000000000000), (mkRat 815730721 2441588244480000000000000000), (mkRat 62748517 203465687040000000000000000), (mkRat (-62748517) 124853944320000000000000000), (mkRat (-62748517) 156067430400000000000000000), (mkRat (-62748517) 138726604800000000000000000), (mkRat 62748517 138726604800000000000000000), (mkRat 62748517 69363302400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 125 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 125 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 125 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 6165769290430965792680486827366902812299778166328727182806891023734865138452426953311767384862710111340742802754969 17711201980022402846281520148615489495050942746871706157839774105765762575174862028013939594628766722775099491766718825496576000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
