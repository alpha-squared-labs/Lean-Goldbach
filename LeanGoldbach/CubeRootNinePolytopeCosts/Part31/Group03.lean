/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 2541000000000000000000), (mkRat (-1) 4235000000000000000000), (mkRat (-3) 8470000000000000000000), (mkRat 27 143990000000000000000000), (mkRat 9 71995000000000000000000), (mkRat 81 662354000000000000000000), (mkRat (-9) 60569600000000000000000), (mkRat (-3) 7571200000000000000000), (mkRat 1 3494400000000000000000), (mkRat (-1) 1965600000000000000000), (mkRat (-1) 3276000000000000000000), (mkRat (-1) 2096640000000000000000), (mkRat (-3) 13249600000000000000000), (mkRat (-1) 5096000000000000000000), (mkRat (-1) 1663200000000000000000), (mkRat (-1) 2772000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 3190004922172295834792823660159118931165988060438070453743168096500490155351490481055366892300735956491683109468530794585244212629537 9799265423026797745840027558059869683017301767459804596375421554572761954406672765165068759133665431754755031051804239151893891187742740480000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
