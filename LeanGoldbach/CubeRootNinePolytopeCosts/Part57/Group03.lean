/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 229. -/

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 229, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 206305444800000000), (mkRat 1 190435795200000000), (mkRat 1 97422015600000000), (mkRat (-1) 178607028600000000), (mkRat (-1) 268692480000000000), (mkRat 1 483646464000000000), (mkRat (-1) 362734848000000000), (mkRat 1 326461363200000000), (mkRat (-1) 652922726400000000), (mkRat 1 179128320000000000), (mkRat (-1) 322430976000000000), (mkRat (-1) 181367424000000000), (mkRat 1 310915584000000000), (mkRat (-1) 279824025600000000), (mkRat 1 559648051200000000)]
/-- Every simplex in group 3 of 9-atom row 229 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 229 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 229 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 86716938893399495571369750955023924275202845667330241672419845175078180924553121557074192161518383926292224652588672742464908137503875 73326527453787008630289610600041471304348468686346586646475324329123075244183897852688570314895080781557442075483203702299312082099619778500247552) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
