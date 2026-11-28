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
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 116914980000000000000000), (mkRat 1 14077700000000000000000), (mkRat (-3) 53495260000000000000000), (mkRat (-1) 11911900000000000000000), (mkRat (-3) 46255300000000000000000), (mkRat 3 64757420000000000000000), (mkRat 3 39139100000000000000000), (mkRat 9 101761660000000000000000), (mkRat 3 54794740000000000000000), (mkRat 3 94645460000000000000000), (mkRat (-9) 110610500000000000000000), (mkRat (-9) 195695500000000000000000), (mkRat (-3) 124533500000000000000000), (mkRat 1 29008980000000000000000), (mkRat (-1) 31531500000000000000000), (mkRat (-1) 17957940000000000000000)]
/-- Every simplex in group 7 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 724029908753369452617107240093198910408591344084935134394012756359006497770708939716160710040848272850002177439694549844558534985266484558438716691245080493 24149809035096734053136995394092312227012177691815701217955415699419314248182770255413802093335599266840216433703340838779246779936861738362150905819325771501598400000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
