/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 165. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 165, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 776160000000000000000), (mkRat (-1) 2199120000000000000000), (mkRat 1 1884960000000000000000), (mkRat (-1) 517440000000000000000)]
/-- Every simplex in group 11 of 9-atom row 165 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 165 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 165 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 8344890906541113097458364759444398479906530084279056178342165181521 38813576692507996728178439607481075214278206777336687816802886281622819311123968000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
