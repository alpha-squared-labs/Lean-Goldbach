/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 183. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 12 of 9-atom row 183, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 161808192000000000), (mkRat (-1) 204957043200000000), (mkRat 1 170797536000000000), (mkRat (-1) 80904096000000000), (mkRat 1 102478521600000000), (mkRat 1 64049076000000000), (mkRat (-1) 89893440000000000), (mkRat 1 89893440000000000), (mkRat 1 44946720000000000), (mkRat 1 89893440000000000), (mkRat (-1) 49787136000000000), (mkRat 1 63063705600000000), (mkRat (-1) 52553088000000000), (mkRat 1 24893568000000000), (mkRat (-1) 31531852800000000), (mkRat (-1) 19707408000000000)]
/-- Every simplex in group 12 of 9-atom row 183 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 9-atom row 183 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 9-atom row 183 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 18476339127483468655040401915385463510256121133384554946161425705655964902983990126095419373216588125 1643386116219317427667330581514723408923347482117544612385231138668402111854173557804030909597301843515686917504) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
