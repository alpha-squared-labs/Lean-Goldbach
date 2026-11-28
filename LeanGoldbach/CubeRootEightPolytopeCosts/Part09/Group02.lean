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
/-- Oriented projected determinants of the simplices in group 2 of 8-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 6195200000000000000), (mkRat (-1) 2304000000000000000), (mkRat 1 2534400000000000000), (mkRat (-1) 1689600000000000000), (mkRat 9 46592000000000000000), (mkRat (-9) 60928000000000000000), (mkRat (-1) 3328000000000000000), (mkRat 1 3072000000000000000), (mkRat 9 56576000000000000000), (mkRat (-3) 13312000000000000000), (mkRat 1 2662400000000000000), (mkRat (-1) 2457600000000000000), (mkRat 3 9011200000000000000), (mkRat (-3) 22630400000000000000), (mkRat 1 5324800000000000000), (mkRat (-1) 4505600000000000000)]
/-- Every simplex in group 2 of 8-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 408408000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 8-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 408408000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 8-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 7278371987361759520813643316856111211661253762854845005887054573144158787308122078642306285268825096453 68501874327875000346807914050067319513303300344907892157365347541609880638471576191622015454388672930113126400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 408408000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart09
