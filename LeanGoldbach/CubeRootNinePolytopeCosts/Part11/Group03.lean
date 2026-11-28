/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 20801200000000000000000), (mkRat 9 45220000000000000000000), (mkRat (-9) 40460000000000000000000), (mkRat (-3) 12920000000000000000000), (mkRat (-3) 14470400000000000000000), (mkRat 3 10336000000000000000000), (mkRat (-3) 22610000000000000000000), (mkRat 3 20230000000000000000000), (mkRat 9 90440000000000000000000), (mkRat (-27) 144704000000000000000000), (mkRat 27 226100000000000000000000), (mkRat (-27) 202300000000000000000000), (mkRat (-81) 904400000000000000000000), (mkRat 27 180880000000000000000000), (mkRat 27 231526400000000000000000), (mkRat (-27) 165376000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 9167396484559089119122644841339917333414249850459481196575808823861140013170232160617376476476516588583883034439 26144023349154314691890377388451715733416537305312708563723371980208605041505360727082305509737177679005847620279629377120000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
