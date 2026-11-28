/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 167. -/

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 167, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 2513280000000000000000), (mkRat (-1) 2303840000000000000000), (mkRat (-1) 5026560000000000000000), (mkRat (-3) 11916800000000000000000), (mkRat (-9) 50646400000000000000000), (mkRat 1 3575040000000000000000), (mkRat (-1) 5617920000000000000000), (mkRat 1 2303840000000000000000), (mkRat 1 5026560000000000000000), (mkRat 1 5617920000000000000000), (mkRat 3 8063440000000000000000), (mkRat (-1) 5864320000000000000000), (mkRat 3 9012080000000000000000)]
/-- Every simplex in group 8 of 9-atom row 167 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 167 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 167 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 1963298794176237247711477310549277774515497801108471506700342088088630368345742038128305770083994032095457 17432717597982250909064172903864314425158329645034634266449500925109916327800816224755797465706288902820084178352097920000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
