/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 205. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 205, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 6975757441 810000000000000000000000), (mkRat 6975757441 2632500000000000000000000), (mkRat 410338673 109687500000000000000000), (mkRat (-410338673) 160875000000000000000000), (mkRat 6975757441 648000000000000000000000)]
/-- Every simplex in group 10 of 9-atom row 205 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 205 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 205 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 609718175171503517497329121808303685205562460000750161568837065011862476207351430308048726719110572182554363141 678070777104615207967393771978331832913945739229383185973486090134004370760558712102288040465511884638691585330000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
