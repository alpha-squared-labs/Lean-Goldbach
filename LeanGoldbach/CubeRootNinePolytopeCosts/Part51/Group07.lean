/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 92092000000000000000000), (mkRat 9 66976000000000000000000), (mkRat 9 77924000000000000000000), (mkRat (-9) 56672000000000000000000), (mkRat (-9) 77924000000000000000000), (mkRat 9 56672000000000000000000), (mkRat (-1) 4515840000000000000000), (mkRat 1 7096320000000000000000), (mkRat 1 4139520000000000000000), (mkRat 1 6209280000000000000000), (mkRat (-1) 12418560000000000000000), (mkRat 1 9831360000000000000000), (mkRat 3 40517120000000000000000), (mkRat (-3) 46914560000000000000000), (mkRat (-3) 38133760000000000000000), (mkRat (-1) 14049280000000000000000)]
/-- Every simplex in group 7 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 3480718799870434390764372220173537183622475242969199202429254059836376730549753660768004589630374741750162564270708336544138891843093714452543397809293 46850444434253942997087660491836077722285263431985226392324581761169182550659802024886695759003227399093814388832745462581138439565593707363633223962819163171840000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
