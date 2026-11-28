/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 42. -/

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 42, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 8341760000000000000000), (mkRat (-3) 7024640000000000000000), (mkRat 3 5017600000000000000000), (mkRat (-3) 5958400000000000000000), (mkRat 1 2508800000000000000000), (mkRat (-1) 3136000000000000000000), (mkRat (-3) 5017600000000000000000), (mkRat 3 5017600000000000000000), (mkRat 9 50960000000000000000000), (mkRat (-27) 193648000000000000000000), (mkRat 9 58240000000000000000000), (mkRat (-27) 193648000000000000000000), (mkRat 27 163072000000000000000000), (mkRat 9 77459200000000000000000), (mkRat (-9) 31360000000000000000000), (mkRat 27 119168000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 42 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 42 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 42 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 257419873108318654046171483059320046714031073337946844964625253568320190778357058406795735151729 540772471220420205073073337939251584374414105435488294664894693946059331466828374483216230618269553346560000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
