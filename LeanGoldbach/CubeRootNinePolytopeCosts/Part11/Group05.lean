/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-243) 1549184000000000000000000), (mkRat 243 1490944000000000000000000), (mkRat (-243) 1064960000000000000000000), (mkRat (-27) 186368000000000000000000), (mkRat 27 177049600000000000000000), (mkRat (-243) 1416396800000000000000000), (mkRat 729 2832793600000000000000000), (mkRat (-27) 108953600000000000000000), (mkRat 27 77824000000000000000000), (mkRat (-243) 1089536000000000000000000), (mkRat 27 136192000000000000000000), (mkRat 27 126464000000000000000000), (mkRat (-27) 93184000000000000000000), (mkRat 243 885248000000000000000000), (mkRat 27 240856000000000000000000), (mkRat (-81) 756976000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 536714196530557703073227109474656410471130637653666090838001033393509519808545931643657509068410865497890517662963763880461657702211896127641532281 1246087742788627579292400956364696381010286423211027349783219027404167692707230135050976536632423261386827291411155897011607340450048218988612374689594572800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
