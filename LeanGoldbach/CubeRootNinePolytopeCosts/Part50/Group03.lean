/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 192. -/

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 192, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-62748517) 926495539200000000000000000), (mkRat (-62748517) 1042307481600000000000000000), (mkRat 62748517 694871654400000000000000000), (mkRat (-62748517) 613122048000000000000000000), (mkRat (-815730721) 1903165440000000000000000000), (mkRat (-62748517) 173015040000000000000000000), (mkRat (-62748517) 75694080000000000000000000), (mkRat 62748517 363331584000000000000000000), (mkRat 62748517 408748032000000000000000000), (mkRat (-815730721) 3996647424000000000000000000), (mkRat (-815730721) 1634992128000000000000000000), (mkRat 62748517 136249344000000000000000000), (mkRat (-62748517) 411775795200000000000000000), (mkRat (-62748517) 463247769600000000000000000), (mkRat 62748517 308831846400000000000000000), (mkRat (-815730721) 4529533747200000000000000000)]
/-- Every simplex in group 3 of 9-atom row 192 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 192 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 192 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 39200794825951805010447357905740144350607566251237525954049391804119368578485716122916969674342336753090384120247889877382233404574433261617993 311036841768109263857746752218557437443440811960661657369295606763130197536067101612738517603854488853334915438387780892970039659619914924879911395000320000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
