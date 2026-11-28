/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 85. -/

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 10841600000000000000), (mkRat (-9) 18636800000000000000), (mkRat 3 5734400000000000000), (mkRat (-27) 63078400000000000000), (mkRat 81 275968000000000000000), (mkRat (-27) 78848000000000000000), (mkRat (-9) 17248000000000000000), (mkRat (-3) 11264000000000000000), (mkRat 3 13312000000000000000), (mkRat 1 5632000000000000000), (mkRat (-1) 8704000000000000000), (mkRat (-3) 23296000000000000000), (mkRat 3 30464000000000000000), (mkRat 1 4480000000000000000), (mkRat (-3) 22400000000000000000), (mkRat (-1) 4928000000000000000)]
/-- Every simplex in group 4 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 49700894470935494907055022864486431961821388425402713032320257905580394858704517165193782926229092763 463596401509064289354812889117985082130779203292700893731429782341453756872197866813450885428354014447206400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
