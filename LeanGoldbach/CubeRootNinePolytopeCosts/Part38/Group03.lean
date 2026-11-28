/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 127. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 127, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 101171200000000000000000), (mkRat (-9) 13520000000000000000000), (mkRat 9 20800000000000000000000), (mkRat (-3) 26000000000000000000000), (mkRat 81 291200000000000000000000), (mkRat (-81) 276640000000000000000000), (mkRat 81 256880000000000000000000), (mkRat (-81) 358400000000000000000000), (mkRat 81 340480000000000000000000), (mkRat (-27) 121600000000000000000000), (mkRat 27 54400000000000000000000), (mkRat 27 68096000000000000000000), (mkRat 3 7600000000000000000000), (mkRat (-3) 3400000000000000000000), (mkRat (-9) 19760000000000000000000), (mkRat 81 291200000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 127 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 127 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 127 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 274091455482706090004904731037453714517457274487863506221156103437952669254263972496128662675581189195741539227578159326686732399557 874615320838218311341382795509013687487050041838222508825802486888872001317339720161658651487165930023313921467102506499272459494080332160000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
