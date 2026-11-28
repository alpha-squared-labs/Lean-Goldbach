/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 13 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 24344320000000000000000), (mkRat 3 29560960000000000000000), (mkRat (-9) 97377280000000000000000), (mkRat (-9) 103463360000000000000000), (mkRat (-27) 389509120000000000000000), (mkRat (-27) 472975360000000000000000), (mkRat 27 827706880000000000000000), (mkRat 9 194754560000000000000000), (mkRat 9 206926720000000000000000), (mkRat (-3) 103463360000000000000000), (mkRat 1 10053120000000000000000), (mkRat (-1) 9215360000000000000000), (mkRat 1 9215360000000000000000), (mkRat (-9) 184307200000000000000000), (mkRat 9 184307200000000000000000), (mkRat (-9) 184307200000000000000000)]
/-- Every simplex in group 13 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup13.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 13 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup13.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 13 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup13_valid_and_cost :
    simplexGroup13.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup13.map (·.upper)).sum = (mkRat 14258060099270567046262319739700737611424055344816679620525726053386334577605350377515295455630895362221206935927317559227193 333449567438236334525190236294626448076839487178990019603387490738383701950989766975364562550835807427402464489932031505683450758034636800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup13 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
