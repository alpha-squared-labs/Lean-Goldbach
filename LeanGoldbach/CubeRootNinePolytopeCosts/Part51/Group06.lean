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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 12390400000000000000000), (mkRat 9 302790400000000000000000), (mkRat (-9) 210636800000000000000000), (mkRat 1 8905600000000000000000), (mkRat (-1) 13358400000000000000000), (mkRat (-1) 3683680000000000000000), (mkRat 1 3181360000000000000000), (mkRat 3 18418400000000000000000), (mkRat (-3) 15584800000000000000000), (mkRat 3 15584800000000000000000), (mkRat 27 239439200000000000000000), (mkRat (-27) 174137600000000000000000), (mkRat (-9) 47887840000000000000000), (mkRat 9 41357680000000000000000), (mkRat 81 487585280000000000000000), (mkRat (-81) 289503760000000000000000)]
/-- Every simplex in group 6 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 2586231860041397663983741741208194682194524781971204431297441994270177398904806147077411550322277162374859035210622806435159395450335108150160220248557 27339553330693171394921693550103941492321634660394119812068553321829808347073821963905205008814392121746460185343026973240724568837607163905938064188911471112192000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
