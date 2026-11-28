/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 46. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 46, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 683356979200000000000000000), (mkRat (-62748517) 539492352000000000000000000), (mkRat (-815730721) 2549101363200000000000000000), (mkRat 815730721 4248502272000000000000000000), (mkRat (-815730721) 2427715584000000000000000000), (mkRat 815730721 3468165120000000000000000000), (mkRat 815730721 6150212812800000000000000000), (mkRat 815730721 4855431168000000000000000000), (mkRat (-815730721) 3468165120000000000000000000), (mkRat 62748517 229284249600000000000000000), (mkRat (-4826809) 14330265600000000000000000), (mkRat (-62748517) 311171481600000000000000000), (mkRat 62748517 512517734400000000000000000), (mkRat (-815730721) 4612659609600000000000000000), (mkRat (-815730721) 6150212812800000000000000000), (mkRat (-815730721) 4855431168000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 46 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 46 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 46 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 3281619807925586113942327523739582924919316057904043151591438800305268121238373909835813874377704271139712058405131681186740875765760891499601 9962209022491702781345040804315804174985252086796068440464991087968862209659760742280440920238263011388416663010163900573933450228464025591763896893440000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
