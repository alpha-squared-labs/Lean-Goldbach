/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 994840000000000000000000), (mkRat 243 1591744000000000000000000), (mkRat (-243) 2487100000000000000000000), (mkRat 243 2225300000000000000000000), (mkRat 729 9948400000000000000000000), (mkRat (-243) 1989680000000000000000000), (mkRat (-243) 2546790400000000000000000), (mkRat 243 1819136000000000000000000), (mkRat (-2187) 25467904000000000000000000), (mkRat 243 3183488000000000000000000), (mkRat (-3) 14630000000000000000000), (mkRat 3 13090000000000000000000), (mkRat 9 58520000000000000000000), (mkRat (-27) 93632000000000000000000), (mkRat 243 749056000000000000000000), (mkRat 27 146300000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 122290629433056097374404758958041542915916237340786484601531377299671291089522820855170446160380123521027894512561397 380502027182314633420750620283097564979604288293862086295356979520355901479218102783866913640132382903875440744181553625733120000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
