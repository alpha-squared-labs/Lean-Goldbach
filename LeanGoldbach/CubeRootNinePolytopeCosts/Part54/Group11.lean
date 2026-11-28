/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 206. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 206, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 6370000000000000000000), (mkRat (-27) 12103000000000000000000), (mkRat 27 13832000000000000000000), (mkRat 27 4256000000000000000000), (mkRat 27 6809600000000000000000)]
/-- Every simplex in group 11 of 9-atom row 206 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 206 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 206 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 12868845381637460827006667056083056188307149477278324288108987231563108087946848423525958875532563 23422844474551716031019193530193562004107587994788050939931321765495766703136787613952418672688908800000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
