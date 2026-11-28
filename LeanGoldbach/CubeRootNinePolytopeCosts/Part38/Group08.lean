/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 130. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 130, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 170698752000000000), (mkRat (-1) 132765696000000000), (mkRat 1 181367424000000000), (mkRat 1 147938918400000000), (mkRat (-1) 115063603200000000), (mkRat 1 79106227200000000), (mkRat (-1) 86297702400000000), (mkRat 1 67120435200000000), (mkRat (-1) 46145299200000000), (mkRat (-1) 17748192000000000), (mkRat (-1) 115063603200000000), (mkRat 1 89493913600000000), (mkRat (-1) 61527065600000000), (mkRat (-1) 23664256000000000), (mkRat (-1) 20283648000000000)]
/-- Every simplex in group 8 of 9-atom row 130 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 130 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 130 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 3257129140252765627187526817028816172055441835600082108163986668575777188602339099686190525370866198370984494303803665355578125 171333552137894801214933489623990577353410480596629327103508150360240792710131798395599386879071167870192145354491694113719899711006902084) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
