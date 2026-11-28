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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 168, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 92642413500000000), (mkRat 1 214901505000000000), (mkRat 1 139053915000000000), (mkRat (-1) 203232645000000000), (mkRat 1 276301935000000000), (mkRat 1 113771385000000000), (mkRat 1 144110421000000000), (mkRat (-1) 136525662000000000), (mkRat 1 199537506000000000), (mkRat (-1) 92642413500000000), (mkRat (-1) 460503225000000000), (mkRat (-1) 352149525000000000), (mkRat (-1) 258242985000000000), (mkRat 1 377432055000000000), (mkRat (-1) 42785820000000000), (mkRat (-1) 79459380000000000)]
/-- Every simplex in group 2 of 9-atom row 168 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 168 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 168 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 4099244841217567956492428574056851716442457484033059171636281749178806774331934005602711006893201597821923674110208566216038342162358278850000 1187547076450471263028320387186156484580276857219624962179650010942918106304978385555987065073865808100362224954122460968762925952577327620895089013494233) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
