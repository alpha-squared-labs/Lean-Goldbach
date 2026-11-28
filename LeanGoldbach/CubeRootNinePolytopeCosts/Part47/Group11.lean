/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 180. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 180, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 8320000000000000000000), (mkRat (-27) 33280000000000000000000), (mkRat (-81) 126464000000000000000000), (mkRat 81 63232000000000000000000), (mkRat 1 640000000000000000000)]
/-- Every simplex in group 11 of 9-atom row 180 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 180 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 180 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 7680171877831950778922631293448948222173888597490552103096478622603304806862231 36970520397736796024197944140681385125234099725734675398541690928233998696208076800000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
