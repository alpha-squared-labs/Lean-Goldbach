/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 61. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 61, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 5177475072000000000000000000), (mkRat 815730721 3624232550400000000000000000), (mkRat (-815730721) 5867805081600000000000000000), (mkRat 815730721 5558973235200000000000000000), (mkRat 815730721 4904976384000000000000000000), (mkRat (-62748517) 245248819200000000000000000), (mkRat 62748517 388310630400000000000000000), (mkRat (-62748517) 302019379200000000000000000), (mkRat (-815730721) 7766212608000000000000000000), (mkRat 815730721 7823740108800000000000000000), (mkRat (-815730721) 7411964313600000000000000000), (mkRat (-815730721) 8283960115200000000000000000), (mkRat 815730721 3765436416000000000000000000), (mkRat (-815730721) 2635805491200000000000000000), (mkRat 815730721 4267494604800000000000000000), (mkRat (-815730721) 4042889625600000000000000000)]
/-- Every simplex in group 3 of 9-atom row 61 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 61 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 61 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 59033881111633322542895448490597214927865845127669063016927418726792885952046065641149894727135927924289354058921992861559439264142655768252565659 266819681318641518648415532624657545543346885857204955358824103563947873436271413148255528819419657800967647354704811899411800536445499768337068317894246400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
