/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 433664000000000000000000), (mkRat 27 309760000000000000000000), (mkRat (-3) 19360000000000000000000), (mkRat 9 108416000000000000000000), (mkRat (-27) 542080000000000000000000), (mkRat (-9) 85184000000000000000000), (mkRat (-9) 54208000000000000000000), (mkRat 27 271040000000000000000000), (mkRat (-3) 19360000000000000000000), (mkRat 9 37945600000000000000000), (mkRat (-27) 189728000000000000000000), (mkRat 3 13552000000000000000000), (mkRat (-3) 13552000000000000000000), (mkRat (-1) 10241000000000000000000), (mkRat 1 8778000000000000000000), (mkRat 1 17248000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 27134971828282292953800857884547550622387180552115175806220750010195780322687286854302222526375461020600340648838313817 86581099447583880712506462010431487355430591027145433796811285152785107822647802751502773482543213434278850640987912263704870304000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
