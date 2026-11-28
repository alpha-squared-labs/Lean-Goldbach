/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 125. -/

namespace LeanGoldbach.CubeRootNinePolytopePart37

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 125, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 138726604800000000000000000), (mkRat (-815730721) 2497078886400000000000000000), (mkRat 815730721 1997663109120000000000000000), (mkRat (-62748517) 184968806400000000000000000), (mkRat 815730721 3329438515200000000000000000), (mkRat (-815730721) 2913258700800000000000000000), (mkRat (-62748517) 277453209600000000000000000), (mkRat 62748517 554906419200000000000000000), (mkRat (-62748517) 416179814400000000000000000), (mkRat (-62748517) 364157337600000000000000000), (mkRat 62748517 702881464320000000000000000), (mkRat 62748517 124853944320000000000000000), (mkRat 62748517 156067430400000000000000000), (mkRat (-62748517) 242771558400000000000000000), (mkRat 62748517 69363302400000000000000000), (mkRat (-62748517) 107898470400000000000000000)]
/-- Every simplex in group 6 of 9-atom row 125 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 125 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 125 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 33777350237224883100401318078387533009961074303182887107680257426773357400304291190664801015040798502618544743 123238543779288431472300611826418740970459229592746775337106951039270231972774373817305895629180519160840360367147188224000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart37
