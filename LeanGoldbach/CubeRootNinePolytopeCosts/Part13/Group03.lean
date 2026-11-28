/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 52. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 52, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 147347200000000000000000), (mkRat (-9) 90675200000000000000000), (mkRat (-9) 67020800000000000000000), (mkRat 9 124678400000000000000000), (mkRat 27 181350400000000000000000), (mkRat 27 134041600000000000000000), (mkRat (-27) 92153600000000000000000), (mkRat (-9) 90675200000000000000000), (mkRat (-9) 67020800000000000000000), (mkRat 9 124678400000000000000000), (mkRat (-27) 95334400000000000000000), (mkRat 3 9533440000000000000000), (mkRat (-3) 15662080000000000000000), (mkRat (-9) 25088000000000000000000), (mkRat 9 42649600000000000000000), (mkRat (-3) 8529920000000000000000)]
/-- Every simplex in group 3 of 9-atom row 52 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 52 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 52 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 4328412993555825131530641841453506835365837326113321360316583351885224106418453759989887587923995873121829264939250960345252838000660379271890102452774894679875347 12023433072871429524125012989690131810296828055168358058506081223916460991960886761714207536326940995716174981218883380681918138513303861369411692706606192421739630420097536000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
