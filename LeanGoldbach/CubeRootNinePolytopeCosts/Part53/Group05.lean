/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 197. -/

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 197, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 43124156006400000000000000000), (mkRat 62748517 754974720000000000000000000), (mkRat (-62748517) 1132462080000000000000000000), (mkRat 815730721 13589544960000000000000000000), (mkRat (-62748517) 830472192000000000000000000), (mkRat 62748517 1245708288000000000000000000), (mkRat 815730721 6643777536000000000000000000), (mkRat (-62748517) 1321205760000000000000000000), (mkRat 62748517 1981808640000000000000000000), (mkRat (-815730721) 23781703680000000000000000000), (mkRat 815730721 38050725888000000000000000000), (mkRat (-62748517) 283115520000000000000000000), (mkRat 62748517 424673280000000000000000000), (mkRat (-815730721) 5096079360000000000000000000), (mkRat 62748517 311427072000000000000000000), (mkRat (-62748517) 467140608000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 197 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 197 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 197 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 72155926618572810710811783195604391690588683604368805216862676475240917995098302699244006724275691498661031478675526376961465776120962981 1952200289704129483667247683621100212481777546330652835296207979448968715641563867597606926550882802148692444477764487157588581048178364762816512000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
