/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 91. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 91, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 1049119948800000000000000000), (mkRat (-815730721) 667621785600000000000000000), (mkRat 815730721 728314675200000000000000000), (mkRat 815730721 917979955200000000000000000), (mkRat 815730721 917979955200000000000000000), (mkRat 815730721 1019977728000000000000000000), (mkRat 815730721 667621785600000000000000000), (mkRat (-815730721) 728314675200000000000000000), (mkRat (-815730721) 2269914071040000000000000000), (mkRat 815730721 1001432678400000000000000000), (mkRat 815730721 2621932830720000000000000000), (mkRat (-815730721) 1092472012800000000000000000), (mkRat (-815730721) 2670487142400000000000000000), (mkRat 815730721 1251790848000000000000000000), (mkRat (-815730721) 4539828142080000000000000000), (mkRat 815730721 1553737973760000000000000000)]
/-- Every simplex in group 5 of 9-atom row 91 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 91 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 91 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 4071656361452472481755963589541115310056667782608451631464720631188766248149985804918459119063427498458892938683608899485973156554227992574355055734128149 5158039842178217305894087412506791845626207737933638381723105701092146111574577256394867801018299355057771779473830402004225098882924878613962385781692193686159360000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
