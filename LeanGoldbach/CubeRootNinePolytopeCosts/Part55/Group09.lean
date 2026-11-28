/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 216. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 216, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 387420489 9371648000000000000000000), (mkRat (-387420489) 15228928000000000000000000), (mkRat (-1162261467) 103088128000000000000000000), (mkRat 387420489 1874329600000000000000000), (mkRat (-387420489) 3045785600000000000000000), (mkRat 1162261467 16751820800000000000000000), (mkRat (-1162261467) 1874329600000000000000000), (mkRat 1162261467 3045785600000000000000000), (mkRat (-3486784401) 16751820800000000000000000), (mkRat 3486784401 3748659200000000000000000), (mkRat (-3486784401) 3748659200000000000000000), (mkRat (-3486784401) 3748659200000000000000000)]
/-- Every simplex in group 9 of 9-atom row 216 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 216 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 216 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 2232229509204464904513370339775938447832199337803813741357191289280774844722382397216152121978311791210533 18276967671781155547137290340205465338799755838643411579607481104053610858821191992461472177170864269046608691200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
