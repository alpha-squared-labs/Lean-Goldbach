/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 291216800000000000000000), (mkRat 27 291216800000000000000000), (mkRat 27 202585600000000000000000), (mkRat 27 253232000000000000000000), (mkRat (-9) 63308000000000000000000), (mkRat (-81) 405171200000000000000000), (mkRat (-243) 3241369600000000000000000), (mkRat 729 6482739200000000000000000), (mkRat (-243) 2609152000000000000000000), (mkRat 243 1863680000000000000000000), (mkRat 27 326144000000000000000000), (mkRat (-27) 309836800000000000000000), (mkRat 243 2478694400000000000000000), (mkRat (-729) 4957388800000000000000000), (mkRat (-9) 59432000000000000000000), (mkRat 27 208012000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1999325418262278583885799011915453298571022201397048834654846620226391655880577810179057286810604462152519925917805578642573413 8045416277426930688071186365643948537080308160454610288023062780553723870780681224383604220776558596612086041434191292767036967950131200000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
