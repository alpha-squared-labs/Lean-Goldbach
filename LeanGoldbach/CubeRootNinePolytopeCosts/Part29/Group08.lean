/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 99. -/

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 99, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 1756160000000000000000), (mkRat 3 878080000000000000000), (mkRat (-3) 1756160000000000000000), (mkRat 9 4829440000000000000000), (mkRat 9 5707520000000000000000), (mkRat (-1) 658560000000000000000), (mkRat 1 329280000000000000000), (mkRat 1 603680000000000000000), (mkRat 1 823200000000000000000), (mkRat (-1) 411600000000000000000), (mkRat (-1) 754600000000000000000), (mkRat (-3) 1372000000000000000000), (mkRat 27 10976000000000000000000), (mkRat 3 2744000000000000000000), (mkRat (-9) 7546000000000000000000), (mkRat (-81) 48294400000000000000000)]
/-- Every simplex in group 8 of 9-atom row 99 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 99 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 99 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 181405020043995779151867124602003996506202164395363350367145515090250031402903604681 54602692577325758640014525061438334319276530755005459739756699045299661841581859069417585152000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
