/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 161. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 161, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 18670176000000000), (mkRat (-1) 26138246400000000), (mkRat 1 65345616000000000), (mkRat 1 14521248000000000), (mkRat (-1) 14521248000000000), (mkRat (-1) 26622288000000000), (mkRat (-1) 32672808000000000), (mkRat 1 30339036000000000), (mkRat 1 54454680000000000), (mkRat 1 19603684800000000), (mkRat (-1) 18203421600000000), (mkRat 1 20226024000000000), (mkRat (-1) 41835024000000000)]
/-- Every simplex in group 3 of 9-atom row 161 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 161 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 161 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 259492564132826891969340850456728374485150928237247608271103655986291333761965754628505955581075 11120204585697586888668976365964613820292440109330291887490460217039146604687221487078358639098988374747504) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
