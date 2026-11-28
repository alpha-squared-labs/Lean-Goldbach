/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 372736000000000000000000), (mkRat (-81) 931840000000000000000000), (mkRat 81 573440000000000000000000), (mkRat (-81) 680960000000000000000000), (mkRat (-27) 114688000000000000000000), (mkRat (-81) 339189760000000000000000), (mkRat 81 193822720000000000000000), (mkRat 729 4409466880000000000000000), (mkRat (-81) 1102366720000000000000000), (mkRat (-243) 1490944000000000000000000), (mkRat 729 3876454400000000000000000), (mkRat (-729) 6299238400000000000000000), (mkRat 81 1574809600000000000000000), (mkRat 3 7168000000000000000000), (mkRat (-27) 136192000000000000000000), (mkRat 3 4659200000000000000000)]
/-- Every simplex in group 5 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 93960378647112630606173674225538874386381986980057598786281210106747270584857762420022401437 475228078085622790084615828531204874456866391282457943775108749776130051944993413177248357338316800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
