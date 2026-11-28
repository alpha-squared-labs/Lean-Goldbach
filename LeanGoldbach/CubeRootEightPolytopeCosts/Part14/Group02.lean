/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 94. -/

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 8-atom row 94, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-4826809) 79478784000000000000000), (mkRat 4826809 79478784000000000000000), (mkRat 4826809 52985856000000000000000), (mkRat (-4826809) 33718272000000000000000), (mkRat 62748517 804722688000000000000000), (mkRat (-62748517) 536481792000000000000000), (mkRat 62748517 390168576000000000000000), (mkRat 62748517 468202291200000000000000), (mkRat (-62748517) 877879296000000000000000), (mkRat 4826809 62705664000000000000000), (mkRat (-62748517) 715309056000000000000000), (mkRat 62748517 476872704000000000000000), (mkRat (-62748517) 303464448000000000000000), (mkRat (-62748517) 216760320000000000000000), (mkRat (-62748517) 260112384000000000000000), (mkRat 62748517 189665280000000000000000)]
/-- Every simplex in group 2 of 8-atom row 94 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 8-atom row 94 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 8-atom row 94 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 9762789273254297825551266437826940933386618528055800868464858175286178356746555201985958102254264514551 200654310174785942081428062565007843593566994120668942402123123268941904162722143997217570751906512254674141184000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart14
