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
/-- Oriented projected determinants of the simplices in group 1 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 9011200000000000000), (mkRat (-3) 10649600000000000000), (mkRat (-1) 4505600000000000000), (mkRat 1 6963200000000000000), (mkRat 3 18636800000000000000), (mkRat (-3) 24371200000000000000), (mkRat (-1) 3584000000000000000), (mkRat 3 17920000000000000000), (mkRat 1 3942400000000000000), (mkRat 9 63078400000000000000), (mkRat (-3) 28672000000000000000), (mkRat 3 34816000000000000000), (mkRat (-27) 99123200000000000000), (mkRat 27 117145600000000000000), (mkRat (-3) 10841600000000000000), (mkRat (-27) 173465600000000000000)]
/-- Every simplex in group 1 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 16274042325791958327427095792584990440086801103695016811176334127842391402976640649093034026935669 233160364422010868651424381429278978599515417847435264291716230688209054677283861003169690041274906378240000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
