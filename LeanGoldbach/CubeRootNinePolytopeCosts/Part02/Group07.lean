/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 31. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 185494400000000000000000), (mkRat 27 142688000000000000000000), (mkRat (-243) 1141504000000000000000000), (mkRat 9 23296000000000000000000), (mkRat 9 20384000000000000000000), (mkRat 81 407680000000000000000000), (mkRat 9 14144000000000000000000), (mkRat (-9) 15232000000000000000000), (mkRat (-9) 15558400000000000000000), (mkRat 3 7779200000000000000000), (mkRat 3 7168000000000000000000), (mkRat 3 6272000000000000000000), (mkRat (-1) 3584000000000000000000), (mkRat (-1) 3136000000000000000000), (mkRat (-9) 62720000000000000000000), (mkRat 1 4841200000000000000000)]
/-- Every simplex in group 7 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 230487424783613387155144988964512842845200036048899789872260847046362817363681329385453032280963427326775360735654114973316392656017294043 352703947700644721544306834337935494863985358219265333951101982594899704239277756407465213176689305953498724363757465859146594397120330597273600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
