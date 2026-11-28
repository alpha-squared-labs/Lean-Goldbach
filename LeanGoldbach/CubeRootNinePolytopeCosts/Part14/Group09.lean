/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 59. -/

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 9 of 9-atom row 59, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 119528640000000000), (mkRat (-1) 95622912000000000), (mkRat (-1) 152127360000000000), (mkRat (-1) 143434368000000000), (mkRat 1 114747494400000000), (mkRat 1 135610675200000000), (mkRat (-1) 147780864000000000), (mkRat (-1) 120071952000000000), (mkRat 1 184726080000000000), (mkRat (-1) 235105920000000000), (mkRat 1 103446604800000000), (mkRat 1 84050366400000000), (mkRat (-1) 129308256000000000), (mkRat 1 91276416000000000), (mkRat (-1) 73021132800000000), (mkRat (-1) 86297702400000000)]
/-- Every simplex in group 9 of 9-atom row 59 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup09.all (fun s => decide (s.scaledGeometry 1070845776000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 9 of 9-atom row 59 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup09.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 1070845776000) = determinants := by
  decide +kernel
/-- The simplices in group 9 of 9-atom row 59 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup09_valid_and_cost :
    simplexGroup09.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup09.map (·.upper)).sum = (mkRat 482304870829343712457223106886080281982633612070892451385836056676082065285017369305516634959471536535625 56465468082458344552897313326800823660087142728469532516723119484266604512249029553728351113402796973204386702983087) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup09 1070845776000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart14
