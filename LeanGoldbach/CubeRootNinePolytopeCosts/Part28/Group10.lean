/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 4032000000000000000000), (mkRat 1 8064000000000000000000), (mkRat (-1) 2795520000000000000000), (mkRat (-1) 4659200000000000000000), (mkRat 3 18636800000000000000000), (mkRat (-9) 88524800000000000000000), (mkRat 3 22131200000000000000000), (mkRat (-1) 10214400000000000000000), (mkRat (-1) 3870720000000000000000), (mkRat (-1) 4838400000000000000000), (mkRat (-1) 6451200000000000000000), (mkRat 1 1935360000000000000000), (mkRat 1 2419200000000000000000), (mkRat 1 3225600000000000000000), (mkRat 1 4426240000000000000000), (mkRat (-9) 97377280000000000000000)]
/-- Every simplex in group 10 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 598417020954247942724779745548061557938095881798341090332177327013005793337021808801496779762352120081229 2146343817783435138501060533574913498599235412480537326327430433500206538226248245401222517957650965991398277120000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
