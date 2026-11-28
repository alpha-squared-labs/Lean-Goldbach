/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 97. -/

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 8-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 81 61600000000000000000), (mkRat (-81) 61600000000000000000), (mkRat (-729) 492800000000000000000), (mkRat 81 49280000000000000000), (mkRat (-81) 44800000000000000000), (mkRat (-81) 61600000000000000000), (mkRat 81 62720000000000000000), (mkRat 81 62720000000000000000), (mkRat (-81) 71680000000000000000), (mkRat 81 70400000000000000000), (mkRat (-9) 7040000000000000000), (mkRat 9 10240000000000000000), (mkRat (-81) 101920000000000000000), (mkRat 243 407680000000000000000), (mkRat (-81) 101920000000000000000), (mkRat 81 116480000000000000000)]
/-- Every simplex in group 1 of 8-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 8-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 8-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 919518493156725404332316051006033663290088467777710187686944432449513321 3004176596274251840093122829481578229963497210154488623103701396554624504751728000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
