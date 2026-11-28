/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 69. -/

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 69, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 4000000000000000000000), (mkRat (-1) 3200000000000000000000), (mkRat 9 20800000000000000000000), (mkRat 3 6500000000000000000000), (mkRat (-3) 10000000000000000000000), (mkRat 27 85000000000000000000000), (mkRat (-3) 8320000000000000000000), (mkRat (-1) 2600000000000000000000), (mkRat 3 6656000000000000000000), (mkRat 1 2080000000000000000000), (mkRat (-3) 6656000000000000000000), (mkRat (-1) 2080000000000000000000), (mkRat 3 4000000000000000000000), (mkRat (-3) 4250000000000000000000), (mkRat (-27) 26000000000000000000000), (mkRat 9 10400000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 69 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 69 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 69 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 18702649110217529004568959308264194184030926585348325219594321280718320903449857934916939857452685729 24313115857242592587824235284216413270711621278463656225119492056309613775610726813555622771661303439170240000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
