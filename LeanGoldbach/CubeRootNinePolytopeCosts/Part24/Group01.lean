/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 90. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 33510400000000000000000), (mkRat 27 41888000000000000000000), (mkRat 27 33510400000000000000000), (mkRat (-27) 54454400000000000000000), (mkRat 3 5420800000000000000000), (mkRat (-3) 4188800000000000000000), (mkRat 9 8377600000000000000000), (mkRat (-9) 13613600000000000000000), (mkRat (-3) 4950400000000000000000), (mkRat 3 5445440000000000000000), (mkRat 27 33510400000000000000000), (mkRat (-27) 41888000000000000000000), (mkRat (-27) 33510400000000000000000), (mkRat 27 54454400000000000000000), (mkRat 1 985600000000000000000), (mkRat (-1) 761600000000000000000)]
/-- Every simplex in group 1 of 9-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 6873489756979653696802686746542270875087908100614092829655919033700836378850888795340575354436916587177209899 6565689991333438027255700674373914505071505825189046280155796237150799419998103140708223467496316361902509803294720000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
