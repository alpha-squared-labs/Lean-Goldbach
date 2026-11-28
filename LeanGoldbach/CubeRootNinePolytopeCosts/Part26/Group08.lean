/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 94. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 118688317440000000000000000), (mkRat 62748517 148360396800000000000000000), (mkRat 62748517 95374540800000000000000000), (mkRat (-815730721) 2373766348800000000000000000), (mkRat 815730721 1525992652800000000000000000), (mkRat (-815730721) 1716741734400000000000000000), (mkRat (-62748517) 114449448960000000000000000), (mkRat (-62748517) 107296358400000000000000000), (mkRat 815730721 1582510899200000000000000000), (mkRat (-815730721) 1186883174400000000000000000), (mkRat (-815730721) 678218956800000000000000000), (mkRat (-62748517) 67821895680000000000000000), (mkRat (-62748517) 84777369600000000000000000), (mkRat 62748517 54499737600000000000000000), (mkRat 62748517 130799370240000000000000000), (mkRat 62748517 122624409600000000000000000)]
/-- Every simplex in group 8 of 9-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 3059357803114099260905604829087571159365265233865544714018827340118575541710367359458454025424314368457941448307983794497 5175932266745015889222657847536092386953256045231781359091620097614862898486866447343216147121131406373493742255828283910770393088000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
