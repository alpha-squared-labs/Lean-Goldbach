/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 131. -/

namespace LeanGoldbach.CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 131, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1162261467) 4505600000000000000000000), (mkRat (-1162261467) 4956160000000000000000000), (mkRat 129140163 450560000000000000000000), (mkRat (-10460353203) 58572800000000000000000000), (mkRat (-10460353203) 82001920000000000000000000), (mkRat (-10460353203) 69386240000000000000000000), (mkRat 10460353203 58572800000000000000000000), (mkRat 10460353203 82001920000000000000000000), (mkRat 10460353203 69386240000000000000000000), (mkRat (-10460353203) 58572800000000000000000000), (mkRat 3486784401 11714560000000000000000000), (mkRat 3486784401 16400384000000000000000000), (mkRat 3486784401 13877248000000000000000000), (mkRat (-3486784401) 9714073600000000000000000), (mkRat (-3486784401) 11714560000000000000000000)]
/-- Every simplex in group 9 of 9-atom row 131 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 131 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 131 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 739822898362801625861116959715252101861965380847252652234989793172984924790231026711262051228874160185076947 4968354515212785070918760890193841651158206559346791175419812543019770173479227303944907251050536632826583828480000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart38
