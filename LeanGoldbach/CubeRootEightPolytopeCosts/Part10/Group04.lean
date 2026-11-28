/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 87. -/

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 8-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 108380160000000000000000), (mkRat 62748517 198696960000000000000000), (mkRat (-62748517) 158957568000000000000000), (mkRat 62748517 180633600000000000000000), (mkRat (-62748517) 248371200000000000000000), (mkRat 62748517 198696960000000000000000), (mkRat (-62748517) 331161600000000000000000), (mkRat 62748517 361267200000000000000000), (mkRat 62748517 413952000000000000000000), (mkRat (-4826809) 35481600000000000000000), (mkRat (-4826809) 59136000000000000000000), (mkRat 4826809 25804800000000000000000), (mkRat (-62748517) 325140480000000000000000), (mkRat 62748517 325140480000000000000000), (mkRat (-62748517) 397393920000000000000000), (mkRat 62748517 496742400000000000000000)]
/-- Every simplex in group 4 of 8-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 8-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 8-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 1098755775308074041893050408311839391828492595397688620109082437660055487409923076304828246755487036093407834251 18959332738168789383777042730710889481648942324692498448215093032605644110501018766106577404791704361219730727685324800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart10
