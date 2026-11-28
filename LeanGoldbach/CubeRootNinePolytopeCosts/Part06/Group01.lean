/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 39. -/

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 39, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 424673280000000000000000000), (mkRat (-62748517) 660602880000000000000000000), (mkRat 815730721 5945425920000000000000000000), (mkRat (-62748517) 796262400000000000000000000), (mkRat 62748517 1238630400000000000000000000), (mkRat 815730721 8758886400000000000000000000), (mkRat (-62748517) 297271296000000000000000000), (mkRat 62748517 462422016000000000000000000), (mkRat (-815730721) 4161798144000000000000000000), (mkRat 815730721 4161798144000000000000000000), (mkRat 62748517 264241152000000000000000000), (mkRat (-62748517) 411041792000000000000000000), (mkRat 815730721 3699376128000000000000000000), (mkRat (-815730721) 3699376128000000000000000000), (mkRat 815730721 4756340736000000000000000000), (mkRat (-62748517) 158544691200000000000000000)]
/-- Every simplex in group 1 of 9-atom row 39 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 39 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 39 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 13990608561936161664286748334448986365804849917756734150197567651384302936613746991474573304427099323765163396346138969857598942552529547 36158370110464367578108208680025466149998031878538473186942406578554190449749310791909462990233690274863243382919375102087434004044675662479360000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart06
