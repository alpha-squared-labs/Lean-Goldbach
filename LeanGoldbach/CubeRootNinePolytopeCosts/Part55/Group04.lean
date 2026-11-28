/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 211. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 211, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 25480000000000000000000), (mkRat 81 637000000000000000000000), (mkRat 729 4331600000000000000000000), (mkRat 729 4115020000000000000000000), (mkRat 81 173264000000000000000000), (mkRat 729 2665600000000000000000000), (mkRat 729 2532320000000000000000000), (mkRat (-729) 2351440000000000000000000), (mkRat (-81) 106624000000000000000000), (mkRat 81 99008000000000000000000), (mkRat (-729) 2665600000000000000000000), (mkRat 729 2532320000000000000000000), (mkRat 729 2351440000000000000000000), (mkRat (-81) 106624000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 211 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 211 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 211 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 387087410945363653444686124712115768644195156828824499791883997697248489562472583840564299804778623027776420025267248733130059969981 2482534338946694961246094302782095155765361980814623031988909081895794648174260832605926319145836063420103614334029085176482319457280000000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
