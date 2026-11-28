/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 11 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-27) 473227300000000000000000), (mkRat 9 174346900000000000000000), (mkRat (-9) 256392500000000000000000), (mkRat (-1) 4140500000000000000000), (mkRat 1 6688500000000000000000), (mkRat (-9) 45545500000000000000000), (mkRat (-9) 80580500000000000000000), (mkRat (-3) 38971660000000000000000), (mkRat 3 51278500000000000000000), (mkRat 9 30970940000000000000000), (mkRat (-3) 11911900000000000000000), (mkRat 1 2815540000000000000000), (mkRat 1 6506500000000000000000), (mkRat (-1) 4424420000000000000000), (mkRat (-1) 10510500000000000000000), (mkRat (-81) 154854700000000000000000)]
/-- Every simplex in group 11 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup11.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 11 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup11.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 11 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup11_valid_and_cost :
    simplexGroup11.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup11.map (·.upper)).sum = (mkRat 172413769046767241029264062997272228413617121384007411816216251856117185068544331310196682009445757209773711855956722678171338274493535196685234378068758757 1718390617312122337354251887078517365272173566388822643020058306780629566901440212887140485221929294278675341414596349154084887395914342307842842038057419529832000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup11 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
