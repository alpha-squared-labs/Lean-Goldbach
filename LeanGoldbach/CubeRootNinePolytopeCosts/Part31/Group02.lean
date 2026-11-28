/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 7616000000000000000000), (mkRat 1 4732000000000000000000), (mkRat 1 5460000000000000000000), (mkRat (-1) 7140000000000000000000), (mkRat 3 9520000000000000000000), (mkRat 1 4760000000000000000000), (mkRat 1 2079000000000000000000), (mkRat 1 3465000000000000000000), (mkRat 1 2310000000000000000000), (mkRat (-3) 13090000000000000000000), (mkRat (-1) 6545000000000000000000), (mkRat (-3) 14470400000000000000000), (mkRat 9 33281920000000000000000), (mkRat (-9) 35033600000000000000000), (mkRat 9 43792000000000000000000), (mkRat (-9) 60214000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 115451379711076922722975657790314877829301000584032335559468209540745990401552924615782266017457972720159574798379923450492865542298727591 420405170754712570513790934933474374979661967606283542623418698673958555408669596401736645345226494217162697253978465751296058481761463503556800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
