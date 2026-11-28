/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 87. -/

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 52998400000000000000000), (mkRat 27 211993600000000000000000), (mkRat 9 60569600000000000000000), (mkRat (-27) 86528000000000000000000), (mkRat 27 108160000000000000000000), (mkRat (-27) 242278400000000000000000), (mkRat 27 173056000000000000000000), (mkRat (-27) 270400000000000000000000), (mkRat (-81) 1150822400000000000000000), (mkRat 243 1644032000000000000000000), (mkRat (-243) 2055040000000000000000000), (mkRat 9 44262400000000000000000), (mkRat (-27) 63232000000000000000000), (mkRat (-9) 38729600000000000000000), (mkRat 729 19132422400000000000000000), (mkRat (-243) 5034848000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 10581480000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 10581480000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 13415301605299218522202883680381695966111658063988757886348843066849478439173563374101657461257880921359926101954088028439 86595923528280490684770047827593981753493203253639986237593867356960242797924206251412021858514629980803020156306208859648000000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 10581480000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
