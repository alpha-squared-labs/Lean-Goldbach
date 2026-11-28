/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 232. -/

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 232, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-6975757441) 27648000000000000000000000), (mkRat 6975757441 24192000000000000000000000), (mkRat (-6975757441) 12096000000000000000000000), (mkRat 6975757441 13608000000000000000000000), (mkRat 6975757441 5103000000000000000000000), (mkRat (-6975757441) 3402000000000000000000000), (mkRat (-6975757441) 1559250000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 232 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 232 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 232 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 2913150551315353920427755443494606809140501435983426879766316044666092024351835761283553408908582254569847 18968931712030486575726935914929497809414011979389552453453061664862981031148830904023293142714198425600000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
