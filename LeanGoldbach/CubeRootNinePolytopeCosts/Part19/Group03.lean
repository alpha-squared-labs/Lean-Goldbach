/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 75. -/

namespace LeanGoldbach.CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 75, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 117138067200000000), (mkRat (-1) 100404057600000000), (mkRat 1 100404057600000000), (mkRat 1 107353512000000000), (mkRat (-1) 130691232000000000), (mkRat 1 95840236800000000), (mkRat (-1) 47920118400000000), (mkRat (-1) 75303043200000000)]
/-- Every simplex in group 3 of 9-atom row 75 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 75 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 75 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 60802093414302722665461165784258792738452801014154414600173713592229399772733704663064873725142455625 8637937782176097160207929746560979257077705086457385411558741216890501380427395056740637086753208227402884414601) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart19
