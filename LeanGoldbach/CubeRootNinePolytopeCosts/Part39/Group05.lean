/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 132. -/

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 132, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 11653034803200000000000000000), (mkRat (-815730721) 10481565696000000000000000000), (mkRat 815730721 4280706662400000000000000000), (mkRat (-815730721) 7491236659200000000000000000), (mkRat 815730721 7491236659200000000000000000), (mkRat (-815730721) 6103970611200000000000000000), (mkRat (-815730721) 6103970611200000000000000000), (mkRat 815730721 5231974809600000000000000000), (mkRat (-815730721) 4280706662400000000000000000), (mkRat (-815730721) 6485468774400000000000000000), (mkRat 815730721 4716704563200000000000000000), (mkRat (-815730721) 5240782848000000000000000000), (mkRat 815730721 3391094784000000000000000000), (mkRat 815730721 2422210560000000000000000000), (mkRat (-815730721) 3743416320000000000000000000), (mkRat (-815730721) 8254232985600000000000000000)]
/-- Every simplex in group 5 of 9-atom row 132 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 132 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 132 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 31395389671142617948891389160232321384275914003897329781889772207025734133248224425405983268583909210371559199079096087015007921392723812019627575153946037 253152430540052219271210085383506898560721697055031561510062435879597172748815955578373806103172992327441125538454834713164337054393896183014817809158390388097024000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
