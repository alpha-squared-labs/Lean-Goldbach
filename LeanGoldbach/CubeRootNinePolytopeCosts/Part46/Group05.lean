/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 167. -/

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 167, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 9658880000000000000000), (mkRat (-3) 6899200000000000000000), (mkRat 1 2414720000000000000000), (mkRat 9 22939840000000000000000), (mkRat (-3) 4096400000000000000000), (mkRat (-3) 5734960000000000000000), (mkRat (-1) 3794560000000000000000), (mkRat 3 9012080000000000000000), (mkRat 3 11728640000000000000000), (mkRat 3 8377600000000000000000), (mkRat (-3) 10472000000000000000000), (mkRat 9 32253760000000000000000), (mkRat 27 88697840000000000000000), (mkRat (-9) 64507520000000000000000), (mkRat 27 99132880000000000000000), (mkRat 1 1638560000000000000000)]
/-- Every simplex in group 5 of 9-atom row 167 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 167 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 167 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 89932618981105041242474706725217738124360403311406867121372532705893578283083284183183139351905118898457 493688064054562121769993621875149795728856956040360312258860919962119095252730105030288801792700372715804481178883200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
