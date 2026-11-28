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
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 13273260000000000000000), (mkRat (-1) 22522500000000000000000), (mkRat 1 15315300000000000000000), (mkRat (-1) 65929500000000000000000), (mkRat 1 50106420000000000000000), (mkRat (-1) 50106420000000000000000), (mkRat (-1) 26617500000000000000000), (mkRat 1 40813500000000000000000), (mkRat 1 18099900000000000000000), (mkRat (-1) 16116100000000000000000), (mkRat 1 17517500000000000000000), (mkRat 3 29929900000000000000000), (mkRat (-3) 22122100000000000000000), (mkRat 1 12512500000000000000000), (mkRat (-1) 8508500000000000000000), (mkRat 1 27836900000000000000000)]
/-- Every simplex in group 8 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 1590425318188143632393820217105349131586091519564957349515628625577144607565087555767980806719183111189269528774334494629545456967412473182155284589120579846892349 48320826565185313438459178501209189643850220385639206427414207881605171138184899223610164300991355108719343195022751234777577450626074502622137172627460236649901273940000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
