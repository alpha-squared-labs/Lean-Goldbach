/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 50. -/

namespace LeanGoldbach.CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 50, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 1900800000000000000000), (mkRat 1 1077120000000000000000), (mkRat (-1) 1468800000000000000000), (mkRat (-1) 1675520000000000000000), (mkRat 3 4607680000000000000000), (mkRat (-27) 46076800000000000000000), (mkRat 1 2407680000000000000000), (mkRat 1 1900800000000000000000), (mkRat (-1) 3210240000000000000000), (mkRat (-27) 26329600000000000000000), (mkRat 27 33510400000000000000000), (mkRat 27 46076800000000000000000), (mkRat (-27) 46076800000000000000000), (mkRat (-1) 2027520000000000000000), (mkRat 1 1382400000000000000000), (mkRat 1 3210240000000000000000)]
/-- Every simplex in group 3 of 9-atom row 50 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 50 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 50 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 175667692176624672735718575175763198337487166363052853470479577801639706246120660552404046209429089574775583 232209235719626756170849599146473417969035879462923200740895698675674186441778573792317043343379946211844930543994765312000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart12
