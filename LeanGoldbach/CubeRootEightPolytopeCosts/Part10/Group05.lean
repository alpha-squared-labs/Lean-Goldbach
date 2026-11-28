/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 87. -/

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 8-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 4826809 59136000000000000000000), (mkRat (-62748517) 709632000000000000000000), (mkRat (-4826809) 35481600000000000000000), (mkRat 4826809 25804800000000000000000), (mkRat (-4826809) 31539200000000000000000), (mkRat 4826809 34693120000000000000000), (mkRat 4826809 35481600000000000000000), (mkRat (-4826809) 67584000000000000000000), (mkRat 62748517 811008000000000000000000), (mkRat 4826809 74342400000000000000000), (mkRat 4826809 17203200000000000000000), (mkRat (-4826809) 18923520000000000000000), (mkRat (-4826809) 19353600000000000000000), (mkRat 4826809 22118400000000000000000), (mkRat 62748517 173408256000000000000000), (mkRat (-4826809) 19267584000000000000000)]
/-- Every simplex in group 5 of 8-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 8-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 8-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 11671226514639584457077067505339884012523056488449898573259812271301622140233047348768360900025506242083651442978945057 276824736814603407974938731743733529881447951353854262352006047604361315636099070605120120606884218762222429780199402110976000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart10
