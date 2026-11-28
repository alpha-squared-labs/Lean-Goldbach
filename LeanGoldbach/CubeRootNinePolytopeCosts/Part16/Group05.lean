/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 67. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 67, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 7000000000000000000000), (mkRat 1 2100000000000000000000), (mkRat (-1) 2940000000000000000000), (mkRat 1 1176000000000000000000), (mkRat (-9) 30976000000000000000000), (mkRat 1 2816000000000000000000), (mkRat (-1) 3584000000000000000000), (mkRat 1 1344000000000000000000), (mkRat (-1) 1176000000000000000000), (mkRat 27 56000000000000000000000), (mkRat (-3) 5600000000000000000000), (mkRat 3 7840000000000000000000), (mkRat (-3) 3136000000000000000000), (mkRat 3 3136000000000000000000), (mkRat 9 24780800000000000000000), (mkRat (-1) 2252800000000000000000)]
/-- Every simplex in group 5 of 9-atom row 67 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 67 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 67 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 54744624486767151212902078954324335922836609194730682167871544228781555446754870828039960940396229911 49611804056200490578771350882310176751246978261328935144149459235377751109588915923782133400830799855458099200000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
