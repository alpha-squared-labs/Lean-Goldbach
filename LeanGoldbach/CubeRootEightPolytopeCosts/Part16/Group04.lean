/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 97. -/

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 8-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 35840000000000000000), (mkRat (-81) 116480000000000000000), (mkRat (-243) 394240000000000000000), (mkRat 729 689920000000000000000), (mkRat 243 286720000000000000000), (mkRat (-27) 40960000000000000000), (mkRat 9 6860000000000000000), (mkRat 27 27440000000000000000), (mkRat (-9) 10780000000000000000), (mkRat (-81) 86240000000000000000), (mkRat 81 50960000000000000000), (mkRat (-27) 25480000000000000000)]
/-- Every simplex in group 4 of 8-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 8-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 8-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 412921938002665833046032721523194393972431863849633099342746073668712598051139 2266743868254512300632084917015465532144092560870302680387951018177058902740053971824640000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart16
