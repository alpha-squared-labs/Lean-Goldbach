/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 391000000000000000000000), (mkRat 81 500480000000000000000000), (mkRat (-9) 29440000000000000000000), (mkRat 27 312800000000000000000000), (mkRat (-27) 400384000000000000000000), (mkRat 27 259072000000000000000000), (mkRat 9 23552000000000000000000), (mkRat (-81) 518144000000000000000000), (mkRat 9 25088000000000000000000), (mkRat (-9) 20070400000000000000000), (mkRat 1 1433600000000000000000), (mkRat (-9) 34260800000000000000000), (mkRat 9 57702400000000000000000), (mkRat (-1) 4121600000000000000000), (mkRat 1 2355200000000000000000), (mkRat (-9) 51814400000000000000000)]
/-- Every simplex in group 3 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 2157430754143032936705080496965347634317387123685596486873607624539123413150637639433358044150100376552034629900890145758868165406608094082104516093047 3680979771932831264787218177021725872095349939875565666452143945518389995117222678380528398676340245489445743544850536190070210861629910037932677178415922380800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
