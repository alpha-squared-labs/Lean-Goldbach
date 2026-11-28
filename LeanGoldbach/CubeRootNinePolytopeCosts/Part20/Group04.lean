/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 77. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 77, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 169114337280000000000000000), (mkRat (-815730721) 6603386388480000000000000000), (mkRat 815730721 6991820881920000000000000000), (mkRat 815730721 1812694302720000000000000000), (mkRat 815730721 1812694302720000000000000000), (mkRat (-815730721) 1208462868480000000000000000), (mkRat (-815730721) 1035825315840000000000000000), (mkRat 62748517 147975045120000000000000000)]
/-- Every simplex in group 4 of 9-atom row 77 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 77 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 77 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 103738888193922788423788183255661645940275387185738393489655727866615395386302411931629303353299854750672567 346530068732932639813199355406058930885329016998683513758132866980852791576477123441274159053927672087368473748124467200) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
