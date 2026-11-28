/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1648640000000000000000), (mkRat 9 36270080000000000000000), (mkRat 9 18135040000000000000000), (mkRat (-81) 398970880000000000000000), (mkRat (-81) 95930240000000000000000), (mkRat 81 161566720000000000000000), (mkRat (-9) 11540480000000000000000), (mkRat 9 16486400000000000000000), (mkRat (-9) 22668800000000000000000), (mkRat 9 18135040000000000000000), (mkRat (-81) 398970880000000000000000), (mkRat (-9) 22668800000000000000000), (mkRat 27 156400000000000000000000), (mkRat (-27) 200192000000000000000000), (mkRat 3 11776000000000000000000), (mkRat (-9) 125120000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 652212406207275739936793376033500656305010202423212353422611250687547792122724780282965671703112406007016239809705928681275577620359836757846988777 743331472319337717316587249918864094451210550679963593865383966952809931467814086993084725961149059192143786521397495081279058230927385565465141218918440960000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
