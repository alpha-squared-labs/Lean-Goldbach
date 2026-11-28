/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 170. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 170, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 110100480000000000000000000), (mkRat 62748517 93585408000000000000000000), (mkRat (-4826809) 18350080000000000000000000), (mkRat (-815730721) 1871708160000000000000000000), (mkRat 4826809 18350080000000000000000000), (mkRat 815730721 3743416320000000000000000000), (mkRat (-4826809) 38993920000000000000000000), (mkRat 4826809 44843008000000000000000000), (mkRat (-4826809) 52756480000000000000000000), (mkRat 4826809 30638080000000000000000000), (mkRat (-4826809) 35233792000000000000000000), (mkRat (-4826809) 25231360000000000000000000), (mkRat 4826809 18350080000000000000000000), (mkRat 4826809 30638080000000000000000000), (mkRat (-4826809) 35233792000000000000000000), (mkRat (-4826809) 25231360000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 170 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 170 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 170 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 27188254230050601154667502570219133010846156259413583677547061290929774376773271784112346718105609495514233860286714855529553142694009719851109 300850626699700493010631769907546878341319816257150427705652167759556169483438417867810687969538553038070326062115416923045916886980224985595904000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
