/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 149. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 149, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 1740761989120000000000000000), (mkRat (-62748517) 115091701760000000000000000), (mkRat 62748517 79125544960000000000000000), (mkRat 815730721 1266008719360000000000000000), (mkRat 815730721 3419353907200000000000000000), (mkRat (-815730721) 9769582592000000000000000000), (mkRat (-815730721) 9158983680000000000000000000), (mkRat 815730721 2175952486400000000000000000), (mkRat (-815730721) 8804515184640000000000000000), (mkRat 815730721 3354101022720000000000000000), (mkRat (-815730721) 3354101022720000000000000000), (mkRat (-62748517) 550282199040000000000000000), (mkRat 62748517 209631313920000000000000000), (mkRat (-62748517) 197300060160000000000000000), (mkRat (-62748517) 295950090240000000000000000), (mkRat (-62748517) 253671505920000000000000000)]
/-- Every simplex in group 2 of 9-atom row 149 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 149 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 149 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 38968786256874762546782453105611083210157770078451626495213197063418936139682317257359787448507264922187359888563566905650371098057518064886932195231145120012073 179629731726847427577633543353519263518533194676863930308192127410285099446958615754461223369814557981846696418425409527595527829878189327379127843046067864690519326064640000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
