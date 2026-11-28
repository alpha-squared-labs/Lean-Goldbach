/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 51. -/

namespace LeanGoldbach.CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 51, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 124468592640000000000000000), (mkRat (-62748517) 98264678400000000000000000), (mkRat 815730721 884382105600000000000000000), (mkRat (-62748517) 162136719360000000000000000), (mkRat 62748517 270227865600000000000000000), (mkRat (-815730721) 2432050790400000000000000000), (mkRat 815730721 1389743308800000000000000000), (mkRat (-815730721) 3242734387200000000000000000), (mkRat (-815730721) 1634992128000000000000000000), (mkRat 815730721 3814981632000000000000000000), (mkRat 62748517 76299632640000000000000000), (mkRat (-62748517) 127166054400000000000000000), (mkRat 815730721 1144494489600000000000000000), (mkRat (-815730721) 1634992128000000000000000000), (mkRat 815730721 2043740160000000000000000000), (mkRat (-815730721) 1839366144000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 51 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 51 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 51 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 47872365446690858032712100577474809269820162256360218053048080642954809904024100076015893049958517342470161802910207985946586276302082959844183110365047336447 68944655763344038801927247494337182165718497444632936534028460432320262696959138051528853272420986445267267921118374583299106268869389230796702585544883382580674560000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart12
