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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 195, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 4480000000000000000000), (mkRat (-1) 2016000000000000000000), (mkRat (-3) 15232000000000000000000), (mkRat 3 19040000000000000000000), (mkRat 1 2016000000000000000000), (mkRat (-1) 2800000000000000000000), (mkRat 9 53312000000000000000000), (mkRat (-9) 66640000000000000000000), (mkRat (-3) 12320000000000000000000), (mkRat 1 1848000000000000000000), (mkRat 9 39424000000000000000000), (mkRat (-9) 50176000000000000000000), (mkRat (-81) 693056000000000000000000), (mkRat 81 866320000000000000000000), (mkRat 81 652288000000000000000000), (mkRat (-1) 7280000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 195 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 698377680000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 195 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 698377680000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 195 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 36978344492985901236289684630770408491542881248804605046821420344591625360114506138253988328014743556342917860378458012900870809 384525722895788652441270849628587965329019586808330967454622626108345126046826336174486369561463761810845996507790656467451247475351152640000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 698377680000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
