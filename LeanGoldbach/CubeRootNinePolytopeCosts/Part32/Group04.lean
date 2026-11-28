/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 104. -/

namespace LeanGoldbach.CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 104, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-243) 1424192000000000000000000), (mkRat (-243) 1591744000000000000000000), (mkRat 243 1273395200000000000000000), (mkRat 27 74905600000000000000000), (mkRat (-27) 130750400000000000000000), (mkRat 243 2615008000000000000000000), (mkRat (-9) 45762640000000000000000), (mkRat 9 46914560000000000000000), (mkRat 9 55711040000000000000000), (mkRat 27 79587200000000000000000), (mkRat 243 1591744000000000000000000), (mkRat 27 75697600000000000000000), (mkRat 9 26494160000000000000000), (mkRat (-9) 36861440000000000000000), (mkRat 81 302790400000000000000000), (mkRat (-27) 137632000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 104 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 104 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 104 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 6408045442334408873779178345239211127009338254039700793125721648229911926377282246140198426552530594076182642761207333321337 28550382998538710452616879661155038850245391414839893886675013965473879778799372153151276545265867289470664687293772989034967794860441600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart32
