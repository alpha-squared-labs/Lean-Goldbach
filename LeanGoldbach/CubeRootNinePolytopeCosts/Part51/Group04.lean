/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 11334400000000000000000), (mkRat (-3) 11334400000000000000000), (mkRat 1 3277120000000000000000), (mkRat (-1) 3745280000000000000000), (mkRat (-1) 3575040000000000000000), (mkRat (-1) 4341120000000000000000), (mkRat 1 4766720000000000000000), (mkRat 1 5064640000000000000000), (mkRat 1 3548160000000000000000), (mkRat (-1) 4515840000000000000000), (mkRat (-1) 4336640000000000000000), (mkRat (-1) 3277120000000000000000), (mkRat 1 3745280000000000000000), (mkRat 1 4336640000000000000000), (mkRat 1 4804800000000000000000), (mkRat (-1) 2882880000000000000000)]
/-- Every simplex in group 4 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 54470505173227715508742954219572113378297398401799139527666650723583217514672084704307223700847627193300158752891654417288743033183423126837 359848259023668695809996866408071656396478116820500037530356677949020685376952137701802138009774160241647241990349471340909108674666748602226437567488000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
