/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 96. -/

namespace LeanGoldbach.CubeRootNinePolytopePart28

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 96, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 243443200000000000000000), (mkRat (-3) 51251200000000000000000), (mkRat (-1) 9085440000000000000000), (mkRat 1 13977600000000000000000), (mkRat 1 11065600000000000000000), (mkRat 3 43563520000000000000000), (mkRat (-3) 51484160000000000000000), (mkRat 9 174254080000000000000000), (mkRat (-1) 6814080000000000000000), (mkRat 1 10483200000000000000000), (mkRat 1 12871040000000000000000), (mkRat 1 11576320000000000000000), (mkRat 1 14470400000000000000000), (mkRat (-1) 3655680000000000000000), (mkRat 1 4193280000000000000000), (mkRat (-1) 5483520000000000000000)]
/-- Every simplex in group 1 of 9-atom row 96 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 23279256000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 96 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 23279256000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 96 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 347016102398776252697558319830632296991825800765841672660074676015073801348193671406834837979651558326674383067651244307 2621584519703595864600199685083220083113812953940560962442469299483717731056413684139848502752449188700624607623932484572405760000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 23279256000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart28
