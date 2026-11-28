/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 59559500000000000000000), (mkRat 1 36627500000000000000000), (mkRat (-1) 27836900000000000000000), (mkRat (-1) 27072500000000000000000), (mkRat 3 14787500000000000000000), (mkRat (-9) 68022500000000000000000), (mkRat (-3) 12512500000000000000000), (mkRat (-3) 17517500000000000000000), (mkRat 3 36627500000000000000000), (mkRat (-3) 27836900000000000000000), (mkRat (-27) 87587500000000000000000), (mkRat (-27) 122622500000000000000000), (mkRat 27 189507500000000000000000), (mkRat (-9) 183137500000000000000000), (mkRat 9 139184500000000000000000), (mkRat 9 135362500000000000000000)]
/-- Every simplex in group 3 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 154270576381257653883435060369228942176560988767395860569480742267337125394734052129385104483061017758277044280807375450194949027896149334763781825633247 2301568790526238724144529969810639134823854975083158016430541037136630836364642461227681907870874715966257946340111740589588018916157435623131128596193746332500000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
