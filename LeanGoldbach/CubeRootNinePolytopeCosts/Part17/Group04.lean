/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 71. -/

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 71, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 71162000000000000000000), (mkRat 9 68425000000000000000000), (mkRat 1 5083000000000000000000), (mkRat 1 7429000000000000000000), (mkRat 3 28262500000000000000000), (mkRat (-9) 92862500000000000000000), (mkRat (-1) 4066400000000000000000), (mkRat (-1) 5943200000000000000000), (mkRat 1 11886400000000000000000), (mkRat (-3) 56525000000000000000000), (mkRat 9 185725000000000000000000), (mkRat (-1) 14858000000000000000000), (mkRat (-1) 3359200000000000000000), (mkRat 1 6718400000000000000000), (mkRat 1 4199000000000000000000), (mkRat (-3) 14696500000000000000000)]
/-- Every simplex in group 4 of 9-atom row 71 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 71 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 71 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 144130184664398881238904283900892902197690652351055339047946942705330584241546154211631401295193549808296214006542722373629515604674273 609828322919025298132983415295304580008539798417129982131576443012147122204117428151642061829946226156142263406837104071082131624738279970560000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
