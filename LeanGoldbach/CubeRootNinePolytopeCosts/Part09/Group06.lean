/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 81 137043200000000000000000), (mkRat (-81) 230809600000000000000000), (mkRat 9 16486400000000000000000), (mkRat (-9) 23552000000000000000000), (mkRat 9 32384000000000000000000), (mkRat (-243) 1720400000000000000000000), (mkRat 243 2202112000000000000000000), (mkRat (-27) 129536000000000000000000), (mkRat 27 129536000000000000000000), (mkRat (-27) 129536000000000000000000), (mkRat (-9) 17561600000000000000000), (mkRat 9 14049280000000000000000), (mkRat (-1) 1003520000000000000000), (mkRat 9 23982560000000000000000), (mkRat (-9) 40391680000000000000000), (mkRat 1 2885120000000000000000)]
/-- Every simplex in group 6 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 47632255252546217827405638386852933784302413268595051003634479906754306186625215746244460602238535053085119690811175772749434414305358051554194443592751021 56555247108521472755941822743764269890717970749506173227795345791325359437140374459429690986246691655635769094972365889598702468455842720228235099639512432300933120000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
