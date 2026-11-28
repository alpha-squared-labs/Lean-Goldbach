/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 94. -/

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 1005903360000000000000000), (mkRat 62748517 603542016000000000000000), (mkRat (-62748517) 603542016000000000000000), (mkRat (-62748517) 307257753600000000000000), (mkRat (-62748517) 409677004800000000000000), (mkRat 62748517 438939648000000000000000), (mkRat 62748517 894136320000000000000000), (mkRat (-62748517) 536481792000000000000000), (mkRat 62748517 536481792000000000000000), (mkRat (-62748517) 341397504000000000000000), (mkRat 62748517 170698752000000000000000), (mkRat 62748517 227598336000000000000000), (mkRat (-62748517) 243855360000000000000000), (mkRat 62748517 213373440000000000000000), (mkRat (-62748517) 227598336000000000000000), (mkRat (-62748517) 303464448000000000000000)]
/-- Every simplex in group 4 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 3955504285872544280178492827500707396850788214698179336206712483131262672398962674985497231530531854955937 63626125644691275745801514845198967125478284997405984448868472094631975574351533914612078450283046531368715550720000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
