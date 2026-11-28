/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 25907200000000000000000), (mkRat 81 569958400000000000000000), (mkRat 27 156400000000000000000000), (mkRat (-27) 200192000000000000000000), (mkRat 3 11776000000000000000000), (mkRat (-9) 125120000000000000000000), (mkRat 9 160153600000000000000000), (mkRat (-9) 103628800000000000000000), (mkRat (-3) 9420800000000000000000), (mkRat 27 207257600000000000000000), (mkRat 27 103628800000000000000000), (mkRat (-243) 2279833600000000000000000), (mkRat 9 24472000000000000000000), (mkRat (-9) 32200000000000000000000), (mkRat (-27) 97888000000000000000000), (mkRat 27 164864000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 16258081221307271844679091012546711573377959461226932137029789133057638023459009732082227611104155301448657987989397339636284510567327578395146487 36556426492653855944106017801130196528456686137320791710862423907627026687957967585200275289152069150392941984984281206127739061675503645680423791711455360000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
