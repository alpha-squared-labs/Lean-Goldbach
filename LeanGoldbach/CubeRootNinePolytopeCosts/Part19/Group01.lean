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
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 75, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 290113241600000000), (mkRat (-1) 302726860800000000), (mkRat (-1) 251059536000000000), (mkRat 1 305637696000000000), (mkRat 1 372586905600000000), (mkRat (-1) 326013542400000000), (mkRat 1 354436992000000000), (mkRat (-1) 431488512000000000), (mkRat 1 316424908800000000), (mkRat (-1) 263002521600000000), (mkRat 1 230127206400000000), (mkRat (-1) 316424908800000000), (mkRat (-1) 163586304000000000), (mkRat 1 199148544000000000), (mkRat (-1) 146042265600000000), (mkRat 1 141616742400000000)]
/-- Every simplex in group 1 of 9-atom row 75 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 75 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 75 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 3672239659276204439922460371583658467895265211761385375955836510373660539576859841452273806872418150859428863580223973167912013125 659201264865397977767963943300540947199958636854805452462959322500261875221109206674153378386975952831673960323296242265490356959494077800048) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart19
