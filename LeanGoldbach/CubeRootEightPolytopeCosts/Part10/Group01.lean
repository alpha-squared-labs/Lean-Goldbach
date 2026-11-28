/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 86. -/

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 8-atom row 86, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 6899200000000000000), (mkRat 9 6272000000000000000), (mkRat (-81) 50176000000000000000), (mkRat 9 5017600000000000000), (mkRat (-9) 6899200000000000000), (mkRat (-9) 13798400000000000000), (mkRat 9 12544000000000000000), (mkRat (-81) 100352000000000000000), (mkRat 81 114688000000000000000), (mkRat (-27) 37273600000000000000), (mkRat (-9) 11468800000000000000), (mkRat (-81) 114688000000000000000), (mkRat 27 32614400000000000000), (mkRat (-3) 2508800000000000000), (mkRat (-3) 1254400000000000000), (mkRat (-27) 27596800000000000000)]
/-- Every simplex in group 1 of 8-atom row 86 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 8-atom row 86 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 8-atom row 86 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 37790015248977469527349079805739439699411884021967465275714024443203091431 118414655815304813246840392188229868945058465101926401834610557697181618719948800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart10
