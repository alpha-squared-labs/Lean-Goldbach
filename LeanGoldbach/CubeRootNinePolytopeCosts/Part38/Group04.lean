/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 127. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 127, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 276640000000000000000000), (mkRat (-9) 39520000000000000000000), (mkRat 9 39520000000000000000000), (mkRat (-3) 9500000000000000000000), (mkRat 3 4250000000000000000000), (mkRat 9 24700000000000000000000), (mkRat (-9) 24700000000000000000000), (mkRat (-729) 3785600000000000000000000), (mkRat 729 3596320000000000000000000), (mkRat 81 513760000000000000000000), (mkRat (-81) 513760000000000000000000), (mkRat (-729) 3785600000000000000000000), (mkRat 729 3596320000000000000000000), (mkRat 81 513760000000000000000000), (mkRat 81 513760000000000000000000), (mkRat (-3) 3584000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 127 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 127 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 127 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 18735690144506169741244270308315962254149238696652495285769802253890211068905216839522113560214874311877919197086478781880703 74771577862926387357389546617921437112219870039360885231814528388556276738449011761213943841236520562069833091671693390634370720690400000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
