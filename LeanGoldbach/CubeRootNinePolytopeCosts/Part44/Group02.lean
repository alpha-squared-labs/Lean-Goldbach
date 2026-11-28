/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 11427780000000000000000), (mkRat (-1) 6906900000000000000000), (mkRat (-9) 16116100000000000000000), (mkRat 9 27836900000000000000000), (mkRat (-1) 2302300000000000000000), (mkRat 1 4395300000000000000000), (mkRat 9 67603900000000000000000), (mkRat (-3) 24906700000000000000000), (mkRat (-9) 191054500000000000000000), (mkRat 9 231276500000000000000000), (mkRat 3 56192500000000000000000), (mkRat 1 20702500000000000000000), (mkRat (-3) 95231500000000000000000), (mkRat 3 72375940000000000000000), (mkRat 3 47547500000000000000000), (mkRat 1 17517500000000000000000)]
/-- Every simplex in group 2 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 2628982864833758653559203542462218982935385223065551273227090383785138766891531733549732571215990216431259371200605294118438269640439684360605656708022117459 31325249700012880676448027678064800044159782692054966463983980400808392184405002824921188073250291021490863574926847422558910667109723872211120823848746360965446720000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
