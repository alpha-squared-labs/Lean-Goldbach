/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 60. -/

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 60, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 114150400000000000000000), (mkRat 81 179379200000000000000000), (mkRat 27 81536000000000000000000), (mkRat (-81) 179379200000000000000000), (mkRat (-81) 179379200000000000000000), (mkRat 81 179379200000000000000000), (mkRat 81 542214400000000000000000), (mkRat (-729) 2168857600000000000000000), (mkRat 729 3408204800000000000000000), (mkRat (-729) 1435033600000000000000000), (mkRat 729 1435033600000000000000000), (mkRat 729 2726563840000000000000000), (mkRat 729 1108889600000000000000000), (mkRat (-729) 762361600000000000000000), (mkRat 81 76236160000000000000000), (mkRat 81 138611200000000000000000)]
/-- Every simplex in group 1 of 9-atom row 60 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 60 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 60 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 1822246127939445926781250423368403262654197970100498934918238592774767242920421499843715409064607193562283477806645962718571333060698051791 1977510354228239409150015564459702469715863429605853060184951176301765752738150549133389493491334746198633995492089791186159819045774660394188800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
