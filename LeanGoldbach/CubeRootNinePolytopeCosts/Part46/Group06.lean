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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 167, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 4096400000000000000000), (mkRat (-1) 2574880000000000000000), (mkRat (-9) 28323680000000000000000), (mkRat (-81) 226589440000000000000000), (mkRat (-1) 1293600000000000000000), (mkRat 1 1724800000000000000000), (mkRat 1 1848000000000000000000), (mkRat (-1) 1293600000000000000000), (mkRat 27 88697840000000000000000), (mkRat (-9) 64507520000000000000000), (mkRat 27 99132880000000000000000), (mkRat (-27) 113294720000000000000000), (mkRat 1 2634240000000000000000), (mkRat 1 1881600000000000000000), (mkRat (-1) 1975680000000000000000), (mkRat (-1) 2085440000000000000000)]
/-- Every simplex in group 6 of 9-atom row 167 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 167 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 167 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 234900942357962615780990828359630580421713165533395695707056003012335753721556029457075157760516071633139279027059 1047278216395726539990950682589745499870614803321851437551913480046404936626790968701537800277428068445268593242563900550737600000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
