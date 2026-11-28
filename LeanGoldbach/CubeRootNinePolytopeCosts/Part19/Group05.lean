/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 76. -/

namespace LeanGoldbach.CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 76, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 1792000000000000000000), (mkRat 9 37452800000000000000000), (mkRat (-9) 126616000000000000000000), (mkRat 27 289408000000000000000000), (mkRat (-243) 3183488000000000000000000), (mkRat 729 12733952000000000000000000), (mkRat (-81) 749056000000000000000000), (mkRat 81 599244800000000000000000), (mkRat 9 15769600000000000000000), (mkRat (-3) 3584000000000000000000), (mkRat (-27) 74905600000000000000000), (mkRat (-243) 1198489600000000000000000), (mkRat 9 18200000000000000000000), (mkRat (-27) 72800000000000000000000), (mkRat (-9) 11200000000000000000000), (mkRat 9 11200000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 76 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 76 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 76 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 2296678199474305902727552755137600918805040896579377699962387855127240906229582850093321698240603204180940842234623256768812032531789 3216846262415910175974894193648337298953390053925935510275703111004998815778289243538100161425143018477653423441921824196072066194446024704000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart19
