/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 105. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 105, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 4577977958400000000000000000), (mkRat 815730721 4577977958400000000000000000), (mkRat (-815730721) 5798772080640000000000000000), (mkRat (-62748517) 305198530560000000000000000), (mkRat 815730721 4891397324800000000000000000), (mkRat (-815730721) 14674191974400000000000000000), (mkRat 815730721 13206772776960000000000000000), (mkRat (-815730721) 11653034803200000000000000000), (mkRat 815730721 7491236659200000000000000000), (mkRat (-815730721) 7491236659200000000000000000), (mkRat 815730721 534097428480000000000000000), (mkRat (-62748517) 59344158720000000000000000), (mkRat (-815730721) 534097428480000000000000000), (mkRat 62748517 76299632640000000000000000), (mkRat 62748517 76299632640000000000000000), (mkRat (-62748517) 152599265280000000000000000)]
/-- Every simplex in group 2 of 9-atom row 105 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 105 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 105 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 3614053505260716881363849764252704714809856346110495924702908646210952747088498388444446576465515817983901418941470018396649052689796877699388994942829606133 6775774771856871288640478997587965231825403563399868761199527345089182972016517376996598692613612981483106993691553094256906078931002981531156270587364232543936184320000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
