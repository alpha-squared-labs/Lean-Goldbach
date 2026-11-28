/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 211. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 211, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 4352000000000000000000), (mkRat (-9) 10009600000000000000000), (mkRat (-27) 27200000000000000000000), (mkRat 81 141440000000000000000000), (mkRat (-27) 68000000000000000000000), (mkRat 3 3536000000000000000000), (mkRat (-9) 8132800000000000000000), (mkRat 27 35360000000000000000000), (mkRat (-9) 15308800000000000000000), (mkRat (-9) 45500000000000000000000), (mkRat 27 110500000000000000000000), (mkRat 27 91000000000000000000000), (mkRat (-27) 86450000000000000000000), (mkRat (-9) 45500000000000000000000), (mkRat (-81) 309400000000000000000000), (mkRat (-81) 293930000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 211 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 211 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 211 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 315785320224846059545214493716112902897379032458366653350801522385756462519532199114647795587600019508640645677134369968175921997222709106033831228729 1258781751321847804381428623401450509754840674228883438636900064603081797525806887599728106190730892336786050152496385224845086169470782455701897543680000000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
