/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 166. -/

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 166, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 139450080000000000), (mkRat 1 111560064000000000), (mkRat (-1) 46589004000000000), (mkRat 1 25412184000000000), (mkRat 1 88519107600000000), (mkRat (-1) 120707874000000000), (mkRat 1 86522436000000000), (mkRat (-1) 164392628400000000), (mkRat (-1) 105749644000000000), (mkRat 1 200924323600000000), (mkRat (-1) 155259704600000000), (mkRat 1 274690246600000000), (mkRat 1 216860721000000000), (mkRat 1 127030667400000000), (mkRat (-1) 224746565400000000), (mkRat (-1) 198305793000000000)]
/-- Every simplex in group 3 of 9-atom row 166 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 166 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 166 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 129734674752996045111271904115064298605827905858907463708739823776335853987831845052407180395430722047453123735194493730937373852380644596438527175 22654828973751278373391726892767830637270190553827896350686688774350829326526334465891984358195126742408651046388301297856496043100653046032598794497796976512) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
