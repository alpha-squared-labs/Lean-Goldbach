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
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 12928500000000000000000), (mkRat (-1) 99417500000000000000000), (mkRat 1 75557300000000000000000), (mkRat (-1) 75557300000000000000000), (mkRat 9 497087500000000000000000), (mkRat (-9) 377786500000000000000000), (mkRat (-9) 367412500000000000000000), (mkRat 9 20702500000000000000000), (mkRat (-3) 11147500000000000000000), (mkRat 81 227727500000000000000000), (mkRat 81 402902500000000000000000), (mkRat 27 194858300000000000000000), (mkRat (-27) 256392500000000000000000), (mkRat 9 32532500000000000000000), (mkRat 9 57557500000000000000000), (mkRat 3 36627500000000000000000)]
/-- Every simplex in group 10 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 1136909103290645046562055393014076942498105164229589551352520814812779775452848256434232945627199040292355534433873551610429492085793218649664169247743928278633439607 14890505209533639576067050241182866810967499157420681049681222988655400615729139967035764576157168492344199122687583614265403280165237623921614770372395010758119341287922000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
