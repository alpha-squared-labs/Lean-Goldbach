/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 89. -/

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 8-atom row 89, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 85155840000000000000000), (mkRat (-62748517) 76640256000000000000000), (mkRat 62748517 76640256000000000000000), (mkRat 62748517 97320960000000000000000), (mkRat (-62748517) 87588864000000000000000), (mkRat 62748517 69672960000000000000000), (mkRat (-62748517) 69672960000000000000000), (mkRat 62748517 69672960000000000000000), (mkRat (-62748517) 79626240000000000000000), (mkRat (-62748517) 76640256000000000000000), (mkRat 62748517 76640256000000000000000), (mkRat (-62748517) 69672960000000000000000), (mkRat 62748517 69672960000000000000000), (mkRat 62748517 69672960000000000000000), (mkRat 62748517 69672960000000000000000), (mkRat (-62748517) 61931520000000000000000)]
/-- Every simplex in group 1 of 8-atom row 89 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 8-atom row 89 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 8-atom row 89 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 6091309815130564390450971902221475913872522354407734632657900165856613177357218607771634659372536204088218684059 31730068619951291352945326913324772692470930548337217271235700112488233338834346995212462174010862819218948809346252800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart11
