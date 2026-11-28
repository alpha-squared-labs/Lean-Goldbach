/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 4904900000000000000000), (mkRat (-3) 7580300000000000000000), (mkRat 1 2102100000000000000000), (mkRat (-1) 3630900000000000000000), (mkRat (-1) 5414500000000000000000), (mkRat 1 6051500000000000000000), (mkRat (-3) 10790780000000000000000), (mkRat 3 16676660000000000000000), (mkRat 1 7707700000000000000000), (mkRat (-3) 25325300000000000000000), (mkRat 9 35455420000000000000000), (mkRat (-9) 61241180000000000000000), (mkRat (-1) 7452900000000000000000), (mkRat 1 9440340000000000000000), (mkRat 1 6306300000000000000000), (mkRat 1 8162700000000000000000)]
/-- Every simplex in group 1 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 41043187928508999806477441703758709169533957940670948623720450184193311370674753980365116069189066853990062344885159487741705852524963675979 314822466932724236487732803374066853254547930299273422306173726164430698019575380106877755993308484178076762470376829111911192001650275330295393600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
