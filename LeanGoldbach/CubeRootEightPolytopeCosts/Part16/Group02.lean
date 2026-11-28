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
/-- Oriented projected determinants of the simplices in group 2 of 8-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 43120000000000000000), (mkRat (-81) 43120000000000000000), (mkRat 81 61600000000000000000), (mkRat 81 53900000000000000000), (mkRat 81 53900000000000000000), (mkRat (-81) 39200000000000000000), (mkRat (-9) 7700000000000000000), (mkRat 9 7700000000000000000), (mkRat (-81) 50960000000000000000), (mkRat 243 203840000000000000000), (mkRat 81 50960000000000000000), (mkRat 81 44800000000000000000), (mkRat 81 61600000000000000000), (mkRat 81 61600000000000000000), (mkRat (-81) 62720000000000000000), (mkRat (-9) 7700000000000000000)]
/-- Every simplex in group 2 of 8-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 8-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 8-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 577160646630962949073194441221183964564240816436682589387532655468994551747225249 1490603863768381871345042560759644222077514310387858076595240288599047247993900341250688000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
