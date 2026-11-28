/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 164. -/

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 164, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 62748517 189235200000000000000000000), (mkRat (-815730721) 3595468800000000000000000000), (mkRat 815730721 5752750080000000000000000000), (mkRat (-815730721) 692060160000000000000000000), (mkRat 815730721 1069547520000000000000000000), (mkRat 815730721 2005401600000000000000000000), (mkRat 62748517 115343360000000000000000000), (mkRat 62748517 178257920000000000000000000), (mkRat 62748517 311951360000000000000000000), (mkRat (-815730721) 4679270400000000000000000000), (mkRat (-815730721) 13494681600000000000000000000), (mkRat 815730721 12784435200000000000000000000), (mkRat (-62748517) 639221760000000000000000000), (mkRat 815730721 10795745280000000000000000000), (mkRat (-815730721) 7954759680000000000000000000), (mkRat 62748517 497172480000000000000000000)]
/-- Every simplex in group 8 of 9-atom row 164 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 164 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 164 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 2090532914612470453844172359856018494077849249852262027545157606276763528922827646700650666242929823096363973388124632094468978185109062931273670290725415698707 10582342952782092095919330500439080210101348991580085169521881577278245124766544325510707737140824275932385300374852059448622426994840189534994030759903526046882856960000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
