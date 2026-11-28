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
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 2315264000000000000000000), (mkRat (-27) 289408000000000000000000), (mkRat 9 74480000000000000000000), (mkRat (-9) 66640000000000000000000), (mkRat (-27) 170240000000000000000000), (mkRat (-27) 125440000000000000000000), (mkRat 27 152320000000000000000000), (mkRat 27 125440000000000000000000), (mkRat 27 170240000000000000000000), (mkRat (-27) 125440000000000000000000), (mkRat 3 18620000000000000000000), (mkRat (-3) 16660000000000000000000), (mkRat (-9) 74480000000000000000000), (mkRat 27 119168000000000000000000), (mkRat (-27) 221312000000000000000000), (mkRat 27 163072000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 1811494954280944171260481473769392196129083080209932841981603048084983827172680563166931181423427848295300224278140267 5358963580323273690738576871222348853223326812968650107710805304114538565933059022332553668326235651494312985546353940906301440000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
