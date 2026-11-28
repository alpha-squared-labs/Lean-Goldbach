/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 208. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 12 of 9-atom row 208, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-410338673) 178200000000000000000000), (mkRat 410338673 148500000000000000000000), (mkRat (-6975757441) 2970000000000000000000000), (mkRat 6975757441 2160000000000000000000000), (mkRat 6975757441 960000000000000000000000), (mkRat (-6975757441) 1728000000000000000000000)]
/-- Every simplex in group 12 of 9-atom row 208 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 9-atom row 208 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 9-atom row 208 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 1601818671189858724603595831890848043695502397638504370036710590845295311147032428571170873947 2581477578103359431946201761792224319039238211822024752939603448334277088656739927521183354624000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
