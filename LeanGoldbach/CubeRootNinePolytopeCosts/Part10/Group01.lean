/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 45. -/

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 45, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 1165303480320000000000000000), (mkRat 815730721 2913258700800000000000000000), (mkRat 815730721 1165303480320000000000000000), (mkRat 815730721 4369888051200000000000000000), (mkRat (-815730721) 2809213747200000000000000000), (mkRat (-815730721) 1747955220480000000000000000), (mkRat (-815730721) 873977610240000000000000000), (mkRat 815730721 1498247331840000000000000000), (mkRat (-815730721) 5992989327360000000000000000), (mkRat 815730721 6742112993280000000000000000), (mkRat 815730721 3995326218240000000000000000), (mkRat (-815730721) 3424565329920000000000000000), (mkRat 815730721 1373393387520000000000000000), (mkRat (-815730721) 2354388664320000000000000000), (mkRat 815730721 5381459804160000000000000000), (mkRat (-815730721) 915595591680000000000000000)]
/-- Every simplex in group 1 of 9-atom row 45 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 45 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 45 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 11796748028766308185969700762470099853289179604133144642604253774168635195393818004307240880950754392748424646206917258626989 16728290416685855039902252921871667275364576001920008426153872170066755253809588234418860572493222241125004170357968390660608522977280000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
