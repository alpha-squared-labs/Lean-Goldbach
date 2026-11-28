/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 71. -/

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 71, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 27968000000000000000000), (mkRat (-3) 17480000000000000000000), (mkRat (-9) 9568000000000000000000), (mkRat (-9) 13984000000000000000000), (mkRat 9 27968000000000000000000), (mkRat 3 17480000000000000000000), (mkRat (-9) 24494080000000000000000), (mkRat (-9) 35799040000000000000000), (mkRat 9 71598080000000000000000), (mkRat 3 6225920000000000000000), (mkRat (-3) 12451840000000000000000), (mkRat 3 12451840000000000000000), (mkRat 9 7654400000000000000000), (mkRat 9 11187200000000000000000), (mkRat (-9) 22374400000000000000000), (mkRat (-3) 13984000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 71 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 71 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 71 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 30389415693641760944690545720209673356425549061032880170763320864044899509323733774050944827316459713 45242601412740159713122458745739517912080708154886479166785383273658176427071917025862725919179395245465600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
