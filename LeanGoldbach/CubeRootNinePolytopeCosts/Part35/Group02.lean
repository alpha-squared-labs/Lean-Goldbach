/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 25292800000000000000000), (mkRat 1 1433600000000000000000), (mkRat (-1) 1536000000000000000000), (mkRat 3 9728000000000000000000), (mkRat (-1) 998400000000000000000), (mkRat 1 1064960000000000000000), (mkRat 3 5324800000000000000000), (mkRat 3 12646400000000000000000), (mkRat 1 4742400000000000000000), (mkRat (-1) 5058560000000000000000), (mkRat 1 4669440000000000000000), (mkRat (-9) 16384000000000000000000), (mkRat 9 14336000000000000000000), (mkRat 3 8192000000000000000000), (mkRat 3 9728000000000000000000), (mkRat (-9) 18636800000000000000000)]
/-- Every simplex in group 2 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 28924173857246652722182562197939978190763136371814067426859086643545516363058743514803345893956959 65075116169756466086199456510483036371310713230954898788994409067734373470075438511667405522348206325760000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
