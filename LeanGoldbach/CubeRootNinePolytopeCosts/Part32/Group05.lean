/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 104. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 83776000000000000000000), (mkRat 9 27526400000000000000000), (mkRat (-3) 4681600000000000000000), (mkRat (-27) 93632000000000000000000), (mkRat 243 605580800000000000000000), (mkRat 81 211953280000000000000000), (mkRat (-81) 294891520000000000000000), (mkRat 729 2422323200000000000000000), (mkRat 243 1101056000000000000000000), (mkRat 81 385369600000000000000000), (mkRat (-9) 33510400000000000000000), (mkRat (-9) 53616640000000000000000), (mkRat (-81) 220211200000000000000000), (mkRat (-243) 1101056000000000000000000), (mkRat (-9) 27526400000000000000000), (mkRat (-27) 137632000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 10983396837520847725832208469923105951393874332671869868067715721500662872055922301314106846682138161089017813834953723708815199 35914313543326683354256377059425508082616943098838824129410604614787129324481073558105543848410900787383198562540856642388760062014205132800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
