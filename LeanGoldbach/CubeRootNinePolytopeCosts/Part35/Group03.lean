/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 25292800000000000000000), (mkRat 9 16384000000000000000000), (mkRat (-9) 14336000000000000000000), (mkRat (-3) 5324800000000000000000), (mkRat (-9) 14909440000000000000000), (mkRat 9 11468800000000000000000), (mkRat (-9) 11468800000000000000000), (mkRat (-27) 69222400000000000000000), (mkRat (-81) 193822720000000000000000), (mkRat 9 14909440000000000000000), (mkRat 3 17305600000000000000000), (mkRat 9 48455680000000000000000), (mkRat (-3) 26624000000000000000000), (mkRat (-3) 5324800000000000000000), (mkRat 9 26624000000000000000000), (mkRat 9 66560000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 15701664012849017936553628169286150344601919251869780047059223574647337429406125511123281746396739 37943497955510605235811947971202880977156966455362809086867409821836013813460918125638148495764062208000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
