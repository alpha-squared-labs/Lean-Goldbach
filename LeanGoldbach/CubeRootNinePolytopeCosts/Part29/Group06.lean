/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 98. -/

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 98, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 78478400000000000000000), (mkRat 81 255054800000000000000000), (mkRat 27 61661600000000000000000), (mkRat 27 60368000000000000000000), (mkRat (-81) 196196000000000000000000), (mkRat 9 14014000000000000000000), (mkRat 243 1098697600000000000000000), (mkRat (-729) 3570767200000000000000000), (mkRat (-243) 863262400000000000000000), (mkRat 81 265619200000000000000000), (mkRat 27 62782720000000000000000), (mkRat (-81) 204043840000000000000000), (mkRat (-27) 49329280000000000000000), (mkRat (-27) 48294400000000000000000), (mkRat 81 156956800000000000000000), (mkRat (-9) 11211200000000000000000)]
/-- Every simplex in group 6 of 9-atom row 98 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 98 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 98 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 7754643982243202198439640821795467556759447827812278252452489420886450877068904897147521053356841 12525952523696404683057913313872559373551985963948181112142813028120665816990627827845400086430413506050250000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
