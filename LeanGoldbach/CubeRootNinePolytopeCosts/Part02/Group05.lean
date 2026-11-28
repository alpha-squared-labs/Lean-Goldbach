/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 31. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 76595200000000000000000), (mkRat (-9) 19148800000000000000000), (mkRat 9 22630400000000000000000), (mkRat (-27) 62233600000000000000000), (mkRat (-3) 4390400000000000000000), (mkRat 3 4170880000000000000000), (mkRat 27 35123200000000000000000), (mkRat (-27) 40140800000000000000000), (mkRat (-3) 5707520000000000000000), (mkRat 3 3872960000000000000000), (mkRat 3 4390400000000000000000), (mkRat (-27) 35123200000000000000000), (mkRat 3 5734400000000000000000), (mkRat 3 5017600000000000000000), (mkRat (-9) 14144000000000000000000), (mkRat 9 15232000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 91417032260771369974619741454257596795503756186063297605653038720877346316837482568179539611355221755138844915451150990723645133161 82427992643153816663944773985520405181441573811142501585024157503497730304264972257621068804976532552790351606802386238668033849017139200000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
