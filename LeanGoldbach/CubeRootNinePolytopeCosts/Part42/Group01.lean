/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 152. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 152, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 67020800000000000000000), (mkRat (-27) 67020800000000000000000), (mkRat 9 24371200000000000000000), (mkRat (-1) 1433600000000000000000), (mkRat 3 3942400000000000000000), (mkRat (-9) 19148800000000000000000), (mkRat (-27) 67020800000000000000000), (mkRat (-1) 1536000000000000000000), (mkRat 1 1536000000000000000000), (mkRat 1 563200000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat 1 1382400000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat 27 73722880000000000000000), (mkRat 27 82396160000000000000000), (mkRat (-9) 21063680000000000000000)]
/-- Every simplex in group 1 of 9-atom row 152 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 152 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 152 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 40456648458180864552032109552613361749905181339332026212603075812331424026830259007858822228027221734400217477 92381512396662664425688149682595483270266874706030931479572610543228809314000221375351170033662684309601749739703464902656000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
