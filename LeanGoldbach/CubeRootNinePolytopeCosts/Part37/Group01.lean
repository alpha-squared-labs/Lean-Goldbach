/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 124. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 124, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 2548000000000000000000), (mkRat 3 2156000000000000000000), (mkRat 1 1019200000000000000000), (mkRat 1 1097600000000000000000), (mkRat (-27) 23716000000000000000000), (mkRat (-27) 23716000000000000000000), (mkRat 3 4732000000000000000000), (mkRat (-3) 4004000000000000000000), (mkRat (-27) 80444000000000000000000), (mkRat 27 68068000000000000000000), (mkRat (-27) 44044000000000000000000), (mkRat (-27) 68068000000000000000000), (mkRat 27 44044000000000000000000), (mkRat (-27) 20384000000000000000000), (mkRat 27 17248000000000000000000), (mkRat 9 8153600000000000000000)]
/-- Every simplex in group 1 of 9-atom row 124 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 124 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 124 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 240033867085110828057554014728222087411209471935784548502711497838136685860062021659991860342800626243153095774331 239877518802981381437456284050923860775912094256566253552469160130944860274854891668378439678940628910840976750096076800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
