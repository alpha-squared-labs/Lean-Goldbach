/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 44. -/

namespace LeanGoldbach.CubeRootNinePolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 44, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 27 179200000000000000000000), (mkRat (-27) 140800000000000000000000), (mkRat (-81) 286720000000000000000000), (mkRat 81 229376000000000000000000), (mkRat (-27) 143360000000000000000000), (mkRat 27 174080000000000000000000), (mkRat 729 2007040000000000000000000), (mkRat (-729) 1605632000000000000000000), (mkRat 81 114688000000000000000000), (mkRat 9 20480000000000000000000), (mkRat (-81) 348160000000000000000000), (mkRat (-9) 16384000000000000000000), (mkRat (-81) 489440000000000000000000), (mkRat 81 644000000000000000000000), (mkRat 243 1957760000000000000000000), (mkRat (-243) 3297280000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 44 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 68643960000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 44 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 68643960000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 44 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 200181262454607694866708259265936293438151850235455661729743360112719625478262750646644709295781177574347343096620794409356651497428145415756521079755451 315725374086229161183653741338510684275764990062106772938307611251816572919308303049227897966256188467742210151965782510491917041554183477168328856742024052858880000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 68643960000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart09
