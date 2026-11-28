/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 66. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 66, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 326998425600000000000000000), (mkRat (-62748517) 449622835200000000000000000), (mkRat (-62748517) 217998950400000000000000000), (mkRat 62748517 217998950400000000000000000), (mkRat 62748517 449622835200000000000000000), (mkRat (-62748517) 326998425600000000000000000), (mkRat 62748517 373712486400000000000000000), (mkRat (-62748517) 373712486400000000000000000), (mkRat 62748517 871995801600000000000000000), (mkRat (-62748517) 963477504000000000000000000), (mkRat 62748517 700710912000000000000000000), (mkRat (-62748517) 1089994752000000000000000000), (mkRat 62748517 196199055360000000000000000), (mkRat (-62748517) 294298583040000000000000000), (mkRat (-62748517) 336341237760000000000000000), (mkRat 815730721 2690729902080000000000000000)]
/-- Every simplex in group 1 of 9-atom row 66 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 66 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 66 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 121318392954297110813261513513301255996409276195233388603672530371349773565011549552173074683457972445759812804050700431699703781889927 419174517815953608920395213838816578203731049322204008049507328759547473673679142070132905210169272192229442534058456679885456997599811353968640000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
