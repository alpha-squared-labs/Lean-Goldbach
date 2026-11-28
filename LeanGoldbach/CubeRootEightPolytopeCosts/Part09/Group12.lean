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
/-- Oriented projected determinants of the simplices in group 12 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 840000000000000000), (mkRat 3 3640000000000000000), (mkRat (-1) 1320000000000000000), (mkRat 3 3080000000000000000)]
/-- Every simplex in group 12 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 102916057803834313169381670955060933575276289636503373004960527288080619 1318088405573459001306452171051742210724739833246404962702728262293289542272000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
