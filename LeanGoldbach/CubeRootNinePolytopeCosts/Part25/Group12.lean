/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 92. -/

namespace LeanGoldbach.CubeRootNinePolytopePart25

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 12 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-3) 10427200000000000000000), (mkRat (-27) 126616000000000000000000), (mkRat 27 177262400000000000000000), (mkRat (-27) 149273600000000000000000), (mkRat (-3) 19317760000000000000000), (mkRat 9 46914560000000000000000), (mkRat (-9) 29321600000000000000000), (mkRat 3 22939840000000000000000), (mkRat 9 65542400000000000000000), (mkRat (-9) 34496000000000000000000), (mkRat 27 146608000000000000000000), (mkRat 27 172480000000000000000000), (mkRat 9 50646400000000000000000), (mkRat (-9) 40517120000000000000000), (mkRat (-9) 26656000000000000000000), (mkRat 27 133280000000000000000000)]
/-- Every simplex in group 12 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 26942083147736460572892261906300930176575645787381164321281201543417428172480880374707310073860086708150354618867279202893 102928701379179211192397548135040522867164437297378444906391286751437064204870477957542842802964841442368717479998909857189980103680000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
