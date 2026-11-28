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
/-- Oriented projected determinants of the simplices in group 19 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 6128640000000000000000), (mkRat 1 6021120000000000000000), (mkRat (-1) 9461760000000000000000), (mkRat (-1) 11576320000000000000000), (mkRat 1 13404160000000000000000), (mkRat 1 12902400000000000000000), (mkRat (-1) 17510400000000000000000), (mkRat (-1) 14622720000000000000000), (mkRat 1 22978560000000000000000), (mkRat (-1) 24371200000000000000000)]
/-- Every simplex in group 19 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup19.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 19 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup19.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 19 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup19_valid_and_cost :
    simplexGroup19.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup19.map (·.upper)).sum = (mkRat 40292286697887635057644834944072174455956457022606672695392639942023817746133482213886556509892797343 1216338698576093833890444279695966125499669535336054704174215341704017909127735939196644469609837932076979728998400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup19 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
