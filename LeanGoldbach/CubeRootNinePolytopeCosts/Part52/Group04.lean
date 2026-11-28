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
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 195, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 3276000000000000000000), (mkRat 3 24752000000000000000000), (mkRat (-3) 30940000000000000000000), (mkRat (-1) 3276000000000000000000), (mkRat 1 4550000000000000000000), (mkRat (-9) 86632000000000000000000), (mkRat 9 108290000000000000000000), (mkRat 1 4368000000000000000000), (mkRat (-3) 18200000000000000000000), (mkRat 3 50960000000000000000000), (mkRat (-3) 44590000000000000000000), (mkRat (-1) 7280000000000000000000), (mkRat 1 3276000000000000000000), (mkRat 3 20384000000000000000000), (mkRat 1 8153600000000000000000), (mkRat (-1) 3494400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 195 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 195 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 195 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 40790837895613630815723260725242758872647140927613646250936499935361479544325989168844087491146355289980809862361 599540597814461244730550963590589935851500681525970250356641078277650849613820557220822947233133560581016837994730587924000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
