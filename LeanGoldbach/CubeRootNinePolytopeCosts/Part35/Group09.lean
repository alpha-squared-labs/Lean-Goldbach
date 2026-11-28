/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 117. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 117, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 550502400000000000000000000), (mkRat 62748517 55050240000000000000000000), (mkRat 815730721 825753600000000000000000000), (mkRat 815730721 605552640000000000000000000), (mkRat (-62748517) 60555264000000000000000000), (mkRat (-815730721) 645922816000000000000000000), (mkRat (-815730721) 904291942400000000000000000), (mkRat 815730721 481689600000000000000000000), (mkRat (-62748517) 48168960000000000000000000), (mkRat (-815730721) 722534400000000000000000000), (mkRat 815730721 650280960000000000000000000), (mkRat (-815730721) 1582510899200000000000000000)]
/-- Every simplex in group 9 of 9-atom row 117 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 117 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 117 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 766984546356524981661368707243924296509810024522795929565842849595900862247568576340756810701248048396486492886755479717673140414303301 940085041515185958003182061082183711797288808382151991245507617998060513754263998190270492121871529730996326271929921452265177030082106545405952000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
