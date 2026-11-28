/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 77. -/

namespace LeanGoldbach.CubeRootNinePolytopePart20

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 77, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 2071650631680000000000000000), (mkRat (-815730721) 2071650631680000000000000000), (mkRat 815730721 1381100421120000000000000000), (mkRat (-62748517) 183458856960000000000000000), (mkRat 62748517 160526499840000000000000000), (mkRat 62748517 244611809280000000000000000), (mkRat (-815730721) 1956894474240000000000000000), (mkRat 815730721 1522029035520000000000000000), (mkRat 4826809 20065812480000000000000000), (mkRat (-4826809) 25082265600000000000000000), (mkRat (-4826809) 22932357120000000000000000), (mkRat 4826809 30576476160000000000000000), (mkRat (-62748517) 244611809280000000000000000), (mkRat (-815730721) 1522029035520000000000000000), (mkRat 62748517 217432719360000000000000000), (mkRat 815730721 1183800360960000000000000000)]
/-- Every simplex in group 3 of 9-atom row 77 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 292048848000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 77 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 292048848000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 77 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 2040307495661287420661783634873002668941813379572625867659565297289629501127927131392953714695672143943489 3828223673109551822438068842044926124202781959871635058374072219670678616390476497694564168166291111045051452615557120) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 292048848000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart20
