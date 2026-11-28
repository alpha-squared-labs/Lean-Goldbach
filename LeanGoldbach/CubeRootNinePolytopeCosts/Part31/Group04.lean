/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 4312000000000000000000), (mkRat (-1) 9163000000000000000000), (mkRat 1 8281000000000000000000), (mkRat 1 9555000000000000000000), (mkRat 1 12495000000000000000000), (mkRat 1 2032800000000000000000), (mkRat 1 3388000000000000000000), (mkRat (-9) 47432000000000000000000), (mkRat 9 100793000000000000000000), (mkRat 1 931840000000000000000), (mkRat 9 18636800000000000000000), (mkRat (-3) 7168000000000000000000), (mkRat (-9) 121139200000000000000000), (mkRat (-3) 15142400000000000000000), (mkRat 1 6988800000000000000000), (mkRat (-1) 7454720000000000000000)]
/-- Every simplex in group 4 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 72526012030617644210880360022004785123171034676054410598334209530050236201988206171050510118239915556006502111307015750873 260917271613376059950251147836418405644434446907797567115528473979816909107582231382675033524586089210503609737064211644999475200000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
