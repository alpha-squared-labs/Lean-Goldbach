/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 124. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 124, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 8153600000000000000000), (mkRat (-243) 189728000000000000000000), (mkRat (-9) 14268800000000000000000), (mkRat 243 189728000000000000000000), (mkRat (-9) 14268800000000000000000), (mkRat (-3) 10192000000000000000000), (mkRat (-1) 1456000000000000000000), (mkRat 1 1232000000000000000000), (mkRat 9 23296000000000000000000), (mkRat (-9) 19712000000000000000000), (mkRat 9 13552000000000000000000), (mkRat 9 19712000000000000000000), (mkRat (-9) 13552000000000000000000), (mkRat 3 2912000000000000000000), (mkRat (-3) 2464000000000000000000), (mkRat 27 27104000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 124 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 124 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 124 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 13922302275586818123992792162054472025849760485819719492037255517446721672745288667285084894288317467 15983747312486330388177154109360061709123766901023829197501851274157931759700736990800661045655604855193600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
