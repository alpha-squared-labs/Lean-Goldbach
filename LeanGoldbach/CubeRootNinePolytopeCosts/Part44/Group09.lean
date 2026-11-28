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
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 30257500000000000000000), (mkRat 27 514377500000000000000000), (mkRat 1 8162700000000000000000), (mkRat (-1) 6033300000000000000000), (mkRat (-1) 11930100000000000000000), (mkRat (-1) 20720700000000000000000), (mkRat 1 22522500000000000000000), (mkRat 1 12827100000000000000000), (mkRat (-1) 9480900000000000000000), (mkRat 1 16087500000000000000000), (mkRat (-1) 10939500000000000000000), (mkRat 1 47092500000000000000000), (mkRat (-1) 35790300000000000000000), (mkRat 1 35790300000000000000000), (mkRat 1 19012500000000000000000), (mkRat (-1) 29152500000000000000000)]
/-- Every simplex in group 9 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 6430695371419228541867982944668064300466257548405008350920068174806315069768629087580260610065128683378674308475639997609540712495278454569922060752880892049083 175712096600673867048942467277124325977637165038688023372415301387655167775217815358582415639968564031706702527355459035554827093185725464080498809554400860545095541600000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
