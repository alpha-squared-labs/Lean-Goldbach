/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 12800000000000000000000), (mkRat (-1) 7654400000000000000000), (mkRat 1 3952000000000000000000), (mkRat (-1) 2392000000000000000000), (mkRat 9 37623040000000000000000), (mkRat (-9) 33592000000000000000000), (mkRat (-9) 56576000000000000000000), (mkRat 9 38272000000000000000000), (mkRat (-9) 20258560000000000000000), (mkRat 9 18088000000000000000000), (mkRat 9 19040000000000000000000), (mkRat 1 2213120000000000000000), (mkRat 9 15491840000000000000000), (mkRat (-3) 17408000000000000000000), (mkRat 3 11776000000000000000000), (mkRat 3 10880000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 428658718971381404040988005988883509240173664856446681106431637298691158457030214752172404306641797426195355117209646515472034011241048560806606380603 1145820536891039228474020015482135812564930244849430785050538519195252538164980562938163917876328298985988787557557142018387306937753281913043633720072630200320000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
