/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 43520000000000000000000), (mkRat (-9) 51200000000000000000000), (mkRat (-1) 2532320000000000000000), (mkRat 1 2261000000000000000000), (mkRat 1 2856000000000000000000), (mkRat (-1) 3360000000000000000000), (mkRat (-1) 1862000000000000000000), (mkRat 1 1960000000000000000000), (mkRat (-3) 9520000000000000000000), (mkRat 3 11200000000000000000000), (mkRat 1 5440000000000000000000), (mkRat (-1) 6400000000000000000000), (mkRat 1 7862400000000000000000), (mkRat (-1) 4193280000000000000000), (mkRat (-1) 10670400000000000000000), (mkRat (-1) 8892000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 76140366903769752634251628427548892292103911305271366598219136923663083324959334414154906249996554269696453288899347647887 232366718048855825459193756846190453517901612212441518346414258089406657662811338696374953475523598202065072476141357249497879736320000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
