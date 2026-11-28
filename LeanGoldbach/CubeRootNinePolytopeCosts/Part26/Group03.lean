/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 20258560000000000000000), (mkRat 9 18088000000000000000000), (mkRat 3 7616000000000000000000), (mkRat (-3) 8960000000000000000000), (mkRat (-9) 14896000000000000000000), (mkRat 9 15680000000000000000000), (mkRat (-27) 76160000000000000000000), (mkRat 27 89600000000000000000000), (mkRat 9 43520000000000000000000), (mkRat (-9) 51200000000000000000000), (mkRat 27 191488000000000000000000), (mkRat (-27) 129536000000000000000000), (mkRat (-9) 47872000000000000000000), (mkRat 9 56320000000000000000000), (mkRat 3 16192000000000000000000), (mkRat (-3) 14080000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 44284983568579458935242330474172484617643318084668219189343834855011349028023467046188267982223491310912969707292569985826362956935633652200807 119645741545793638786019452654249447300581636614164466078848614200134165903095348141953090753036741743421619281123817048631929079107597401993962020925440000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
