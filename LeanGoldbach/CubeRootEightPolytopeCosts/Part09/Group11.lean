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
/-- Oriented projected determinants of the simplices in group 11 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 17920000000000000000), (mkRat 3 14560000000000000000), (mkRat (-1) 1680000000000000000), (mkRat 3 7280000000000000000), (mkRat (-1) 3600000000000000000), (mkRat 1 6400000000000000000), (mkRat 1 2880000000000000000), (mkRat (-1) 3520000000000000000), (mkRat 1 1680000000000000000), (mkRat (-3) 7280000000000000000), (mkRat 1 2640000000000000000), (mkRat 1 2880000000000000000), (mkRat (-1) 5120000000000000000), (mkRat (-1) 2304000000000000000), (mkRat 1 2816000000000000000), (mkRat (-3) 4928000000000000000)]
/-- Every simplex in group 11 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 71465957853741364795164864921055999986670002187178031417753614038900362583794706483 583720624802449905876923236235097794478011164011728096944915086166185084939554808063283200000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
