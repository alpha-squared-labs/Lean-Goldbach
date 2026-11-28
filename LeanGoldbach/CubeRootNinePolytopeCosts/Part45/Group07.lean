/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 164. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 164, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 12700876800000000000000000000), (mkRat (-815730721) 18627952640000000000000000000), (mkRat (-815730721) 12700876800000000000000000000), (mkRat 815730721 9358540800000000000000000000), (mkRat (-62748517) 237895680000000000000000000), (mkRat (-815730721) 4757913600000000000000000000), (mkRat 62748517 216268800000000000000000000), (mkRat (-815730721) 6350438400000000000000000000), (mkRat 815730721 8218214400000000000000000000), (mkRat 62748517 334233600000000000000000000), (mkRat 62748517 216268800000000000000000000), (mkRat (-815730721) 4109107200000000000000000000), (mkRat (-815730721) 12700876800000000000000000000), (mkRat 815730721 16436428800000000000000000000), (mkRat 815730721 9358540800000000000000000000), (mkRat (-62748517) 584908800000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 164 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 164 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 164 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 1659616148406996940437501463077400865505426212994680780678146543158494417811846197735712040767962887030820950854905109214245928812531239551 18376860390190686430741375995846369179296119561680036750268135156477875254246842460039598418613757278609675318752767068484059274211401866810490880000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
