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
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 67020800000000000000000), (mkRat 1 6476800000000000000000), (mkRat (-1) 9715200000000000000000), (mkRat (-9) 37506560000000000000000), (mkRat 9 22269520000000000000000), (mkRat 3 13395200000000000000000), (mkRat (-3) 11334400000000000000000), (mkRat 3 11334400000000000000000), (mkRat 1 10967040000000000000000), (mkRat (-1) 17233920000000000000000), (mkRat (-1) 10053120000000000000000), (mkRat (-1) 15079680000000000000000), (mkRat 1 30159360000000000000000), (mkRat (-1) 23876160000000000000000), (mkRat 1 8796480000000000000000), (mkRat 1 15193920000000000000000)]
/-- Every simplex in group 10 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 2644798655617548445976722930123849621578579583884597605079830961582158592054438383593862093241752771936022795404745464977516982286892783827409496893 31578580592945097024995569463973849439754701273060954885502719728297335967091725958515930577943846766814741567134360640501364589961038250108767824211609163776000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
