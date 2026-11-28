/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 40. -/

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 40, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 107800000000000000000000), (mkRat 27 172480000000000000000000), (mkRat (-81) 275968000000000000000000), (mkRat 81 394240000000000000000000), (mkRat (-729) 3153920000000000000000000), (mkRat (-27) 78400000000000000000000), (mkRat 243 862400000000000000000000), (mkRat (-243) 1379840000000000000000000), (mkRat 729 2207744000000000000000000), (mkRat (-729) 3153920000000000000000000), (mkRat 6561 25231360000000000000000000), (mkRat (-729) 3604480000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 40 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 40 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 40 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 1613805045518561555068697020400883924188969592383459293967230418768537380683244602410107 2779233887765495331397438306697313219941985450022595750021242217153349727112976075741054468556800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart06
