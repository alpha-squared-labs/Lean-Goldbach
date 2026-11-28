/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 31. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5096000000000000000000), (mkRat (-9) 38729600000000000000000), (mkRat 9 55328000000000000000000), (mkRat (-1) 6916000000000000000000), (mkRat 1 5096000000000000000000), (mkRat 9 40768000000000000000000), (mkRat (-9) 50960000000000000000000), (mkRat (-81) 326144000000000000000000), (mkRat 81 407680000000000000000000), (mkRat (-27) 108442880000000000000000), (mkRat 27 154918400000000000000000), (mkRat (-27) 114150400000000000000000), (mkRat 243 913203200000000000000000), (mkRat (-243) 1043660800000000000000000), (mkRat 27 116480000000000000000000), (mkRat (-27) 145600000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 1010807988989529909176869972232475579689133374908397329905180864086791800083172467828228000968157491907 2650927932644708659119486915526197361596095589289715064773660380418809311078264339542702223808298588821094400000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
