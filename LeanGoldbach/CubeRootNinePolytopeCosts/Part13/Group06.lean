/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 53. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 53, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 503389040000000000000000), (mkRat 81 350183680000000000000000), (mkRat 27 139277600000000000000000), (mkRat (-81) 445688320000000000000000), (mkRat (-9) 41198080000000000000000), (mkRat 9 52433920000000000000000), (mkRat 9 24085600000000000000000), (mkRat (-9) 52988320000000000000000), (mkRat 9 36861440000000000000000), (mkRat 9 15178240000000000000000), (mkRat (-9) 19317760000000000000000), (mkRat (-9) 15178240000000000000000), (mkRat 1 3277120000000000000000), (mkRat (-3) 8192800000000000000000), (mkRat (-1) 1207360000000000000000), (mkRat 1 1207360000000000000000)]
/-- Every simplex in group 6 of 9-atom row 53 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 53 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 53 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 22063579167778899780590669288423892289197323826183919160576590684761343291614825335013623907354999979893852726934849596684575412246620557 35328842091947960475425169076306735610234905139983479541694444674456776612071408373429133924106849556855279539261967064721504688328771582077677437440000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
