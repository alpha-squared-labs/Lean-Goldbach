/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 127. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 127, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 1040000000000000000000), (mkRat (-1) 680000000000000000000), (mkRat (-9) 25600000000000000000000), (mkRat 9 10880000000000000000000), (mkRat 9 38912000000000000000000), (mkRat (-9) 34816000000000000000000), (mkRat 1 2176000000000000000000), (mkRat (-3) 32000000000000000000000), (mkRat 3 13600000000000000000000), (mkRat (-1) 1331200000000000000000), (mkRat 81 358400000000000000000000), (mkRat (-81) 340480000000000000000000), (mkRat 27 121600000000000000000000), (mkRat (-27) 54400000000000000000000), (mkRat (-27) 68096000000000000000000), (mkRat (-3) 7600000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 127 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 127 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 127 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 947667970624797413462870038306536027825970457429280435813702473786801392201519267852839819206513487448652136989579387585105393 2353099318483539159443030484683094103583596667293480492403552852004314029980686416587309037759472949523346718233816924402790177956044800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
