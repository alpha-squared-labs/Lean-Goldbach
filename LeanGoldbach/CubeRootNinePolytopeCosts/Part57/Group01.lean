/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 229. -/

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 229, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 441264423600000000), (mkRat 1 441264423600000000), (mkRat (-1) 203660503200000000), (mkRat 1 362063116800000000), (mkRat 1 203660503200000000), (mkRat 1 336201465600000000), (mkRat (-1) 219432192000000000), (mkRat 1 394977945600000000), (mkRat 1 222175094400000000), (mkRat 1 361034528400000000), (mkRat (-1) 361034528400000000), (mkRat 1 166631320800000000), (mkRat (-1) 340977054600000000), (mkRat (-1) 285653692800000000), (mkRat 1 254575629000000000), (mkRat (-1) 288519046200000000)]
/-- Every simplex in group 1 of 9-atom row 229 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 229 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 229 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 190854271784219357509304213375882821712519027338258279538866512840893524752691783442261792601780610891424270150588278397906267780260678083752375 172411250014913465722575262200623899925974388397166644970993105494896208370268153287884669572298772736788430994792713593885497805963677358579924339248063648) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
