/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 85. -/

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 78848000000000000000), (mkRat 3 35840000000000000000), (mkRat (-3) 43520000000000000000), (mkRat 27 123904000000000000000), (mkRat (-27) 146432000000000000000), (mkRat 3 13552000000000000000), (mkRat 27 216832000000000000000), (mkRat (-3) 7744000000000000000), (mkRat 1 2880000000000000000), (mkRat (-1) 3168000000000000000), (mkRat 1 2112000000000000000), (mkRat 3 8960000000000000000), (mkRat (-9) 44800000000000000000), (mkRat (-3) 6272000000000000000), (mkRat 9 25088000000000000000), (mkRat 9 58240000000000000000)]
/-- Every simplex in group 5 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 6165266637215942251468980618981048967409779856669913154397049295386722888965177011763899356069782491092917 70727176379402397725526199122466965905298421916863423573066505352212325325044605340144405153777742375114555392000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
