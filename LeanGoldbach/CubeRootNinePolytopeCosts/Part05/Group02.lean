/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 23716000000000000000000), (mkRat 9 118580000000000000000000), (mkRat (-27) 303564800000000000000000), (mkRat 27 216832000000000000000000), (mkRat 9 112651000000000000000000), (mkRat (-3) 32186000000000000000000), (mkRat (-9) 189728000000000000000000), (mkRat 9 135520000000000000000000), (mkRat 3 23716000000000000000000), (mkRat (-9) 118580000000000000000000), (mkRat 27 303564800000000000000000), (mkRat (-27) 216832000000000000000000), (mkRat (-9) 37945600000000000000000), (mkRat 27 189728000000000000000000), (mkRat (-3) 13552000000000000000000), (mkRat 3 13552000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 1112018860780388076939963644459768395883051474186749396521173034902326859745613059628830171722547970931930661707868953 3775338638702785496184874796966489274219357166881341589977236271197025050406154189745760471622523841610996394229124081266200740000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
