/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 10716160000000000000000), (mkRat 1 6362720000000000000000), (mkRat 1 11481600000000000000000), (mkRat (-1) 9715200000000000000000), (mkRat (-1) 11827200000000000000000), (mkRat (-1) 17740800000000000000000), (mkRat 1 23347200000000000000000), (mkRat 1 25804800000000000000000), (mkRat 1 11827200000000000000000), (mkRat (-9) 220211200000000000000000), (mkRat 3 67020800000000000000000), (mkRat (-1) 6476800000000000000000), (mkRat 1 9715200000000000000000), (mkRat 9 37506560000000000000000), (mkRat (-9) 22269520000000000000000), (mkRat (-3) 13395200000000000000000)]
/-- Every simplex in group 3 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 148530051661164557524229171919009318156544145557989844574891940846423362368364176087093684672721463991742817061457993296079889076624268382095941 2056839051108666862573989298557151929655224398701960733410849943689052148847950832202297900337561580319315035585378854722101729228896407068381069378809630720000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
