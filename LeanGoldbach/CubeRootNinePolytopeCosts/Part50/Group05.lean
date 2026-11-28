/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 192. -/

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 192, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 2372612915200000000000000000), (mkRat 815730721 2264766873600000000000000000), (mkRat (-815730721) 2426535936000000000000000000), (mkRat 815730721 2224324608000000000000000000), (mkRat (-815730721) 4152072601600000000000000000), (mkRat (-815730721) 3892568064000000000000000000), (mkRat 815730721 1395654656000000000000000000), (mkRat 62748517 126877696000000000000000000), (mkRat (-815730721) 2442395648000000000000000000), (mkRat (-62748517) 55508992000000000000000000), (mkRat (-815730721) 1065772646400000000000000000), (mkRat (-62748517) 88814387200000000000000000), (mkRat 62748517 44407193600000000000000000), (mkRat 815730721 3019689164800000000000000000), (mkRat 815730721 2830958592000000000000000000), (mkRat (-815730721) 1776287744000000000000000000)]
/-- Every simplex in group 5 of 9-atom row 192 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 192 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 192 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 9112892175555179956965773564848625048843271943007572330972995759050294998400693892302556798422870961277696933426041375102967 36465486682672902540219503448761515576473158731766233970641188036251939785914350991441715002509970128863606417856314907529768295464960000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
