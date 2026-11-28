/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 85. -/

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 78848000000000000000), (mkRat 9 95744000000000000000), (mkRat 27 157696000000000000000), (mkRat (-9) 45056000000000000000), (mkRat (-27) 248934400000000000000), (mkRat 9 58572800000000000000), (mkRat 27 98560000000000000000), (mkRat (-9) 49280000000000000000), (mkRat (-3) 8960000000000000000), (mkRat (-27) 157696000000000000000), (mkRat 9 45056000000000000000), (mkRat 3 9856000000000000000), (mkRat 81 173465600000000000000), (mkRat (-81) 205004800000000000000), (mkRat 9 18972800000000000000), (mkRat 81 303564800000000000000)]
/-- Every simplex in group 3 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 47839209204789848354890665779560065207475318845406605466119877139521163239834750299710927177721081754608076151 566225214741172636736101561985963197568736768114291849404493209004282033633036039113103052467921180091920898196766720000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
