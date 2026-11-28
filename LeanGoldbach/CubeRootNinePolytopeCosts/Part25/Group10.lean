/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 3910200000000000000000), (mkRat 1 3292800000000000000000), (mkRat 1 3910200000000000000000), (mkRat 3 15827000000000000000000), (mkRat (-3) 22157800000000000000000), (mkRat 3 18659200000000000000000), (mkRat 1 5426400000000000000000), (mkRat (-1) 7596960000000000000000), (mkRat (-1) 3998400000000000000000), (mkRat 1 4264960000000000000000), (mkRat 1 7996800000000000000000), (mkRat (-1) 6092800000000000000000), (mkRat (-1) 5809440000000000000000), (mkRat 1 6115200000000000000000), (mkRat 3 13555360000000000000000), (mkRat (-3) 9044000000000000000000)]
/-- Every simplex in group 10 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 290991629551132466501051637089340491256778192226965551524154949737388849755272981661703534596154065036855907395976474637699 1129518635819334436720167804676061057472995259857917082763089459591813250446774049869390656589134526830301305558317658820278943152128000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
