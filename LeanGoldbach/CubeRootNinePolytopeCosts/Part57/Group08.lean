/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 246. -/

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 246, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 29494080000000000), (mkRat 1 23963940000000000), (mkRat (-1) 16774758000000000), (mkRat 1 41936895000000000)]
/-- Every simplex in group 8 of 9-atom row 246 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 246 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 246 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 1168498919200930237281269409918447140182717603311596859190512514928205512145256024988792569331683183581865 447763053454274762392963629707186817894070922152777439900193708390682354619532489295779694462794460330284935691075072) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
