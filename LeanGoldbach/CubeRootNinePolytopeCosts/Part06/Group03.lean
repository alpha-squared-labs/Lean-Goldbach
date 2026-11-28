/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 40. -/

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 40, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 29920000000000000000000), (mkRat (-27) 329120000000000000000000), (mkRat (-3) 32912000000000000000000), (mkRat (-3) 37400000000000000000000), (mkRat 27 411400000000000000000000), (mkRat (-27) 658240000000000000000000), (mkRat 3 15400000000000000000000), (mkRat (-27) 169400000000000000000000), (mkRat 27 271040000000000000000000), (mkRat (-81) 433664000000000000000000), (mkRat (-3) 15400000000000000000000), (mkRat 27 169400000000000000000000), (mkRat (-27) 271040000000000000000000), (mkRat 81 433664000000000000000000), (mkRat (-81) 619520000000000000000000), (mkRat 3 9800000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 40 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 40 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 40 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 30699456390346732498311629388126878104349276355281662352165254616672991330119429728984054416391000946589613748676396841 70902180991067777336282195265841432955185477449892334045689104422319339582601586357947013247797610273081790988013814206054873600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart06
