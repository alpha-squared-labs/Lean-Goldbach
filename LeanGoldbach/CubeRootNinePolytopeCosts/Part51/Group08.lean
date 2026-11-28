/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 19317760000000000000000), (mkRat (-3) 45879680000000000000000), (mkRat (-1) 4139520000000000000000), (mkRat (-1) 6209280000000000000000), (mkRat 1 8171520000000000000000), (mkRat 1 9031680000000000000000), (mkRat 1 4139520000000000000000), (mkRat 1 5268480000000000000000), (mkRat (-1) 6256320000000000000000), (mkRat (-1) 4139520000000000000000), (mkRat 1 3494400000000000000000), (mkRat (-1) 3261440000000000000000), (mkRat (-1) 2956800000000000000000), (mkRat 1 2956800000000000000000), (mkRat (-1) 12364800000000000000000), (mkRat 1 7341600000000000000000)]
/-- Every simplex in group 8 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 55765399858122697672890085986112938336784503174290367605993067231026194405094080801397563883322259722953677315907644338276602083051 491157494642732853663183609302366089147980168196321557160255727167534943196673580382403262064426066290233786876984386219412825293865795954272000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
