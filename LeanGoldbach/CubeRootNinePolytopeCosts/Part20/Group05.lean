/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 78. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 78, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 130000000000000000000000), (mkRat (-9) 52000000000000000000000), (mkRat (-27) 460000000000000000000000), (mkRat 9 195500000000000000000000), (mkRat 1 8000000000000000000000), (mkRat (-1) 8500000000000000000000), (mkRat (-3) 52000000000000000000000), (mkRat 3 20800000000000000000000), (mkRat (-3) 20800000000000000000000), (mkRat (-3) 22400000000000000000000), (mkRat 3 23800000000000000000000), (mkRat 27 291200000000000000000000), (mkRat (-27) 515200000000000000000000), (mkRat 81 1288000000000000000000000), (mkRat (-27) 364000000000000000000000), (mkRat 9 145600000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 78 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 78 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 78 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 189165616898506876826673845141959620640472046359924144056243794646113446681652870895956805770294296779656575409434349340270903 1325924240140693593799905273856434269965635470727448364719202975266497689028962282700980721547881327438324249241987714985087036160000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
