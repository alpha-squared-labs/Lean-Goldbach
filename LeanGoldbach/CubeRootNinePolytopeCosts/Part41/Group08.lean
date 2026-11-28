/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 151. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 151, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 296720793600000000000000000), (mkRat 62748517 233137766400000000000000000), (mkRat 62748517 149874278400000000000000000), (mkRat (-62748517) 431593881600000000000000000), (mkRat 62748517 296720793600000000000000000), (mkRat 815730721 4747532697600000000000000000), (mkRat 62748517 233137766400000000000000000), (mkRat 62748517 462422016000000000000000000), (mkRat (-815730721) 4855431168000000000000000000), (mkRat 815730721 7121299046400000000000000000), (mkRat (-62748517) 317915136000000000000000000), (mkRat (-62748517) 204374016000000000000000000), (mkRat 62748517 149874278400000000000000000)]
/-- Every simplex in group 8 of 9-atom row 151 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 151 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 151 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 200808476376441847451170619313296026545258582892354702447842482228103017750287351907826194511798982278017741116870466426971689016005997 1979395190054197796850355523685311720243071880972369410938461195690533177051915236426061628561500296383308949732055714929021485678855580465233920000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
