/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 160153600000000000000000), (mkRat (-9) 103628800000000000000000), (mkRat (-3) 9420800000000000000000), (mkRat 27 207257600000000000000000), (mkRat (-243) 1720400000000000000000000), (mkRat 243 2202112000000000000000000), (mkRat (-27) 129536000000000000000000), (mkRat 27 129536000000000000000000), (mkRat 3 9420800000000000000000), (mkRat (-27) 207257600000000000000000), (mkRat (-3) 11776000000000000000000), (mkRat (-3) 10362880000000000000000), (mkRat 27 227983360000000000000000), (mkRat 3 12953600000000000000000), (mkRat 81 450560000000000000000000), (mkRat 27 204800000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 7954547784131002122772072458814810816884003906778849400063857817076580332996985441477126301478439408145309029183014834693004727285368892987 19352817517535189810007158367870492330306210246150497824942765040291019903112434552443285726562581454840271042714658244707330733425151631153447895040000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
