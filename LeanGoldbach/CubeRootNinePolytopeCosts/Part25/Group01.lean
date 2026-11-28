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
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 92, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 19317760000000000000000), (mkRat (-9) 46914560000000000000000), (mkRat 9 29321600000000000000000), (mkRat 9 29854720000000000000000), (mkRat (-9) 22830080000000000000000), (mkRat (-9) 18659200000000000000000), (mkRat (-3) 22939840000000000000000), (mkRat (-9) 65542400000000000000000), (mkRat 9 34496000000000000000000), (mkRat (-27) 146608000000000000000000), (mkRat (-27) 172480000000000000000000), (mkRat 27 93296000000000000000000), (mkRat 3 9988160000000000000000), (mkRat (-3) 14268800000000000000000), (mkRat (-3) 7683200000000000000000), (mkRat (-3) 9329600000000000000000)]
/-- Every simplex in group 1 of 9-atom row 92 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 92 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 92 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 388797479934233874237884886513674416661314318803360823816795774482478350543822289981184821914945338612583690949469766249552821 1165823471793261221449606571595927356975926026141111795396588297831136982027033562174097518387668856375000097287400059847803239060037120000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart25
