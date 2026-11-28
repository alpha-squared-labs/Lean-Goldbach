/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 97. -/

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 97, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 5637695078400000000000000000), (mkRat (-815730721) 3624232550400000000000000000), (mkRat 815730721 3953708236800000000000000000), (mkRat 815730721 4447921766400000000000000000), (mkRat 815730721 4447921766400000000000000000), (mkRat 815730721 4077261619200000000000000000), (mkRat (-815730721) 4832310067200000000000000000), (mkRat 815730721 5637695078400000000000000000), (mkRat 815730721 3953708236800000000000000000), (mkRat 815730721 4447921766400000000000000000), (mkRat 815730721 4447921766400000000000000000), (mkRat (-815730721) 4077261619200000000000000000), (mkRat (-815730721) 4228271308800000000000000000), (mkRat 815730721 4932983193600000000000000000), (mkRat 815730721 3459494707200000000000000000), (mkRat 815730721 3459494707200000000000000000)]
/-- Every simplex in group 3 of 9-atom row 97 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 97 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 97 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 722209135028671471712580139331111783594294802164259983549908625965238637169269789422095190851719629340620635967786893805106680263 4262075463637780796181344350793935337289866414195775724076909417295049547545932401009332771717291300904814823068587164052599388395458369945600) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
