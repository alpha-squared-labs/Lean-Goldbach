/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 78. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 78, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 4492800000000000000000), (mkRat (-1) 10483200000000000000000), (mkRat 1 15142400000000000000000), (mkRat 27 495040000000000000000000), (mkRat (-27) 433160000000000000000000), (mkRat 3 29120000000000000000000), (mkRat 9 127400000000000000000000), (mkRat (-9) 83300000000000000000000), (mkRat (-1) 9100000000000000000000), (mkRat 1 10080000000000000000000), (mkRat 1 7280000000000000000000), (mkRat (-27) 495040000000000000000000), (mkRat (-9) 116480000000000000000000), (mkRat 1 8960000000000000000000), (mkRat (-1) 8064000000000000000000), (mkRat (-1) 9072000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 78 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 78 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 78 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 10239703524916812949128947948869644737884451372056692192735898031065291681007805112646670466809873969150002571872483508627701808536483 68272760743993970520990089941416063661576645352095693330639345861786640080024641558528901664662127765156355133135872747568737422270952960000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
