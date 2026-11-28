/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 195. -/

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 195, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 17981600000000000000000), (mkRat (-1) 6624800000000000000000), (mkRat 1 7571200000000000000000), (mkRat 1 7280000000000000000000), (mkRat (-1) 3276000000000000000000), (mkRat (-3) 20384000000000000000000), (mkRat (-1) 8153600000000000000000), (mkRat 1 3494400000000000000000), (mkRat 1 7134400000000000000000), (mkRat (-1) 7526400000000000000000), (mkRat 1 3225600000000000000000), (mkRat 1 7996800000000000000000), (mkRat (-1) 9329600000000000000000), (mkRat 1 7280000000000000000000), (mkRat (-1) 3276000000000000000000), (mkRat (-3) 24752000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 195 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 195 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 195 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 16312548329932764146408014386767236186263133821411743161747662904245300216062797269105587560126835228738317526013365341439 232728519327440661762655534182604576225476704610559478185508164332758089929470767787803359233509826276747455152111265312583088000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
