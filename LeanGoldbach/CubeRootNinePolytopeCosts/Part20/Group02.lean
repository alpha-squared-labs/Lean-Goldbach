/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 77. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 77, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 10273695989760000000000000000), (mkRat 815730721 2663550812160000000000000000), (mkRat (-815730721) 4586471424000000000000000000), (mkRat 815730721 4586471424000000000000000000), (mkRat 815730721 3669177139200000000000000000), (mkRat (-815730721) 2853804441600000000000000000), (mkRat 62748517 305764761600000000000000000), (mkRat (-62748517) 229323571200000000000000000), (mkRat (-815730721) 2446118092800000000000000000), (mkRat 815730721 1902536294400000000000000000), (mkRat 815730721 4994157772800000000000000000), (mkRat (-815730721) 3329438515200000000000000000), (mkRat 815730721 2663550812160000000000000000), (mkRat (-815730721) 1775700541440000000000000000), (mkRat 815730721 7546727301120000000000000000), (mkRat (-815730721) 7990652436480000000000000000)]
/-- Every simplex in group 2 of 9-atom row 77 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 77 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 77 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 29175081661115957567749272535951796984292738168271864358064920492448746512353529443854741323583606289583892215095230339086375692472071797 81270861357352713235965023344026910541366799490540260645003223084541511538121759990534049139840167470420438322296812068557881734989288161885028352000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
