/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 54. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 54, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 9215360000000000000000), (mkRat 81 119799680000000000000000), (mkRat (-27) 58643200000000000000000), (mkRat (-81) 187658240000000000000000), (mkRat 81 174254080000000000000000), (mkRat (-81) 108908800000000000000000), (mkRat (-81) 158412800000000000000000), (mkRat (-3) 5236000000000000000000), (mkRat 9 11519200000000000000000), (mkRat (-81) 149749600000000000000000), (mkRat 81 149749600000000000000000), (mkRat 81 217817600000000000000000), (mkRat 81 149749600000000000000000), (mkRat 81 149749600000000000000000), (mkRat 81 217817600000000000000000), (mkRat (-27) 108908800000000000000000)]
/-- Every simplex in group 2 of 9-atom row 54 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 54 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 54 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 29510091371885634564568478839863104428832136993734877605158098617448187474169850768027355589983181521582075512403 36265602628232562996708856092443358515487035719481249118708720475647219832023730729377743753082813311479704614503776423936000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
