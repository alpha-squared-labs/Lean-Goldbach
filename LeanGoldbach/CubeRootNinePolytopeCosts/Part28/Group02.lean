/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 18278400000000000000000), (mkRat (-9) 254679040000000000000000), (mkRat (-9) 318348800000000000000000), (mkRat 3 67020800000000000000000), (mkRat (-1) 3144960000000000000000), (mkRat 1 4112640000000000000000), (mkRat 1 13708800000000000000000), (mkRat 1 8517600000000000000000), (mkRat (-1) 13104000000000000000000), (mkRat (-1) 16088800000000000000000), (mkRat 1 3931200000000000000000), (mkRat (-1) 5140800000000000000000), (mkRat (-1) 17136000000000000000000), (mkRat 3 39603200000000000000000), (mkRat (-9) 102968320000000000000000), (mkRat (-3) 39603200000000000000000)]
/-- Every simplex in group 2 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 695806886285948495015083710225969601062855689347225458863539069390612782660427262221159754067500789412380330821722033491 4980316466674926229677009783569815744572053385534378110437146422130961812796343303934850155208021678506307826565392920280563200000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
