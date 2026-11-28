/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 195. -/

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 195, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 30940000000000000000000), (mkRat 1 3276000000000000000000), (mkRat (-1) 4550000000000000000000), (mkRat 9 86632000000000000000000), (mkRat (-9) 108290000000000000000000), (mkRat (-1) 4368000000000000000000), (mkRat 3 18200000000000000000000), (mkRat (-3) 50960000000000000000000), (mkRat 3 44590000000000000000000), (mkRat (-1) 4032000000000000000000), (mkRat 1 5600000000000000000000), (mkRat (-1) 15680000000000000000000), (mkRat 1 16660000000000000000000), (mkRat (-3) 58310000000000000000000)]
/-- Every simplex in group 7 of 9-atom row 195 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 195 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 195 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 154331086146809753632144372955865450016258300797384163922219418746883264205880468011615031669536595261831741147245657 3230178341576013655374030201474524127988201003290857413860448531357147537395522252634844768972450417378283823655167833986298000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
