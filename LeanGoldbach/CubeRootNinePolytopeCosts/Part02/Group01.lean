/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 30. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 30, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 97320960000000000000000000), (mkRat (-62748517) 151388160000000000000000000), (mkRat 815730721 1059717120000000000000000000), (mkRat (-62748517) 194641920000000000000000000), (mkRat 62748517 302776320000000000000000000), (mkRat 815730721 1557135360000000000000000000), (mkRat (-62748517) 175177728000000000000000000), (mkRat 62748517 272498688000000000000000000), (mkRat (-815730721) 1907490816000000000000000000), (mkRat 815730721 3179151360000000000000000000), (mkRat (-62748517) 97320960000000000000000000), (mkRat 62748517 151388160000000000000000000), (mkRat (-815730721) 1059717120000000000000000000), (mkRat 62748517 194641920000000000000000000), (mkRat (-62748517) 302776320000000000000000000), (mkRat (-815730721) 1557135360000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 30 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 30 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 30 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 3416616585331302737702773259653170786722128864836405400703719048403690040112267827245413776134926408459751526866053313 3682317074288463383505386661727514806366446690527978685433002298777147964801897476837147182686916613237546243266284837928960000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
