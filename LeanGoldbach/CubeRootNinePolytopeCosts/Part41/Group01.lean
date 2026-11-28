/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 149. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 149, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 1266008719360000000000000000), (mkRat 815730721 1266008719360000000000000000), (mkRat 815730721 2170300661760000000000000000), (mkRat 815730721 4069313740800000000000000000), (mkRat 815730721 1740761989120000000000000000), (mkRat (-815730721) 3730204262400000000000000000), (mkRat (-815730721) 2170300661760000000000000000), (mkRat (-62748517) 230183403520000000000000000), (mkRat 62748517 158251089920000000000000000), (mkRat 815730721 2532017438720000000000000000), (mkRat 815730721 1740761989120000000000000000), (mkRat (-815730721) 4973605683200000000000000000), (mkRat (-815730721) 4662755328000000000000000000), (mkRat (-815730721) 2735483125760000000000000000), (mkRat 815730721 7815666073600000000000000000), (mkRat 815730721 7327186944000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 149 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 149 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 149 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 100221717787278688477580195622141775223881107388587282740756494071147588441884554270906936727645782625762271434380224759466043 436837823484129459002557694818569327434290470886256985696518371136364294410636981891396622716519469209410976842234823922694621879074816000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
