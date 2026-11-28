/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 2450000000000000000000), (mkRat 3 11900000000000000000000), (mkRat (-3) 14000000000000000000000), (mkRat (-1) 5586000000000000000000), (mkRat (-1) 4655000000000000000000), (mkRat (-1) 4900000000000000000000), (mkRat 1 7000000000000000000000), (mkRat (-1) 6800000000000000000000), (mkRat 1 8000000000000000000000), (mkRat (-1) 12000000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 2855362024055354387499808495593508689061092477299278270551277979965389345160052849757335465346737 19314198257961396934741805109279645979680080512081406551364826960567775837007216158832731497306917353737600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
