/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 152. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 152, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 2764800000000000000000), (mkRat 1 2764800000000000000000), (mkRat (-1) 4377600000000000000000), (mkRat 1 3283200000000000000000), (mkRat 1 1382400000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat 1 1728000000000000000000), (mkRat (-1) 1152000000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat (-1) 1536000000000000000000), (mkRat 1 1536000000000000000000), (mkRat (-9) 24371200000000000000000), (mkRat 1 1433600000000000000000), (mkRat 1 1433600000000000000000), (mkRat (-1) 2246400000000000000000)]
/-- Every simplex in group 2 of 9-atom row 152 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 152 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 152 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 48528378625779328324977321904274234408582857722730097558554681373383870767480454094712638172149975629 121937029385321718230309914204041369101831464114351575198643574656995153515545891917122417439605333713143902208000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
