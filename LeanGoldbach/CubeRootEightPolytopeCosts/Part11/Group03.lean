/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 90. -/

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 8-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 56056000000000000000), (mkRat (-27) 78478400000000000000), (mkRat 243 313913600000000000000), (mkRat (-243) 285376000000000000000), (mkRat 27 35672000000000000000), (mkRat (-243) 560560000000000000000), (mkRat 243 784784000000000000000), (mkRat 27 50960000000000000000), (mkRat (-27) 44844800000000000000), (mkRat 27 40768000000000000000), (mkRat 9 22422400000000000000), (mkRat (-243) 313913600000000000000), (mkRat 243 285376000000000000000), (mkRat (-27) 35672000000000000000), (mkRat (-27) 50960000000000000000), (mkRat 243 713440000000000000000)]
/-- Every simplex in group 3 of 8-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 8-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 8-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 2704156655655195613198827084365882197375855179174998015641328181553511827819 10036818270609651697602262820063725360621917662909753491705019889351723096941713920000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart11
