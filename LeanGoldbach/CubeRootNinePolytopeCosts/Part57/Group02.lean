/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 229. -/

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 229, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 300862107000000000), (mkRat (-1) 367720353000000000), (mkRat 1 313474560000000000), (mkRat (-1) 564254208000000000), (mkRat (-1) 317392992000000000), (mkRat 1 544102272000000000), (mkRat (-1) 489692044800000000), (mkRat 1 250513754400000000), (mkRat (-1) 265249857600000000), (mkRat (-1) 244846022400000000), (mkRat (-1) 250513754400000000), (mkRat 1 489692044800000000), (mkRat 1 188084736000000000), (mkRat (-1) 338552524800000000), (mkRat (-1) 366765235200000000), (mkRat (-1) 194844031200000000)]
/-- Every simplex in group 2 of 9-atom row 229 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 229 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 229 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 50510487427693035256903874389368892734670933401941287968385461262988256447170864573980159198458874777962774516576949069300661920264571159901754475 49970294086357933417795676081864704194732770840593499305231830223085794155034788931350445455437497162342393631143536598157279932643840600064801830690807943168) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
