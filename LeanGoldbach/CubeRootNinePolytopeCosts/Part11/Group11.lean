/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-243) 595840000000000000000000), (mkRat 243 1304576000000000000000000), (mkRat (-243) 931840000000000000000000), (mkRat (-27) 163072000000000000000000), (mkRat 27 154918400000000000000000), (mkRat (-243) 1239347200000000000000000), (mkRat 729 2478694400000000000000000), (mkRat (-27) 95334400000000000000000), (mkRat 27 68096000000000000000000), (mkRat (-243) 953344000000000000000000), (mkRat 27 119168000000000000000000), (mkRat 27 110656000000000000000000), (mkRat (-27) 81536000000000000000000), (mkRat 243 774592000000000000000000), (mkRat 243 1003520000000000000000000), (mkRat (-243) 716800000000000000000000)]
/-- Every simplex in group 11 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 390612422613651143108513082098483636862140976990239911626539701466788653196041305761213517261820404586671 699286539195772350628267230309551757980120802715123349499659754425074180003189619793854472089047937663107414732800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
