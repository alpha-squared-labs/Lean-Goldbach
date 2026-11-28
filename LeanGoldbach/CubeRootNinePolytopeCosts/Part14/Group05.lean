/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 56. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 56, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 957440000000000000000), (mkRat 1 1305600000000000000000), (mkRat 9 13404160000000000000000), (mkRat 1 957440000000000000000), (mkRat (-1) 1305600000000000000000), (mkRat (-1) 691200000000000000000), (mkRat (-1) 691200000000000000000), (mkRat 1 691200000000000000000), (mkRat (-1) 957440000000000000000), (mkRat (-1) 1305600000000000000000), (mkRat 9 10531840000000000000000), (mkRat (-1) 2027520000000000000000), (mkRat 1 1900800000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat (-1) 1900800000000000000000), (mkRat 1 2407680000000000000000)]
/-- Every simplex in group 5 of 9-atom row 56 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 56 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 56 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 8231993387058098600163136041334436357996476392033878178660846077412676502950201085674664338468896919481779 8400380249482921127776012537992195520256357795984269919374239931509230047639034992753683066948588520790892317104865280000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
