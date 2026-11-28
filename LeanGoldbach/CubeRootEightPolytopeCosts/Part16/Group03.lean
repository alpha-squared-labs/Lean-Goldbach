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
/-- Oriented projected determinants of the simplices in group 3 of 8-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 4900000000000000000), (mkRat (-81) 39200000000000000000), (mkRat (-9) 7700000000000000000), (mkRat 81 54880000000000000000), (mkRat 243 219520000000000000000), (mkRat (-27) 35200000000000000000), (mkRat 27 35200000000000000000), (mkRat (-27) 35200000000000000000), (mkRat (-27) 35200000000000000000), (mkRat 3 4400000000000000000), (mkRat (-3) 4400000000000000000), (mkRat 3 4400000000000000000), (mkRat (-27) 49280000000000000000), (mkRat 81 86240000000000000000), (mkRat (-81) 101920000000000000000), (mkRat 27 50960000000000000000)]
/-- Every simplex in group 3 of 8-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 8-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 8-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 42518889865114011521378015536967600842004870534000981999517997055256594558011558678339449 167447746362344597218586145543422541675363996147854067632838938838751374566776707718995330268896000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
