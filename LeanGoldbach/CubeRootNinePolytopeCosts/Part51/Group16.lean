/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 16 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 16343040000000000000000), (mkRat (-1) 18063360000000000000000), (mkRat 1 24837120000000000000000), (mkRat (-1) 19662720000000000000000), (mkRat 1 23347200000000000000000), (mkRat 1 25804800000000000000000), (mkRat 1 18278400000000000000000), (mkRat 1 11289600000000000000000), (mkRat (-1) 13406400000000000000000), (mkRat (-1) 13708800000000000000000), (mkRat 1 15993600000000000000000), (mkRat (-1) 27417600000000000000000), (mkRat 1 15993600000000000000000), (mkRat (-1) 30159360000000000000000), (mkRat 1 23876160000000000000000), (mkRat (-1) 15193920000000000000000)]
/-- Every simplex in group 16 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup16.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 16 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup16.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 16 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup16_valid_and_cost :
    simplexGroup16.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup16.map (·.upper)).sum = (mkRat 23963593093253065574186928660031854474918506208353057514025697116463059354076068229933356767887047411699159 724350699826699559487530637725956811446161399854995193858219595790651899751311418064477754081253458873241715453301964800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup16 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
