/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 61. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 61, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 3567255552000000000000000000), (mkRat 62748517 178362777600000000000000000), (mkRat (-815730721) 2675441664000000000000000000), (mkRat (-62748517) 133772083200000000000000000), (mkRat (-62748517) 133772083200000000000000000), (mkRat (-815730721) 3032167219200000000000000000), (mkRat 815730721 2358352281600000000000000000), (mkRat (-62748517) 178362777600000000000000000), (mkRat 815730721 4169229926400000000000000000), (mkRat (-815730721) 3242734387200000000000000000), (mkRat 62748517 245248819200000000000000000), (mkRat (-815730721) 5558973235200000000000000000), (mkRat 815730721 4323645849600000000000000000), (mkRat 62748517 254332108800000000000000000), (mkRat (-815730721) 3765436416000000000000000000), (mkRat 815730721 2635805491200000000000000000)]
/-- Every simplex in group 4 of 9-atom row 61 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 61 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 61 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 124147936995852212871390732037299793645129581588474216663103947181771260290492358095262034133503088589129621676801817267782700024714916563018270989630326721 338986511420116949631219336803212767868808912916618823777250538061272631088405138794869273644928460062272215381973897208715080472212197750807694211245886024974336000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
