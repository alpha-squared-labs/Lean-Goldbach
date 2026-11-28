/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 51. -/

namespace LeanGoldbach.CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 51, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 7629963264000000000000000000), (mkRat 815730721 1634992128000000000000000000), (mkRat (-815730721) 3814981632000000000000000000), (mkRat 815730721 9537454080000000000000000000), (mkRat (-815730721) 2102132736000000000000000000), (mkRat 815730721 4904976384000000000000000000), (mkRat 815730721 2627665920000000000000000000), (mkRat 815730721 1634992128000000000000000000), (mkRat (-815730721) 3814981632000000000000000000), (mkRat 815730721 9537454080000000000000000000), (mkRat 62748517 205007093760000000000000000), (mkRat (-62748517) 263580549120000000000000000), (mkRat (-815730721) 1640056750080000000000000000), (mkRat (-815730721) 3982994964480000000000000000), (mkRat (-815730721) 1742560296960000000000000000)]
/-- Every simplex in group 7 of 9-atom row 51 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 51 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 51 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 45998607866157976099837139527098011702200532523287289704756260513501578843479397953522704460836207177298721192071642212875297074867624352304098964468649191171902287917 123436093192093196646548090708588852926934933974271781773288190551672179780913915036839928668808208633296665103901355582849503842201317565803385601895128407723223312268001280000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart12
