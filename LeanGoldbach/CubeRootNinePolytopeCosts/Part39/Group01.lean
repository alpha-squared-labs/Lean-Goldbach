/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 132. -/

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 132, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 3197317939200000000000000000), (mkRat (-815730721) 5595306393600000000000000000), (mkRat (-62748517) 508664217600000000000000000), (mkRat 815730721 2397988454400000000000000000), (mkRat 815730721 4196479795200000000000000000), (mkRat 815730721 12970937548800000000000000000), (mkRat 815730721 6103970611200000000000000000), (mkRat (-815730721) 3269984256000000000000000000), (mkRat (-815730721) 2997485568000000000000000000), (mkRat (-815730721) 5245599744000000000000000000), (mkRat 62748517 476872704000000000000000000), (mkRat 815730721 5231974809600000000000000000), (mkRat 815730721 4795976908800000000000000000), (mkRat 815730721 8392959590400000000000000000), (mkRat (-815730721) 8392959590400000000000000000), (mkRat (-815730721) 4795976908800000000000000000)]
/-- Every simplex in group 1 of 9-atom row 132 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 132 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 132 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 10484986156703973778790347979520289672002260190788846343225558437072704765093334084079280811760504677801229653972377440049901734861631 77261920318214642944998017457531631071303671014687292384693314268704554800536101893025879502548940144530224879502664879566637718191207392215040000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
