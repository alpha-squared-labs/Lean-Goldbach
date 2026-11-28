/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 87. -/

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 8-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 151732224000000000000000), (mkRat 62748517 202309632000000000000000), (mkRat 4826809 26492928000000000000000), (mkRat (-62748517) 317915136000000000000000), (mkRat 62748517 202309632000000000000000), (mkRat (-62748517) 269746176000000000000000), (mkRat 62748517 289013760000000000000000), (mkRat (-4826809) 32112640000000000000000), (mkRat (-62748517) 289013760000000000000000), (mkRat (-62748517) 252887040000000000000000), (mkRat 4826809 28098560000000000000000), (mkRat 62748517 252887040000000000000000)]
/-- Every simplex in group 6 of 8-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 8-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 8-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 13421098835052378080683323386197443843231720830167317988805665802003260145288267879326640564547941 313404162189660297036607164112045580166746832061830893587659715801655428764718657752145747005559107747840000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart10
