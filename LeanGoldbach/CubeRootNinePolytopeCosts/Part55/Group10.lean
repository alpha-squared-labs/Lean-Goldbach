/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 217. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 217, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 2802800000000000000000), (mkRat (-3) 4841200000000000000000), (mkRat 3 1601600000000000000000), (mkRat (-27) 27227200000000000000000), (mkRat (-1) 1666000000000000000000), (mkRat 1 1862000000000000000000), (mkRat 3 3665200000000000000000), (mkRat 27 13613600000000000000000), (mkRat 3 2802800000000000000000), (mkRat 3 4841200000000000000000), (mkRat (-3) 1601600000000000000000), (mkRat (-27) 27227200000000000000000), (mkRat (-27) 27227200000000000000000), (mkRat (-3) 1601600000000000000000), (mkRat (-27) 13613600000000000000000), (mkRat (-27) 13613600000000000000000)]
/-- Every simplex in group 10 of 9-atom row 217 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 217 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 217 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 279603904330312701896360352962868522509180306376623721860101140805374605024799096990824106655539518620994047205867998831 604499371483222506050611422528366974858352753158407236248631210184751633363904429128565157339571654238336278711768993271338880000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
