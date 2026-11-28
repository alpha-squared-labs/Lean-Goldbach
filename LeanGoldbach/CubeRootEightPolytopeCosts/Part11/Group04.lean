/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the eight-factor row 90. -/

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 8-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 5096000000000000000), (mkRat (-3) 5488000000000000000), (mkRat 27 54880000000000000000), (mkRat (-243) 439040000000000000000), (mkRat 27 71344000000000000000), (mkRat (-243) 570752000000000000000), (mkRat (-9) 28537600000000000000), (mkRat 3 3567200000000000000), (mkRat (-3) 3841600000000000000), (mkRat (-9) 15366400000000000000), (mkRat (-27) 39239200000000000000), (mkRat 81 224224000000000000000), (mkRat (-81) 285376000000000000000), (mkRat (-27) 56056000000000000000), (mkRat (-3) 3567200000000000000), (mkRat 3 3841600000000000000)]
/-- Every simplex in group 4 of 8-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 72072000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 8-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 72072000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 8-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 8638186775054803705366501229825100582219863020394638604153180039329804448978210887 34142754159025972211346726699644972574362620403453733618611729267996729700882100158835584000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 72072000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart11
