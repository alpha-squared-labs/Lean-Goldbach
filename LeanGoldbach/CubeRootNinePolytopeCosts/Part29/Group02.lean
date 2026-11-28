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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 3095337369600000000000000000), (mkRat (-815730721) 5158895616000000000000000000), (mkRat 815730721 4814969241600000000000000000), (mkRat (-62748517) 534996582400000000000000000), (mkRat (-62748517) 1230042562560000000000000000), (mkRat 815730721 24600851251200000000000000000), (mkRat (-62748517) 1294781644800000000000000000), (mkRat 62748517 1834273996800000000000000000), (mkRat (-4826809) 114642124800000000000000000), (mkRat 62748517 736985088000000000000000000), (mkRat (-62748517) 294794035200000000000000000), (mkRat 815730721 3537528422400000000000000000), (mkRat (-62748517) 687852748800000000000000000), (mkRat 4826809 76428083200000000000000000), (mkRat (-815730721) 5637695078400000000000000000), (mkRat 815730721 4832310067200000000000000000)]
/-- Every simplex in group 2 of 9-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 116877452411598200723305196333053534087019035302074249311364618710512511840986922208523276571135558099518945234987185520497667225298061384683118841604661 1128561062523422807532736007594485887962590334973176706279392503355086295909807519189049396978001982392805954196927976621263218799233691508450810598986878340300800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
