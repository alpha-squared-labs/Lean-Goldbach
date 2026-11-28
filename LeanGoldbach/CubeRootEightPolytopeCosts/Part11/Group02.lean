/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 90. -/

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 8-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 56056000000000000000), (mkRat 27 50960000000000000000), (mkRat 9 28028000000000000000), (mkRat (-9) 35672000000000000000), (mkRat (-27) 70070000000000000000), (mkRat 27 98098000000000000000), (mkRat 27 56056000000000000000), (mkRat (-27) 50960000000000000000), (mkRat (-9) 28028000000000000000), (mkRat (-81) 364364000000000000000), (mkRat 81 463736000000000000000), (mkRat 81 364364000000000000000), (mkRat 27 44844800000000000000), (mkRat (-27) 40768000000000000000), (mkRat (-9) 22422400000000000000), (mkRat 9 28537600000000000000)]
/-- Every simplex in group 2 of 8-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 8-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 8-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 347456569248297809708699410688320276352527703965949143306507452812436818146331 1942928849315169479330781546998918142002582535725063177076143904745180587516882854400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart11
