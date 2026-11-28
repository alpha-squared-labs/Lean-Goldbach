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
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 81 372736000000000000000000), (mkRat 3 8341760000000000000000), (mkRat (-3) 11916800000000000000000), (mkRat 3 8780800000000000000000), (mkRat (-27) 70246400000000000000000), (mkRat 27 80281600000000000000000), (mkRat (-27) 114688000000000000000000), (mkRat (-3) 17920000000000000000000), (mkRat 3 22400000000000000000000), (mkRat (-9) 57344000000000000000000), (mkRat 27 114688000000000000000000)]
/-- Every simplex in group 9 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 32345634394517439896593519840465460628461346961330453444668897007407151519490473069564650590924389 99764353728103035649534844033217933102835091192463009089838105355561341416740727048490213866387242008576000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
