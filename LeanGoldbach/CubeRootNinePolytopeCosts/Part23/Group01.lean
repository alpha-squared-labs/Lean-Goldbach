/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 87. -/

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 729 10932812800000000000000000), (mkRat (-243) 2877056000000000000000000), (mkRat (-729) 13666016000000000000000000), (mkRat 729 14385280000000000000000000), (mkRat 81 1006969600000000000000000), (mkRat (-243) 4027878400000000000000000), (mkRat 81 1051232000000000000000000), (mkRat (-81) 1106560000000000000000000), (mkRat 81 575411200000000000000000), (mkRat (-81) 542214400000000000000000), (mkRat 243 2168857600000000000000000), (mkRat (-729) 4027878400000000000000000), (mkRat (-81) 575411200000000000000000), (mkRat 27 151424000000000000000000), (mkRat 81 719264000000000000000000), (mkRat (-81) 757120000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 10581480000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 10581480000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 39904398272987455115068942320517621737655096494368335577057853647717138059478607870372772197925003786497294493609 414931775946566716869823922972656623809803383074226958819306845181397026168215150620544673452659640776163404991283200000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 10581480000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
