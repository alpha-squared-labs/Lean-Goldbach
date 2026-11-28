/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5420800000000000000000), (mkRat 1 8470000000000000000000), (mkRat 3 16940000000000000000000), (mkRat (-9) 54208000000000000000000), (mkRat 81 921536000000000000000000), (mkRat 9 121139200000000000000000), (mkRat 3 15142400000000000000000), (mkRat (-1) 6988800000000000000000), (mkRat 1 7454720000000000000000), (mkRat (-9) 52183040000000000000000), (mkRat 1 4804800000000000000000), (mkRat (-1) 5125120000000000000000), (mkRat (-1) 4804800000000000000000), (mkRat 1 5125120000000000000000), (mkRat (-1) 8008000000000000000000), (mkRat (-1) 3727360000000000000000)]
/-- Every simplex in group 7 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 1140587644552548852457708684369507735910081526118877514041699960370088057110983830415622494417008971080774276483851054370450947 6540264642567528753042315551472869080195398587458910631944997802239938075763024734066275177919567017567498175859457378042063737937920000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
