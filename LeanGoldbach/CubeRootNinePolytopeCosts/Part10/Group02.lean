/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 45. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 45, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 1569592442880000000000000000), (mkRat (-815730721) 3587639869440000000000000000), (mkRat 815730721 998831554560000000000000000), (mkRat (-815730721) 1872809164800000000000000000), (mkRat (-815730721) 665887703040000000000000000), (mkRat 815730721 1605264998400000000000000000), (mkRat (-815730721) 2675441664000000000000000000), (mkRat (-815730721) 1284211998720000000000000000), (mkRat 815730721 665887703040000000000000000), (mkRat 815730721 998831554560000000000000000), (mkRat (-815730721) 915595591680000000000000000), (mkRat (-815730721) 1373393387520000000000000000), (mkRat 815730721 610397061120000000000000000), (mkRat 815730721 915595591680000000000000000), (mkRat 815730721 712129904640000000000000000), (mkRat (-815730721) 1220794122240000000000000000)]
/-- Every simplex in group 2 of 9-atom row 45 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 45 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 45 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 8329473247495351126122789310081077056673193884303479395080610886513744881142653977176879105307348572363950784848161475517427779 6458764714177262072152955886389830456636284525942696375131535935218467386800502032447850119369638757098686035551340551822794621410344960000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
