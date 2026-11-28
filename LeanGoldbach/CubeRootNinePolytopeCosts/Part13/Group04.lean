/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 52. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 52, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 26378240000000000000000), (mkRat 3 19496960000000000000000), (mkRat (-3) 20725760000000000000000), (mkRat (-3) 15319040000000000000000), (mkRat 1 1792000000000000000000), (mkRat (-1) 3046400000000000000000), (mkRat 1 1827840000000000000000), (mkRat (-1) 2872320000000000000000), (mkRat 3 10531840000000000000000), (mkRat (-27) 207257600000000000000000), (mkRat (-27) 153190400000000000000000), (mkRat 27 105318400000000000000000), (mkRat (-1) 2240000000000000000000), (mkRat 1 3808000000000000000000), (mkRat (-1) 2284800000000000000000), (mkRat 1 3590400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 52 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 52 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 52 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 1021227477883594352924085148426319567717108615143350613924188723391095157058225326288746067370629066699104715805066385628130707 1824573355425976662024678463063384758684965465117474244223283809790428475122821888223539855255535181131964976830348675382468369974313984000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
