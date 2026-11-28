/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 215. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 215, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 57788640000000000), (mkRat (-1) 61641216000000000), (mkRat (-1) 62233920000000000), (mkRat 1 41489280000000000), (mkRat 1 47416320000000000), (mkRat (-1) 38525760000000000), (mkRat 1 77051520000000000), (mkRat 1 88058880000000000), (mkRat (-1) 20744640000000000), (mkRat (-1) 26968032000000000), (mkRat 1 53936064000000000), (mkRat 1 61641216000000000), (mkRat (-1) 26968032000000000), (mkRat (-1) 26968032000000000), (mkRat 1 26968032000000000)]
/-- Every simplex in group 8 of 9-atom row 215 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 215 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 215 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 13566841158131018272446237895586736687514414846823226301467687568874007196150311883758325 1641923441074532494692018232018381369331954622534018260363886777572544840479690887889138450818020096) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
