/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 151. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 151, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 2229534720000000000000000000), (mkRat 62748517 185794560000000000000000000), (mkRat 815730721 2229534720000000000000000000), (mkRat 815730721 2477260800000000000000000000), (mkRat 815730721 2807562240000000000000000000), (mkRat 815730721 5883494400000000000000000000), (mkRat 815730721 6667960320000000000000000000), (mkRat (-815730721) 5334368256000000000000000000), (mkRat (-62748517) 330301440000000000000000000), (mkRat 815730721 3468165120000000000000000000), (mkRat (-815730721) 5945425920000000000000000000), (mkRat 815730721 1734082560000000000000000000), (mkRat 815730721 6738149376000000000000000000), (mkRat 815730721 13476298752000000000000000000), (mkRat 815730721 16809984000000000000000000000), (mkRat 815730721 19051315200000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 151 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 151 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 151 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 13985406651421168847581922213724269367665759742208947176408275227181204773581034342380205302048454549128571108436129887580472838791574721040326153 119323301729074256821774509879661976213529542430371142392877197708115573597245936661493605460162848025158049081125591575535421561687874817661068996771840000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
