/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 32. -/

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 32, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 14960000000000000000000), (mkRat (-9) 21760000000000000000000), (mkRat 81 158412800000000000000000), (mkRat (-243) 396032000000000000000000), (mkRat (-81) 158412800000000000000000), (mkRat 27 56576000000000000000000), (mkRat (-3) 8704000000000000000000), (mkRat 3 10880000000000000000000), (mkRat (-3) 3520000000000000000000), (mkRat (-9) 14960000000000000000000), (mkRat 9 21760000000000000000000), (mkRat (-3) 10880000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 32 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 32 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 32 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 148134973692032836166403408707472159875938599617467833023545617243213694169615512719324340528707713618614568011172393 221465198989021630728816017009129110526641587054945126739223398418120943943493605133485391155225355880153418994579024561080320000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart03
