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
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 52183040000000000000000), (mkRat (-1) 4804800000000000000000), (mkRat 1 5125120000000000000000), (mkRat 1 4804800000000000000000), (mkRat (-1) 5125120000000000000000), (mkRat 1 8008000000000000000000), (mkRat 1 3727360000000000000000), (mkRat (-9) 26091520000000000000000), (mkRat (-3) 12812800000000000000000), (mkRat 9 41000960000000000000000), (mkRat (-9) 52183040000000000000000), (mkRat (-9) 41000960000000000000000), (mkRat 9 26091520000000000000000), (mkRat 3 9856000000000000000000), (mkRat (-9) 31539200000000000000000), (mkRat 81 536166400000000000000000)]
/-- Every simplex in group 5 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 162342507425987688028506187279829223601205641368982404834639524750155069706323791183471386184652512270496993585229 678894062949470303296810429576063759147499273713219034793071088725115578962764476984153312493917430666540573722878058987520000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
