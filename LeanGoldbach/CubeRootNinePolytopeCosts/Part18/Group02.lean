/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 72. -/

namespace LeanGoldbach.CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 72, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-729) 1549184000000000000000000), (mkRat (-81) 142688000000000000000000), (mkRat 81 219520000000000000000000), (mkRat (-729) 1756160000000000000000000), (mkRat (-81) 153664000000000000000000), (mkRat 81 249704000000000000000000), (mkRat (-9) 17836000000000000000000), (mkRat 9 14268800000000000000000), (mkRat (-9) 38729600000000000000000), (mkRat 81 154918400000000000000000), (mkRat 9 14268800000000000000000), (mkRat (-9) 14268800000000000000000)]
/-- Every simplex in group 2 of 9-atom row 72 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 72 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 72 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1372362920876613277907071927034846116197701288339307562671075802687726992722438067161231959423 1289070865660236506479756804762716336944310780112967573095849242378136165366912381351215417235941225676800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
