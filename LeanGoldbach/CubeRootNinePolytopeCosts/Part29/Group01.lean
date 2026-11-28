/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 97. -/

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 6725671321600000000000000000), (mkRat 815730721 7516926771200000000000000000), (mkRat (-815730721) 3783190118400000000000000000), (mkRat 815730721 6305316864000000000000000000), (mkRat (-815730721) 7047118848000000000000000000), (mkRat 815730721 4932983193600000000000000000), (mkRat (-62748517) 478349885440000000000000000), (mkRat 815730721 9566997708800000000000000000), (mkRat (-815730721) 8559945318400000000000000000), (mkRat 815730721 3095337369600000000000000000), (mkRat (-815730721) 5158895616000000000000000000), (mkRat 815730721 4814969241600000000000000000), (mkRat (-62748517) 717524828160000000000000000), (mkRat 815730721 14350496563200000000000000000), (mkRat (-815730721) 12839917977600000000000000000), (mkRat 62748517 802494873600000000000000000)]
/-- Every simplex in group 1 of 9-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 812080320598196039481648653015248821380175817230530909179755374624948406302578384075164900212076523147166637462366952210099358477236018567 7508232003569329125262003030131839415327851267399964672003992062114772754654779666109342312411345518162227922998102703929158853154106017279492751360000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
