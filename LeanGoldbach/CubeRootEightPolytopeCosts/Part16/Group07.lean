/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 99. -/

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 8-atom row 99, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 4928000000000000000), (mkRat 1 448000000000000000), (mkRat (-1) 616000000000000000), (mkRat 27 17248000000000000000), (mkRat (-3) 1568000000000000000), (mkRat (-3) 1568000000000000000), (mkRat 9 9856000000000000000), (mkRat (-1) 896000000000000000), (mkRat 1 1232000000000000000), (mkRat (-3) 8008000000000000000), (mkRat 3 6776000000000000000), (mkRat (-3) 6160000000000000000), (mkRat (-27) 88088000000000000000), (mkRat (-3) 4928000000000000000), (mkRat 3 4480000000000000000), (mkRat (-3) 4480000000000000000)]
/-- Every simplex in group 7 of 8-atom row 99 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 8-atom row 99 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 8-atom row 99 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 44456634937418861410383530631720495277120202480345342345571202040951525647673 108614614611277226456168485209842288668263112746594808351540566911544894215955079680000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
