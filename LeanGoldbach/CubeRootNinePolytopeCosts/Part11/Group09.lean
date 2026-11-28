/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 130900000000000000000000), (mkRat (-81) 585200000000000000000000), (mkRat 27 117040000000000000000000), (mkRat (-27) 93632000000000000000000), (mkRat 243 1498112000000000000000000), (mkRat (-243) 1070080000000000000000000), (mkRat 2187 14981120000000000000000000), (mkRat (-243) 1872640000000000000000000), (mkRat (-2187) 7490560000000000000000000), (mkRat 243 936320000000000000000000), (mkRat (-2187) 10436608000000000000000000), (mkRat 2187 7454720000000000000000000), (mkRat 243 1304576000000000000000000), (mkRat (-243) 1239347200000000000000000), (mkRat 2187 9914777600000000000000000), (mkRat (-6561) 19829555200000000000000000)]
/-- Every simplex in group 9 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 6980703598795134589066786283112141261881896502201734333720863014381170770325546999104712342357185346866115914782014626928421700595216357 15086010539314982693472012038967593978226353033519478875078610400215428527411914003996978162124681759179669020869811082253433561405253442272460800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
