/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 98. -/

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 8-atom row 98, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 156067430400000000000000), (mkRat 62748517 104044953600000000000000), (mkRat 62748517 133772083200000000000000), (mkRat 62748517 238436352000000000000000), (mkRat 62748517 130056192000000000000000), (mkRat (-62748517) 117050572800000000000000), (mkRat 62748517 136559001600000000000000), (mkRat 62748517 166905446400000000000000), (mkRat 62748517 130056192000000000000000), (mkRat 62748517 156067430400000000000000), (mkRat (-62748517) 182078668800000000000000), (mkRat (-62748517) 222540595200000000000000), (mkRat (-62748517) 173408256000000000000000), (mkRat 62748517 272498688000000000000000), (mkRat (-62748517) 222953472000000000000000), (mkRat 62748517 222953472000000000000000)]
/-- Every simplex in group 5 of 8-atom row 98 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 8-atom row 98 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 8-atom row 98 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 160596942420903091414237318394196627206314657917226033121060044679545240353361927218268369901 1371926000164531692877516580561459432331610836395794451669647024502976723499514095964279479543529472000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
