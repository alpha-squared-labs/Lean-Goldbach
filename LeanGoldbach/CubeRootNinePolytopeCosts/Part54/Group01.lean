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
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 198, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 179786880000000000), (mkRat 1 166944960000000000), (mkRat (-1) 119857920000000000), (mkRat (-1) 119857920000000000), (mkRat 1 111296640000000000), (mkRat 1 64538880000000000), (mkRat 1 64538880000000000), (mkRat 1 58084992000000000), (mkRat (-1) 59928960000000000), (mkRat 1 89893440000000000), (mkRat (-1) 134840160000000000), (mkRat (-1) 166944960000000000), (mkRat 1 83900544000000000), (mkRat (-1) 125850816000000000), (mkRat 1 83900544000000000), (mkRat 1 87127488000000000)]
/-- Every simplex in group 1 of 9-atom row 198 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 139675536000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 198 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 139675536000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 198 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 142392708566814500505996060697082746641952821414847904944881530830335011783311247575125725 24938772560793573999594388336616839940466336043607097864359404319087472713959621090461124621533746688) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 139675536000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
