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
/-- Oriented projected determinants of the simplices in group 14 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 9215360000000000000000), (mkRat 1 12566400000000000000000), (mkRat (-3) 31116800000000000000000), (mkRat 3 25625600000000000000000), (mkRat 9 68456960000000000000000), (mkRat 3 62233600000000000000000), (mkRat (-3) 51251200000000000000000), (mkRat (-3) 73902400000000000000000), (mkRat 9 59899840000000000000000), (mkRat 3 27227200000000000000000), (mkRat 27 517316800000000000000000), (mkRat (-3) 21781760000000000000000), (mkRat 9 59899840000000000000000), (mkRat 27 348508160000000000000000), (mkRat (-9) 59899840000000000000000), (mkRat (-1) 10967040000000000000000)]
/-- Every simplex in group 14 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup14.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 14 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup14.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 14 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup14_valid_and_cost :
    simplexGroup14.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup14.map (·.upper)).sum = (mkRat 1097455708770166482252782585288222821672506102811929239162603180973233942481112965882506308001161418592579556545502753177877489 18397654435889450402195774839568338691986122324083899933484924085450650578443521274130561650290681534091871866234835789695118627594401792000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup14 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
