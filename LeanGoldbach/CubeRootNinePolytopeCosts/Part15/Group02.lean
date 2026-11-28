/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 60. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 60, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 95295200000000000000000), (mkRat (-27) 69305600000000000000000), (mkRat 81 205004800000000000000000), (mkRat (-81) 205004800000000000000000), (mkRat (-81) 389509120000000000000000), (mkRat (-81) 158412800000000000000000), (mkRat 81 108908800000000000000000), (mkRat (-9) 10890880000000000000000), (mkRat 9 13613600000000000000000)]
/-- Every simplex in group 2 of 9-atom row 60 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 60 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 60 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 22067933084718245287226452761649054730667277839731150416583111839304929910431462627365444374467607818195670108814825773916310429 38249153231373323678636632269661066368033393948927143803473625467787749858987976774000810231437622559643347859495694025224279125688320000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
