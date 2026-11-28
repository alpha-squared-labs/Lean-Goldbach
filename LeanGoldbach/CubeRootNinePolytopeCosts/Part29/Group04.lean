/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 97. -/

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 3953708236800000000000000000), (mkRat (-815730721) 2630924369920000000000000000), (mkRat 815730721 2630924369920000000000000000), (mkRat 815730721 5590714286080000000000000000), (mkRat (-2447192163) 5261848739840000000000000000), (mkRat (-62748517) 842268672000000000000000000), (mkRat 62748517 336907468800000000000000000), (mkRat (-815730721) 4042889625600000000000000000), (mkRat 62748517 786117427200000000000000000), (mkRat (-4826809) 87346380800000000000000000), (mkRat 815730721 5083339161600000000000000000), (mkRat 815730721 5083339161600000000000000000), (mkRat (-815730721) 4659727564800000000000000000), (mkRat (-815730721) 4518523699200000000000000000)]
/-- Every simplex in group 4 of 9-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 717748111424505565361950467709050969451946973325550088905316984779527827968704470672184861893816923010680542249861283149407479864270862295946189220623667621593461 4798803978049984001942281805040101747590768177730594831688565883829431482509792278320327277198134152683379952617698056839510915201852254105013942083441237119013315464396800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
