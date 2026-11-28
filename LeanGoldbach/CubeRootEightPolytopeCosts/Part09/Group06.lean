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
/-- Oriented projected determinants of the simplices in group 6 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 46592000000000000000), (mkRat 3 8624000000000000000), (mkRat (-9) 34496000000000000000), (mkRat 9 78848000000000000000), (mkRat 9 116480000000000000000), (mkRat (-9) 141440000000000000000), (mkRat (-9) 93184000000000000000), (mkRat (-9) 30976000000000000000), (mkRat 9 36608000000000000000), (mkRat (-1) 3388000000000000000), (mkRat (-9) 54208000000000000000), (mkRat 1 1936000000000000000), (mkRat (-1) 2156000000000000000), (mkRat 3 8624000000000000000), (mkRat (-3) 19712000000000000000), (mkRat (-1) 1232000000000000000)]
/-- Every simplex in group 6 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 6891290901537842847001417733453798878133851467459381416280399824520534213188856545604724223236340101 72982857557945829477177318505516979180840664329288751000230633543129839267278378174379966787271956742144000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
