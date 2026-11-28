/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 183. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 13 of 9-atom row 183, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 99574272000000000), (mkRat 1 126127411200000000), (mkRat (-1) 91092019200000000), (mkRat 1 113865024000000000)]
/-- Every simplex in group 13 of 9-atom row 183 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup13.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 13 of 9-atom row 183 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup13.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 13 of 9-atom row 183 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup13_valid_and_cost :
    simplexGroup13.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup13.map (·.upper)).sum = (mkRat 80425353528495627187884181344657009198529354639118711986494184548435044945298741304727827671875 54288228737238571847028742596657694825936854206681023813991085300312244581674960203624891716542022810752256) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup13 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
