/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 119418880000000000000000), (mkRat 27 91320320000000000000000), (mkRat 9 37318400000000000000000), (mkRat 9 34652800000000000000000), (mkRat (-3) 10472000000000000000000), (mkRat (-3) 12320000000000000000000), (mkRat 3 6664000000000000000000), (mkRat 1 2744000000000000000000), (mkRat 1 3332000000000000000000), (mkRat (-3) 9520000000000000000000), (mkRat 1 3567200000000000000000), (mkRat 3 13555360000000000000000), (mkRat 3 8663200000000000000000), (mkRat (-3) 9044000000000000000000), (mkRat 3 12661600000000000000000), (mkRat (-3) 10427200000000000000000)]
/-- Every simplex in group 3 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 163718470319351762833409549263097709708857068556565968665606511855650178638700467996687268848632314848873297281684721251700743325031579 441251188688173570354262405773713332782391740270482714591075885590122001603957725098787622958992222447081427648633321651610782188629180393789440000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
