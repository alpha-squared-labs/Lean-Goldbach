/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 46. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 46, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 4402257592320000000000000000), (mkRat (-815730721) 6325933178880000000000000000), (mkRat (-62748517) 373405777920000000000000000), (mkRat 62748517 275141099520000000000000000), (mkRat 62748517 615021281280000000000000000), (mkRat 62748517 790741647360000000000000000), (mkRat (-62748517) 615021281280000000000000000), (mkRat (-62748517) 343926374400000000000000000), (mkRat 4826809 21495398400000000000000000), (mkRat 62748517 466757222400000000000000000), (mkRat (-62748517) 768776601600000000000000000), (mkRat (-62748517) 461265960960000000000000000), (mkRat 62748517 358762414080000000000000000), (mkRat 815730721 5381436211200000000000000000), (mkRat 62748517 683356979200000000000000000), (mkRat 62748517 539492352000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 46 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 46 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 46 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 9026956416086729146642302727029385128851219678956714218521851921986134177249633397520746531880132518916273430986352437247135699891565774098783 39998942287819436873431829248443546884182950736172419821992168841485021707765252513197732708735958164638181581072132689414741688150497831984971707842560000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
