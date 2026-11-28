/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 49. -/

namespace LeanGoldbach.CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 49, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 10472000000000000000000), (mkRat (-9) 23038400000000000000000), (mkRat (-1) 2464000000000000000000), (mkRat 1 1584000000000000000000), (mkRat (-1) 1152000000000000000000), (mkRat 1 806400000000000000000), (mkRat (-1) 537600000000000000000)]
/-- Every simplex in group 1 of 9-atom row 49 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 49 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 49 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 19521183551053188531368604624846131741345324771754907462483892437481625682736608172391522654968797 27926933472906172394496906277015630361832523491366709916662752696622409669168967665236814442150657835698585600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart12
