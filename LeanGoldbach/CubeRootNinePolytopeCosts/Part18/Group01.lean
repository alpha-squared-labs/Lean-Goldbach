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
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 72, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 182476000000000000000000), (mkRat 243 729904000000000000000000), (mkRat 27 192080000000000000000000), (mkRat (-243) 1536640000000000000000000), (mkRat (-27) 76832000000000000000000), (mkRat 27 76832000000000000000000), (mkRat 81 417088000000000000000000), (mkRat (-729) 1668352000000000000000000), (mkRat (-81) 153664000000000000000000), (mkRat (-81) 219520000000000000000000), (mkRat 729 1756160000000000000000000), (mkRat 81 153664000000000000000000), (mkRat (-729) 5422144000000000000000000), (mkRat 6561 21688576000000000000000000), (mkRat 729 1997632000000000000000000), (mkRat 81 387296000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 72 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 72 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 72 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 11740867635288563477322579567889997058018473334428364846615966873359751124981536294833303820316521307 12811197994503965009025713664727355018784038847722252818242340910114739227021548115013971018003845771120957440000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
