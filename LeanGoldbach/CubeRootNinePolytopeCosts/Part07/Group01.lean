/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 42. -/

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 42, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 4390400000000000000000), (mkRat 9 10662400000000000000000), (mkRat 9 8377600000000000000000), (mkRat (-3) 4188800000000000000000), (mkRat 1 837760000000000000000), (mkRat (-1) 1066240000000000000000), (mkRat (-1) 1256640000000000000000), (mkRat 1 1254400000000000000000), (mkRat (-3) 8341760000000000000000), (mkRat 9 23833600000000000000000), (mkRat (-1) 1332800000000000000000), (mkRat 1 1237600000000000000000), (mkRat (-1) 1361360000000000000000), (mkRat 1 2042040000000000000000), (mkRat 1 1568000000000000000000), (mkRat (-1) 1792000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 42 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 42 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 42 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 9366887816146776656347741745375496978909669757085544735584896672693370534681134896991590639912142528011624278917529499820301 8564871935056074015839800737223791171576016931410555752526362981460133024210051411445998360631973482151410638843038623945659384785536000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
