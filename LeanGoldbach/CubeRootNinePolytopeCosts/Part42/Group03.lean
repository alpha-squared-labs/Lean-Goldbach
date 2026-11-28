/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 152. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 152, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 2246400000000000000000), (mkRat (-1) 2808000000000000000000), (mkRat 1 1872000000000000000000), (mkRat 1 2246400000000000000000), (mkRat 1 2246400000000000000000), (mkRat 1 3993600000000000000000), (mkRat (-1) 3993600000000000000000), (mkRat 1 6323200000000000000000), (mkRat (-1) 4742400000000000000000), (mkRat (-1) 4742400000000000000000), (mkRat (-3) 12646400000000000000000), (mkRat 9 19148800000000000000000), (mkRat (-1) 563200000000000000000), (mkRat 1 1536000000000000000000), (mkRat (-3) 3942400000000000000000), (mkRat (-9) 21063680000000000000000)]
/-- Every simplex in group 3 of 9-atom row 152 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 152 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 152 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 376734134727309076936793267294603152215997672462121014718227591261067886103031809707324617220115594754874283990003037 1119879217772734384302336680244152964359795617901376871913237798401579442989120039667495727812573272450204581389147181053962444800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
