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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 42, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 8512000000000000000000), (mkRat 3 7168000000000000000000), (mkRat (-1) 1433600000000000000000), (mkRat (-9) 16755200000000000000000), (mkRat (-9) 21781760000000000000000), (mkRat 3 5445440000000000000000), (mkRat (-3) 4390400000000000000000), (mkRat 9 10662400000000000000000), (mkRat 9 8377600000000000000000), (mkRat (-3) 4188800000000000000000), (mkRat (-9) 10662400000000000000000), (mkRat 9 9900800000000000000000), (mkRat (-9) 10890880000000000000000), (mkRat 3 5445440000000000000000), (mkRat (-9) 16755200000000000000000), (mkRat (-9) 21781760000000000000000)]
/-- Every simplex in group 2 of 9-atom row 42 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 42 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 42 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 595055458219139358350854796403297328107713958626414602040170474851475147402722115819370653445157236989634852771092464180151433 615663147331677791020955088287498400686228981775511713505130327255546032681451930869824117452486564422883752980364305791858574600466176000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
