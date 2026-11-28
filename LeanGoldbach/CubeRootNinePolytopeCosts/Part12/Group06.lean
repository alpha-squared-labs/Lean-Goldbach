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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 51, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 4291854336000000000000000000), (mkRat 815730721 2299207680000000000000000000), (mkRat 62748517 284499640320000000000000000), (mkRat (-62748517) 224604979200000000000000000), (mkRat 815730721 2021444812800000000000000000), (mkRat (-62748517) 370598215680000000000000000), (mkRat 62748517 617663692800000000000000000), (mkRat (-815730721) 5558973235200000000000000000), (mkRat 815730721 3176556134400000000000000000), (mkRat (-815730721) 7411964313600000000000000000), (mkRat 62748517 117146910720000000000000000), (mkRat (-62748517) 92484403200000000000000000), (mkRat 62748517 263580549120000000000000000), (mkRat 815730721 832359628800000000000000000), (mkRat (-815730721) 1307993702400000000000000000), (mkRat 815730721 3051985305600000000000000000)]
/-- Every simplex in group 6 of 9-atom row 51 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 51 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 51 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 141754945423420802548228589234155179397825578693281145681690213219788753943265572625305552846945268834652754853356702259529180239814517356975851357593949208420073047 295537334059281396599875715982255833025382922524194210151527990147658850233632677662026964091320531444445327463450971068274949342860297444062375742765670569169728600801280000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart12
