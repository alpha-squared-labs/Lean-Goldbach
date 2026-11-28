/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 167. -/

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 167, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 1117200000000000000000), (mkRat 1 1564080000000000000000), (mkRat 1 3104640000000000000000), (mkRat (-1) 2457840000000000000000), (mkRat (-1) 3198720000000000000000), (mkRat (-1) 2284800000000000000000), (mkRat 1 2856000000000000000000), (mkRat (-1) 2932160000000000000000), (mkRat (-3) 8063440000000000000000), (mkRat 1 5864320000000000000000), (mkRat (-3) 9012080000000000000000), (mkRat 1 1693440000000000000000), (mkRat 1 1881600000000000000000), (mkRat (-1) 2661120000000000000000), (mkRat 1 2856000000000000000000), (mkRat (-1) 2284800000000000000000)]
/-- Every simplex in group 7 of 9-atom row 167 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 167 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 167 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 438004588736244938300463397243666679453200777275277841651781552529137720823916993466648788423233061493061 2056164203082886672166645349173207150033728252887398956885964658762841136784608627799419815085443619340004919317747200000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
