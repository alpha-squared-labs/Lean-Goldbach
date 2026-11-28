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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 102, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 68239360000000000000000), (mkRat 9 27722240000000000000000), (mkRat (-9) 53616640000000000000000), (mkRat (-1) 3696000000000000000000), (mkRat 1 3942400000000000000000), (mkRat (-1) 6160000000000000000000), (mkRat (-3) 12320000000000000000000), (mkRat 9 39424000000000000000000), (mkRat (-81) 670208000000000000000000), (mkRat 9 74547200000000000000000), (mkRat (-9) 52183040000000000000000), (mkRat 9 26091520000000000000000), (mkRat (-9) 52183040000000000000000), (mkRat (-3) 18636800000000000000000), (mkRat 3 28672000000000000000000), (mkRat 1 5082000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 102 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 102 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 102 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 699224923160042062276682788916364021673098395750475201952249515599017930227037530858031280523187674500930732312831100193301 3357948568889131353120320685355463270660873765975330170307490746811549387433238865947437069332047762637943485926512717126427331466752000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart31
