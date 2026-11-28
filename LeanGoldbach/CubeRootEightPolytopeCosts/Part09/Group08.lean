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
/-- Oriented projected determinants of the simplices in group 8 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 9856000000000000000), (mkRat 1 11968000000000000000), (mkRat 3 19712000000000000000), (mkRat (-1) 5632000000000000000), (mkRat (-3) 31116800000000000000), (mkRat 1 7321600000000000000), (mkRat 1 11648000000000000000), (mkRat (-1) 14144000000000000000), (mkRat (-1) 9318400000000000000), (mkRat (-3) 14336000000000000000), (mkRat 1 4096000000000000000), (mkRat 1 5734400000000000000), (mkRat 27 68992000000000000000), (mkRat (-9) 27596800000000000000), (mkRat (-3) 8624000000000000000), (mkRat 27 157696000000000000000)]
/-- Every simplex in group 8 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 361199556867509566516823926604624546948537163048573505724961517860675338406773731721071287607489493424671 5802980332956448152960888097506374101308271967809202246579606709324356810016036848209348804989557039042017689600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
