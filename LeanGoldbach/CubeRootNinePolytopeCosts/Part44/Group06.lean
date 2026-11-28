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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 34283340000000000000000), (mkRat 1 25339860000000000000000), (mkRat (-3) 45545500000000000000000), (mkRat 3 30970940000000000000000), (mkRat 27 387136750000000000000000), (mkRat 27 1337381500000000000000000), (mkRat (-27) 1618935500000000000000000), (mkRat (-9) 393347500000000000000000), (mkRat (-3) 144917500000000000000000), (mkRat 9 666620500000000000000000), (mkRat (-9) 506631580000000000000000), (mkRat (-3) 98543900000000000000000), (mkRat 9 374466820000000000000000), (mkRat (-9) 662518220000000000000000), (mkRat (-1) 153835500000000000000000), (mkRat 1 116914980000000000000000)]
/-- Every simplex in group 6 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 247436680253030688641125972138788598601574691739039313800191921520844601029653043247066909434544868689006204571543905783304721163430259455989076357857742239 14150414043753787990494567466153539868134555946124858638586833344316695965167575877604405673145004495105276232131696962908901232996712436224152969199896597167204800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
