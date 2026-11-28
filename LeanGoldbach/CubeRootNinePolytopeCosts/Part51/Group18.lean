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
/-- Oriented projected determinants of the simplices in group 18 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 254679040000000000000000), (mkRat (-27) 445688320000000000000000), (mkRat 1 4139520000000000000000), (mkRat (-1) 5519360000000000000000), (mkRat (-1) 11827200000000000000000), (mkRat 3 67020800000000000000000), (mkRat 1 13404160000000000000000), (mkRat 3 8673280000000000000000), (mkRat 3 11038720000000000000000), (mkRat 9 44154880000000000000000), (mkRat (-9) 107233280000000000000000), (mkRat (-3) 26216960000000000000000), (mkRat (-3) 31834880000000000000000), (mkRat 1 6554240000000000000000), (mkRat (-1) 18726400000000000000000), (mkRat (-1) 4515840000000000000000)]
/-- Every simplex in group 18 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup18.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 18 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup18.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 18 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup18_valid_and_cost :
    simplexGroup18.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup18.map (·.upper)).sum = (mkRat 2424053824048342865980974889719688314330539840442145516542316570678611628568290078822303396023734389438812062328984529 27721810968951711222508786958633246570227219318219060146883235708873954239358090173654261090735299022440493187551463296747240089600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup18 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
