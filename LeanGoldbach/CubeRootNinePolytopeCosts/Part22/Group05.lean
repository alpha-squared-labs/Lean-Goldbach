/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 85. -/

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 85, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 8949760000000000000000), (mkRat (-3) 6123520000000000000000), (mkRat 27 97976320000000000000000), (mkRat (-9) 11187200000000000000000), (mkRat 9 7654400000000000000000), (mkRat 27 55936000000000000000000), (mkRat 3 22374400000000000000000)]
/-- Every simplex in group 5 of 9-atom row 85 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 85 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 85 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 11169238724297348285537971361588424220621354759276843012097778491864056913656864906816279001863 44108439591550856755612477077208283417887670949797210600245537167259104294628918068678827543659806720000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
