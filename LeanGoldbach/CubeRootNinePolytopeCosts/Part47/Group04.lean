/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 168. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 168, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 96777450000000000), (mkRat 1 179729550000000000), (mkRat (-1) 35654850000000000), (mkRat 1 40408830000000000), (mkRat 1 66216150000000000), (mkRat (-1) 47755890000000000), (mkRat (-1) 125810685000000000)]
/-- Every simplex in group 4 of 9-atom row 168 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 168 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 168 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 21898962395428639537367483328747921789971701662692699871361115173067021827635262621584348958566287066825682310281233307500 6678620617702454410041486344019231065029219258643223737168322469645602904045921755841347625759734749228814606146798007656941445311359) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
