/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 102. -/

namespace LeanGoldbach.CubeRootNinePolytopePart31

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 26091520000000000000000), (mkRat (-3) 26499200000000000000000), (mkRat (-3) 22422400000000000000000), (mkRat (-9) 112112000000000000000000), (mkRat (-1) 4065600000000000000000), (mkRat 1 4336640000000000000000), (mkRat (-1) 6776000000000000000000), (mkRat 9 94864000000000000000000), (mkRat 9 37273600000000000000000), (mkRat (-9) 26091520000000000000000), (mkRat 9 13045760000000000000000), (mkRat (-9) 26091520000000000000000), (mkRat (-3) 9318400000000000000000), (mkRat 3 14336000000000000000000), (mkRat (-1) 2541000000000000000000), (mkRat (-1) 4235000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 15733574416506038006216652688681314264397626346893102315497194169147206833838626801377460015827633410074410897 57641908357385403958530204660041379654095267108567456371057168510782479517179286810260600734602799861926098988165120000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
