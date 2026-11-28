/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 67020800000000000000000), (mkRat (-1) 33510400000000000000000), (mkRat 3 58643200000000000000000), (mkRat (-3) 58643200000000000000000), (mkRat 1 11995200000000000000000), (mkRat (-1) 13406400000000000000000), (mkRat 1 8796480000000000000000), (mkRat 1 4515840000000000000000), (mkRat (-1) 6128640000000000000000), (mkRat (-1) 6021120000000000000000), (mkRat 1 9461760000000000000000), (mkRat 1 11576320000000000000000), (mkRat (-1) 13404160000000000000000), (mkRat (-1) 12902400000000000000000), (mkRat 1 17510400000000000000000), (mkRat 1 14622720000000000000000)]
/-- Every simplex in group 11 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 8666516502042755317887734510063675214106194764299455787895346559624542912770949937741974785495904652987936789979 157562834510492280546297335125519930826942761831587869253735401615824532462419300634519625053273412359432870211853874329190400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
