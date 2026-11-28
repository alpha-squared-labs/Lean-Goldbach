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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 192, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 475791360000000000000000000), (mkRat 815730721 4496228352000000000000000000), (mkRat (-62748517) 374685696000000000000000000), (mkRat 62748517 999161856000000000000000000), (mkRat 62748517 1124057088000000000000000000), (mkRat (-815730721) 2397988454400000000000000000), (mkRat 62748517 199832371200000000000000000), (mkRat (-62748517) 399664742400000000000000000), (mkRat 62748517 1132383436800000000000000000), (mkRat 62748517 1273931366400000000000000000), (mkRat (-62748517) 849287577600000000000000000), (mkRat (-815730721) 1453326336000000000000000000), (mkRat 815730721 1634992128000000000000000000), (mkRat 62748517 136249344000000000000000000), (mkRat 815730721 3529506816000000000000000000), (mkRat 62748517 272498688000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 192 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 192 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 192 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1624676050915947212199994751520093597240437656379988566712503663457568302111765861569380287559661040534187695682396658527018221440607207242389 14655656879971789283046112659683811798637889139349658927709208835526758481341843553914508341093894727529125688046737154537516664916810676637212973465600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
