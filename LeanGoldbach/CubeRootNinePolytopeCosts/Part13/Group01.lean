/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 52. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 52, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 667340800000000000000000), (mkRat (-27) 66734080000000000000000), (mkRat 27 109634560000000000000000), (mkRat 81 175616000000000000000000), (mkRat (-81) 298547200000000000000000), (mkRat 27 59709440000000000000000), (mkRat (-27) 184647680000000000000000), (mkRat (-27) 136478720000000000000000), (mkRat 27 145080320000000000000000), (mkRat 27 107233280000000000000000), (mkRat (-9) 12544000000000000000000), (mkRat 9 21324800000000000000000), (mkRat (-3) 4264960000000000000000), (mkRat 3 6702080000000000000000), (mkRat (-27) 73722880000000000000000), (mkRat 243 1450803200000000000000000)]
/-- Every simplex in group 1 of 9-atom row 52 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 52 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 52 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 684833589544085433087771713822206626462544677807506211496493869608213621824976790711081374035264813702364011151464624728951815660455710120690740897521 999287202013726869174557620530894949808002160184068146633522804209757200136424545444312800980151184346180575215153499293566079252263261464016871902156425500672000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
