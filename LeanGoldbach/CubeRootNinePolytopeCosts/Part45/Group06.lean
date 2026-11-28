/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 164. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 164, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 86507520000000000000000000), (mkRat (-815730721) 1643642880000000000000000000), (mkRat (-62748517) 95158272000000000000000000), (mkRat (-815730721) 1903165440000000000000000000), (mkRat (-815730721) 2540175360000000000000000000), (mkRat 815730721 3287285760000000000000000000), (mkRat (-62748517) 86507520000000000000000000), (mkRat 815730721 1643642880000000000000000000), (mkRat 815730721 2794192896000000000000000000), (mkRat (-815730721) 4762828800000000000000000000), (mkRat 815730721 6985482240000000000000000000), (mkRat 815730721 4762828800000000000000000000), (mkRat (-62748517) 100925440000000000000000000), (mkRat 815730721 1917583360000000000000000000), (mkRat (-815730721) 3068133376000000000000000000), (mkRat 815730721 7451181056000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 164 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 164 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 164 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 33397546128082863824059287716791180895767681606565457619240193031656310525291840734504986475649276071029743913968356238834131562804715426100628331 131385666468947744546412242801543401166275765645922211544748687290282993931557235115387121552086223843565073677705559937090487136147500546686805090500608000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
