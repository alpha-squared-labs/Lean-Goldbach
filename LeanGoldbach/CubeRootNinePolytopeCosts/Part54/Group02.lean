/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 198. -/

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 198, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 125850816000000000), (mkRat 1 188776224000000000), (mkRat 1 83900544000000000), (mkRat (-1) 83900544000000000), (mkRat (-1) 179786880000000000), (mkRat 1 269680320000000000), (mkRat 1 333889920000000000), (mkRat 1 73412976000000000), (mkRat (-1) 117460761600000000), (mkRat (-1) 166402745600000000), (mkRat 1 140802323200000000), (mkRat (-1) 117460761600000000), (mkRat (-1) 102778166400000000), (mkRat 1 73412976000000000), (mkRat 1 173932281600000000), (mkRat 1 221260793600000000)]
/-- Every simplex in group 2 of 9-atom row 198 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 198 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 198 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 2917382182212225164033907046742627739042028945152913842036801556053470388217874157920560190579158699413532773497759049844430261137925 707856841573403708763844515926142499082473540071952706612832720578489796146518375115338047945168085275938640810298992114420546675336312316186752) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
