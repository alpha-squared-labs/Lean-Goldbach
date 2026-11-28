/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 106. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 106, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 56425420800000000), (mkRat (-1) 52898832000000000), (mkRat (-1) 31116960000000000), (mkRat 1 24449040000000000), (mkRat 1 49120344000000000), (mkRat (-1) 31783752000000000), (mkRat (-1) 32746896000000000), (mkRat 1 21189168000000000), (mkRat (-1) 78592550400000000), (mkRat 1 96729292800000000), (mkRat 1 85141929600000000), (mkRat (-1) 56761286400000000), (mkRat 1 32746896000000000), (mkRat (-1) 21189168000000000), (mkRat 1 56761286400000000), (mkRat 1 69346368000000000)]
/-- Every simplex in group 4 of 9-atom row 106 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 106 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 106 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 2092213200894332684546569197007337767499958829740269105220317736959704527258162377751128644463258658227046875 100744651662795853313042329971565221643461189889092317106899540284815864623649863618793163179348921868319762742367411008) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
