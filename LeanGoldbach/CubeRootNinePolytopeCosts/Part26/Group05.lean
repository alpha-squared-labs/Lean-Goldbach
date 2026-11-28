/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 3744000000000000000000), (mkRat (-1) 4784000000000000000000), (mkRat (-1) 15308800000000000000000), (mkRat 1 8299200000000000000000), (mkRat 1 6916000000000000000000), (mkRat 1 7280000000000000000000), (mkRat (-1) 4784000000000000000000), (mkRat 1 4160000000000000000000), (mkRat (-1) 4160000000000000000000), (mkRat 1 11481600000000000000000), (mkRat (-3) 38272000000000000000000), (mkRat (-1) 4468800000000000000000), (mkRat (-1) 3724000000000000000000), (mkRat (-1) 3920000000000000000000), (mkRat 1 5600000000000000000000), (mkRat 1 4149600000000000000000)]
/-- Every simplex in group 5 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 802996376745248964575977165528865233555268114077317315827622900169261623063629796936764731115298904324876696104903541451742508672661507 3696698671270738667939131020012382466028061028905675350222735008088583549250552559421420819559677918508656146260294064549646441123102526000073600000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
