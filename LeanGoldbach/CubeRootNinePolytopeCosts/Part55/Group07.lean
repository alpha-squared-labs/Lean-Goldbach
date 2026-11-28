/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 214. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 214, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 10250240000000000000000), (mkRat 3 7047040000000000000000), (mkRat (-1) 1510080000000000000000), (mkRat 1 755040000000000000000)]
/-- Every simplex in group 7 of 9-atom row 214 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 214 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 214 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 3618349546828891155582780053059692714319570797742458046086537743929 51758381274964719593032364945468670062043020517368283516810819709367780966400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
